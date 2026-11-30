/**
 * Purpose: distinguish retained transport-limit replies from failed analysis.
 * Invocation: rea-session.mjs calls this after saving a complete error receipt.
 * Contract: return only the inspected server's same-evidence paging continuation;
 * malformed JSON, absent references and all other errors return null. The caller
 * reports ordinary completed errors, stops that batch and retains the session
 * for explicit recovery/close. Never execute a suggested tool here. Only a
 * completed RPC result is inspected; no live task is timed out.
 * Verification: recorded native response-limit fixture plus malformed, unrelated
 * and mismatched-reference cases; actual subsequent paging is checked separately.
 */
export function retainedContinuation(result) {
  if (!result.isError) return null;
  const text = result.content?.find(part => part.type === 'text')?.text;
  if (typeof text !== 'string') return null;
  let diagnostic;
  try {
    diagnostic = JSON.parse(text)?.error;
  } catch (error) {
    if (!(error instanceof SyntaxError)) throw error;
    return null;
  }
  const limits = diagnostic?.details?.reported_limits;
  const reference = limits?.evidence_reference;
  const continuation = limits?.continuation;
  if (diagnostic?.code !== 'resource_constraint' || diagnostic.details?.resource !== 'transport'
      || reference?.kind !== 'retained-evidence' || typeof reference.evidence_id !== 'string'
      || continuation?.name !== 'inspect_analysis_view'
      || continuation.arguments?.source?.kind !== 'retained-evidence'
      || continuation.arguments.source.evidence_id !== reference.evidence_id) return null;
  return continuation;
}
