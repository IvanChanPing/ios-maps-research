import { mkdirSync } from 'node:fs';
import { fileURLToPath } from 'node:url';
import { createInterface } from 'node:readline';
import { saveResult } from './rea-save-result.mjs';
import { Client } from '../.research/toolchain/runtime/node_modules/@modelcontextprotocol/client/dist/index.mjs';
import { StdioClientTransport } from '../.research/toolchain/runtime/node_modules/@modelcontextprotocol/client/dist/stdio.mjs';
import { retainedContinuation } from './rea-response-control.mjs';
import { runReadOnlyBatch } from './rea-readonly-batch.mjs';

/**
 * Purpose: retain one REA MCP session across serial or independent read-only queries.
 * Invocation: newline JSON contains a tool request, serial array, or an explicit
 * {parallel:true, requests:[...]} group checked by runReadOnlyBatch.
 * Contract: the SDK owns transport/protocol validation. Target lifecycle remains
 * serial; groups settle every admitted read before the next input. Complete
 * results are saved only beneath this task's evidence directory and read back.
 * The optional first argument selects a separately owned mounted session root;
 * IOSMAPS_REA_ENTRY and Java/Ghidra environment select existing installed tools.
 * Every completed tool-error reply stops only its current batch and keeps the
 * connection alive for explicit correction/paging/export. Input/request/save
 * failures are reported without closing the driver; binary_session must establish
 * the target state after a transport failure. Explicit close/EOF owns cleanup.
 * No target code executes unless an explicitly selected REA tool executes it.
 * Verification: syntax and live tool-list/call checks are performed by the caller.
 */
const repository = fileURLToPath(new URL('../', import.meta.url));
const tools = `${repository}.research/toolchain`;
const root = process.argv[2] ?? `${repository}.work/rea`;
mkdirSync(`${root}/evidence`, { recursive: true });
// This short workspace-local TMPDIR keeps Ghidra's Unix socket below its 107-byte limit,
// avoiding its literal /tmp fallback. No machine-specific paths are required.
const runtimeTemp = process.env.TMPDIR ?? `${root}/tmp`;
if (Buffer.byteLength(runtimeTemp) > 70) throw new Error('Select a short workspace-local TMPDIR; see docs/REA_SESSION.md');
mkdirSync(runtimeTemp, { recursive: true });
// REA's schema accepts safe-integer frame budgets; the SDK allocates only actual
// incoming bytes. Node's timer ceiling is shared by REA's startup schema and SDK.
const MAX_FRAME_BYTES = Number.MAX_SAFE_INTEGER;
const MAX_TIMER_MS = 2_147_483_647;
const client = new Client({ name: 'iosmaps-review', version: '1' });
const transport = new StdioClientTransport({
  command: process.execPath,
  args: [process.env.IOSMAPS_REA_ENTRY ?? `${tools}/runtime/node_modules/rea-agents/scripts/rea.mjs`, '--mcp'],
  cwd: root,
  env: {
    ...process.env,
    TMPDIR: runtimeTemp,
    XDG_CACHE_HOME: `${root}/cache`,
    XDG_CONFIG_HOME: `${root}/config`,
    XDG_DATA_HOME: `${root}/data`,
    XDG_STATE_HOME: `${root}/state`,
    JAVA_HOME: process.env.JAVA_HOME ?? `${tools}/jdk`,
    GHIDRA_INSTALL_DIR: process.env.GHIDRA_INSTALL_DIR ?? `${tools}/ghidra`,
    GHIDRA_HEADLESS_MAXMEM: '1536M',
    REA_MCP_MAX_RESPONSE_BYTES: String(MAX_FRAME_BYTES),
    REA_GHIDRA_STARTUP_TIMEOUT_MS: String(MAX_TIMER_MS),
  },
  stderr: 'inherit',
  maxBufferSize: MAX_FRAME_BYTES,
});

await client.connect(transport, { timeout: MAX_TIMER_MS });
try {
  const inventory = await client.listTools(undefined, { timeout: MAX_TIMER_MS });
  const selected = inventory.tools.filter(t => ['open_binary', 'close_binary', 'binary_session', 'get_objc_classes', 'analyze_swift_types', 'list_names', 'search_strings', 'procedure_pseudo_code', 'procedure_assembly', 'procedure_callers', 'procedure_callees', 'xrefs', 'analyze_function', 'list_procedures', 'read_bytes', 'inspect_analysis_view', 'export_evidence_bundle', 'get_evidence_bundle'].includes(t.name));
  console.log(JSON.stringify({ ready: true, tools: selected.map(t => ({ name: t.name, inputSchema: t.inputSchema })) }));
  /**
   * Purpose: share the unchanged durable-evidence contract across both modes.
   * Invocation: serial loop below or runReadOnlyBatch's admitted read callbacks.
   * Contract: REA's streaming encoder, exclusive output and independently checked
   * byte hash precede the receipt. Errors propagate to the batch's retained-input
   * handler; parallel groups settle all admitted reads before reporting failure.
   * Verification: baseline comparison, syntax and real saved-result round trips.
   */
  const executeRequest = async request => {
    if (!/^[a-z0-9_-]+$/.test(request.output)) throw new Error('Invalid evidence filename');
    const result = await client.callTool({ name: request.name, arguments: request.arguments }, { timeout: MAX_TIMER_MS });
    const path = `${root}/evidence/${request.output}.json`;
    const saved = await saveResult(path, result);
    console.log(JSON.stringify({ output: request.output, path, ...saved, isError: result.isError ?? false,
      evidence_id: result.structuredContent?.evidence_id ?? null }));
    return result;
  };
  const lines = createInterface({ input: process.stdin, terminal: false });
  for await (const line of lines) {
    if (!line.trim()) continue;
    try {
      const requests = JSON.parse(line);
      if (requests.close === true) break;
      if (requests.parallel === true) {
        const batch = await runReadOnlyBatch(requests.requests, executeRequest);
        console.log(JSON.stringify({ parallel_batch: true, timing: batch.timing,
          tool_errors: batch.results.filter(result => result.isError).length }));
        for (const result of batch.results) {
          const continuation = retainedContinuation(result);
          if (continuation) console.log(JSON.stringify({ continuation, session_retained: true }));
        }
        continue;
      }
      for (const request of Array.isArray(requests) ? requests : [requests]) {
        const result = await executeRequest(request);
        if (result.isError) {
          // Completed errors stop this batch and preserve explicit recovery.
          const continuation = retainedContinuation(result);
          if (continuation) {
            console.log(JSON.stringify({ batch_stopped: true, continuation }));
            break;
          }
          console.log(JSON.stringify({ batch_stopped: true, tool_error: true,
            session_retained: true }));
          break;
        }
      }
    } catch (error) {
      // A local save/input error must not destroy a healthy loaded target.
      console.error(JSON.stringify({ batch_stopped: true, driver_retained: true,
        target_state_requires_check: true, error_type: error?.name,
        error_message: error?.message }));
    }
  }
} finally {
  await client.close();
}
