# PCMPISTRI interpretation used in this packet

Primary architecture reference: [Intel SSE4 Programming Reference](https://www.intel.com/content/dam/develop/external/us/en/documents/d9156103-705230.pdf), section5.3 and PCMPISTRI, printed page101 / PDF page107. Consulted2026-12-01. This note paraphrases instruction semantics, not an implementation of the game's routines.

For immediate0x0c, elements are unsigned bytes, comparison is equal-ordered, polarity positive, index selects the least significant result bit. ECX receives that index. CF indicates a nonempty result mask; ZF indicates a NUL in the second operand; SF indicates a NUL in the first; OF equals result bit0. AF/PF are cleared. These flags describe the string comparison, not pointer addition overflow or sign.

Accordingly, JA after PCMPISTRI means no candidate and no text terminator; JAE means no candidate. JNO rejects a comparison that does not match at offset0; JNS after a successful offset0 match continues while the pattern block contains no terminator. The preceding ADD instructions do not supply these branch flags.
