/**
 * Purpose: admit independent REA reads concurrently without overlapping lifecycle
 * changes or multiplying heavy decompiles on this shared host.
 * Invocation: rea-session.mjs accepts {parallel:true, requests:[...]}; ordinary
 * arrays remain serial. invoke owns SDK dispatch and durable evidence readback.
 * Contract: validate the complete group before dispatch; reject duplicate output
 * stems, lifecycle/mutation tools and more than one decompile. Await every admitted
 * call even after a transport rejection, then propagate failures together. Completed
 * MCP error replies remain results so the caller can retain the live session.
 * Verification: deterministic barrier/settlement/admission tests plus live REA
 * timing receipts; these establish driver behavior, not app runtime correctness.
 */
const READ_ONLY_TOOLS = new Set([
  'binary_session', 'read_bytes', 'list_procedures', 'procedure_assembly',
  'procedure_callers', 'procedure_callees', 'xrefs', 'inspect_analysis_view',
  'procedure_pseudo_code',
]);

export async function runReadOnlyBatch(requests, invoke) {
  if (!Array.isArray(requests) || requests.length === 0)
    throw new TypeError('Parallel REA requests must be a nonempty array');
  const outputs = new Set();
  let decompiles = 0;
  for (const request of requests) {
    if (!request || !READ_ONLY_TOOLS.has(request.name))
      throw new TypeError('Parallel REA groups admit only explicit read-only tools');
    if (typeof request.output !== 'string' || !/^[a-z0-9_-]+$/.test(request.output)
        || outputs.has(request.output))
      throw new TypeError('Parallel REA outputs must have distinct valid stems');
    outputs.add(request.output);
    if (request.name === 'procedure_pseudo_code') decompiles += 1;
  }
  if (decompiles > 1)
    throw new TypeError('Shared-host parallel groups admit at most one decompile');
  const timing = [];
  const settled = await Promise.allSettled(requests.map(async (request, index) => {
    const row = { output: request.output, tool: request.name,
      started: new Date().toISOString() };
    timing[index] = row;
    try {
      return await invoke(request);
    } finally {
      row.finished = new Date().toISOString();
    }
  }));
  const failures = settled.filter(row => row.status === 'rejected');
  if (failures.length)
    throw new AggregateError(failures.map(row => row.reason),
      'Parallel REA transport/evidence failures; all admitted reads settled');
  return { results: settled.map(row => row.value), timing };
}
