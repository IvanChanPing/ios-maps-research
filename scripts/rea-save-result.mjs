import { createReadStream, createWriteStream } from 'node:fs';
import { createHash } from 'node:crypto';
import { Readable } from 'node:stream';
import { pipeline } from 'node:stream/promises';
import { bufferedJsonParts, jsonParts } from './vendor/rea-jsonSerialization.mjs';

/**
 * Purpose: persist complete REA replies without a document-sized JS string.
 * Invocation: rea-session.mjs calls saveResult after each completed MCP request.
 * Contract: reuse REA's bounded, surrogate-safe JSON encoder, exclusive creation
 * and stream backpressure. Hash emitted UTF-8 bytes and independently read/hash
 * the file before returning. A failed save rejects to the retained-input error
 * handler; a partial destination remains evidence and is never overwritten.
 * Verification: real retained replies and the original cache-image inventory
 * supply round-trip inputs; the lost failed reply cannot be recreated here.
 */
export async function saveResult(path, result) {
  const expected = createHash('sha256');
  let bytes = 0;
  function* chunks() {
    for (const part of bufferedJsonParts(jsonParts(result, true))) {
      expected.update(part, 'utf8');
      bytes += Buffer.byteLength(part, 'utf8');
      yield part;
    }
  }
  await pipeline(
    Readable.from(chunks(), { objectMode: false }),
    createWriteStream(path, { flags: 'wx' }),
  );
  const actual = createHash('sha256');
  for await (const part of createReadStream(path)) actual.update(part);
  const sha256 = expected.digest('hex');
  if (actual.digest('hex') !== sha256) throw new Error('Evidence readback mismatch');
  return { bytes, sha256 };
}
