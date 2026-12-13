# PASS270 — independent native KeyValue audit

Original server hl.dll SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Full saved C and native bodies read: manager `1010c4e0..1010c61d` (317 bytes), trigger `1010d250..1010d453` (515 bytes). This is static analysis, not a restored implementation or runtime equivalence test.

Both are thiscall `(M, KeyValueData *K)`, callee RET4. EDI caches original M, ESI original K, EBX K.key at +4. The first three names use inline case-sensitive, NUL-terminated, two-byte-at-a-time equality; subsequent names use cdecl exact-equality helper1000aba0, with nonzero meaning equal. No null or length guard. K.value at+8 is read for the selected conversion. Unknown keys delegate to1000dba0 with original M/K, without clearing K.handled first.

|Class|Exact name / literal VA|Destination offset|Conversion|
|---|---|---|---|
|Manager|m_iszPosition /101bfa78|dc|engine AllocString10223054|
|Manager|m_iPosMode /101dfe34|e0|atoi1016b55e|
|Manager|m_iszFacing /101dfe80|e4|AllocString|
|Manager|m_iFaceMode /101dfe8c|e8|atoi|
|Trigger|m_iszPosition /101bfa78|dc|AllocString|
|Trigger|m_iPosMode /101dfe34|e0|atoi|
|Trigger|m_iszAngles /101dfe40|e4|AllocString|
|Trigger|m_iAngMode /101dfe4c|e8|atoi|
|Trigger|m_iszVelocity /101bfa88|ec|AllocString|
|Trigger|m_iVelMode /101dfe58|f0|atoi|
|Trigger|m_iszAVelocity /101dfe64|f4|AllocString|
|Trigger|m_iAVelMode /101dfe74|f8|atoi|

All conversions are cdecl one stack DWORD with caller cleanup4. Full EAX is stored into the selected original M field, then K.handled+c=1. Zero allocation result and zero, negative or out-of-range conversion results are still handled. No fallback defaults, mode normalization, bounds check, partial-key acceptance, case folding, rollback or parsing diagnostics are added here. Converters remain external bounded dependencies; this audit does not claim complete CRT overflow/locale behavior.

The fourth manager key and fourth through eighth trigger keys are helper comparisons. AllocString may be an engine callback, but destination M and K are preserved in nonvolatile registers; the selected destination is not recomputed from mutable key text after the call. Recognized paths do not call the base handler. The key field is cached once; value is read at the selected conversion site. Return EAX is incidental, whereas handled+c is the explicit output used by the dispatcher.

These are raw configuration fields. TriggerUse and workerThink interpret them differently (notably angular modes), so shared field names are not evidence of shared algorithms. No source defaults are inferred from these setters or from allocator behavior.
