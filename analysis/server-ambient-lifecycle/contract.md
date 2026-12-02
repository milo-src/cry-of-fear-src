# CAmbientGeneric: lifecycle and modulation initialization

Static binary contract, Pass73. Original server hl.dll SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. No target execution, implementation or deployment. Seven primary addresses; support functions do not receive additional REVIEW credit. Evidence: [raw PE records and retained C/ASM hashes](evidence.json), [capture](capture.py), [independent mapper and assertions](verify.py). Author semantic review; no separate analyst peer claimed.

Notation: E = private object, V = [E+4], G = [10223188h], S = [G+98h]. Offsets and addresses hexadecimal; decimal constants/formulas stated explicitly. Native RTTI at vtable101de4fc is CAmbientGeneric → CBaseEntity, both mdisp0; allocation154h and base dispatchers are in [routing](../server-ambient-routing/contract.md). Vtable slots2c/30/34/38/3c/40 map to Spawn/Precache/KeyValue/Save/Restore/ObjectCaps below. Think callback is E+78; Use callback E+80, not E+84. Scheduler slot8 forwards a float delay and mode0 to slot4; base scheduler/cancel semantics remain [parent contract](../server-queue-b/contract-parent.md).

Own native descriptors at10219978: m_flAttenuation E+dc FIELD_FLOAT(0), m_fActive+144 FIELD_BOOLEAN(12), m_fLooping+148 FIELD_BOOLEAN(12), m_iChannel+150 FIELD_INTEGER(10), m_pPlayFrom+14c FIELD_EDICT(6), m_dpv+e0 FIELD_CHARACTER(14), count100. All flags0; first five counts1. The source reference is an edict and serialized through the serializer's entity mapping, not a raw permanent pointer. The modulation structure is a raw 100-byte block, not 25 independently named save fields. See [serializer](../server-serializer/contract.md) and [save dispatch](../server-save-dispatch/contract.md).

The 25 signed DWORDs in m_dpv, in native order, are: e0 preset; e4 pitchrun; e8 pitchstart; ec spinup; f0 spindown; f4 volrun; f8 volstart; fc fadein; 100 fadeout; 104 lfotype; 108 lforate; 10c lfomodpitch; 110 lfomodvol; 114 cspinup; 118 cspincount; 11c pitch; 120 spinupsav; 124 spindownsav; 128 pitchfrac; 12c vol; 130 fadeinsav; 134 fadeoutsav; 138 volfrac; 13c lfofrac; 140 lfomult. Names are analysis notation inferred from key parsing and native consumers, not recovered source member symbols. Presets1..27 have all 25 values retained in evidence.json, at10218e84 + 100*index; first10218ee8, last10219910, end10219974 exclusive. These are initial PE bytes, not a claim that runtime data is immutable. No names for individual presets are invented.

Boundary: RampThink100fd870 and ToggleUse100ff9b0 remain pending. Their transitions, LFO waveform evaluation, ramp cadence and stopping behavior are not closed by this packet. Preset initialization, lifecycle, save schema and initial sound routes are covered; reaching either callback is not evidence that its full body is understood.

## 0x100fe830 — CAmbientGeneric_Spawn

Создаёт состояние ambient_generic: выбирает attenuation, проверяет имя звука, устанавливает Think/Use, looping и active, затем вызывает виртуальный Precache. При пустом имени сообщает об ошибке и назначает удаление через 0.1 секунды.

thiscall E, RET or tail JMP vtable+30. First reads V.spawnflags1a4 and sets E.attenuationdc with priority bit1 → 0.0, else bit2 → 2.0, else bit4 → 1.25, else bit8 → float0.8, else1.25. With bits4 and8 together, bit4 wins. Attenuation is written even when the subsequent sample check fails. Valid sample requires V.message1d8 !=0 and strlen(S+message)>=1; whitespace and one-character names are accepted here.

Valid path writes V.solid10c=0 and freshly fetched V.movetype108=0, E.Think78=RampThink100fd870, calls CancelThink10017ad0, writes E.Use80=ToggleUse100ff9b0, E.active144=0, E.looping148=(~(V.spawnflags>>5))&1, then tail-calls virtual Precache slot30. It does not set effects/EF_NODRAW, set a model, initialize channel/source edict or call base Spawn. Initial allocation policy is not assumed to be a constructor that sets every untouched field.

Invalid path calls engine AlertMessage1022303c severity4 using literal101de628 `ambient_generic "%s" at (%f, %f, %f) has no sound file\n`, S+V.targetname1d0 and three origin floats converted to double varargs. It schedules float0.1 through slot8 BEFORE writing E.Think78=SUB_Remove101028e0. Native stack write at100fe94c proves the delay omitted by the saved C signature. This path does not install Use, initialize active/looping, or invoke Precache.

## 0x100fd680 — CAmbientGeneric_Precache

Кеширует обычное имя звука, инициализирует модуляцию, находит необязательный источник по target и запускает активный looping-звук сразу либо откладывает StartPlayFrom. Повторный вызов не обнуляет прежние active и источник при неподходящих флагах или неудачном поиске.

thiscall E, RET. Saves sample pointer S+V.message before helpers. Calls10116a30 only when message !=0, strlen(sample)>1 and sample[0]!='!'; wrapper tail-jumps engine PrecacheSound10222f4c without filesystem validation. Thus a one-character name passes Spawn but is not precached. Calls InitModulation100fccc0 unconditionally. When !(spawnflags&10h) and looping148!=0, sets active144=1; the else branch does not clear active. Fresh Spawn has already cleared it, but a repeated call can retain it.

If V.target1cc !=0, calls resolver10118590(NULL,S+target). Its native body first calls10118980 and falls back on10118480(start,"targetname",value), rather than bypassing that resolver. Success stores found.pev.containing_edict20c in E.source14c. Failure sends severity1 warning literal101de660 with targetname and target strings, and leaves previous source14c untouched. A zero target also leaves it untouched. Channel150 is not assigned here.

After lookup, active==0 returns with no new schedule. Active with source14c==0 and !(flags&40h) calls EmitAmbient101182b0(own edict, &V.origin, original sample snapshot, f32(double(i32(E.vol12c))*double0.01), attenuationdc, SND_SPAWNING100h, pitch11c), then schedules float0.1; this branch does not rewrite Think. Active with a source or flag40h instead writes Think78=StartPlayFrom100fed00 and schedules0.1. StartPlayFrom later selects dynamic/suit routing and changes Think to RampThink as documented in the previous packet. Do not silently add an active reset, source reset, channel default, or immediate dynamic emit to this routine.

## 0x100fcef0 — CAmbientGeneric_KeyValue

Разбирает 14 собственных ключей ambient_generic через atoi с различными ограничениями; неизвестные ключи передаёт базовому KeyValue. Успешное распознавание выставляет handled=1, но не запускает звук и не переинициализирует модуляцию.

thiscall(E,kv), RET4. Key pointer kv+4, value kv+8, handled kv+c. All matches case-sensitive: channel/preset/pitch compare inline; remaining eleven use exact-byte equality1000aba0. Every accepted value uses atoi1016b55e. No float parser. Every own success writes handled1; unknown forwards1000dba0(E,kv) without first clearing handled. Raw signed result is retained for channel and preset. Lifetime/overflow behavior of malformed atoi inputs is not expanded into an invented custom parser.

| Key | E offset | Assignment after atoi n (decimal bounds) |
| --- | --- | --- |
| channel | 150 | n, no clamp |
| preset | e0 | n, no clamp |
| pitch | e4 | clamp(n,0,255) |
| pitchstart | e8 | clamp(n,0,255) |
| spinup | ec and120 | rate(n) |
| spindown | f0 and124 | rate(n) |
| volstart | f8 | clamp(n,0,10)*10 |
| fadein | fc and130 | rate(n) |
| fadeout | 100 and134 | rate(n) |
| lfotype | 104 | n>4 ?2:n; negatives and4 preserved |
| lforate | 108 | clamp(n,0,1000)<<8 |
| lfomodpitch | 10c | clamp(n,0,100) |
| lfomodvol | 110 | clamp(n,0,100) |
| cspinup | 114 | clamp(n,0,100) |

rate(n)=0 when n<=0; otherwise (101-min(n,100))*64. Positive slowest input1 gives6400;100 or larger gives64. Both working and saved ramp rate are updated. The table deliberately has no own volume/volrun key: InitModulation derives volrun from V.health unless a preset overwrites it. Lookup literals and all14 atoi call sites are pinned by the verifier.

## 0x100fe6b0 — CAmbientGeneric_Save

Сохраняет базовую сущность, затем шесть собственных дескрипторов CAmbientGeneric, включая весь стобайтовый блок модуляции и ссылку на источник звука. Возвращает результат сериализатора без принудительной подмены на единицу.

thiscall(E,writer), RET4. Calls base Save10018000 first; failure returns0 and skips own block. Success selects diagnostic owner S+V.targetname if string_t !=0, otherwise S+V.classname (empty nonzero string does not trigger fallback). Calls1011adc0 with ECX=writer and stack(owner,"CAmbientGeneric",E,10219978,6), then returns its EAX. Descriptor order/types/counts are given above and decoded from native bytes, not inferred from a similar SDK class. Think/Use and base fields belong to the separate base serialization contract.

## 0x100fddf0 — CAmbientGeneric_Restore

Восстанавливает базовую сущность и собственный блок CAmbientGeneric по тем же шести дескрипторам. Сам этот override не запускает Precache, InitModulation, поиск источника или новое планирование Think.

thiscall(E,reader), RET4. Calls base Restore10017f30 first; failure returns0. Success calls10117010 with ECX=reader and stack("CAmbientGeneric",E,10219978,6), returns helper EAX. Native own block stores m_pPlayFrom as FIELD_EDICT and m_dpv as100 FIELD_CHARACTER bytes; do not reconstruct it as a freshly initialized preset or persist an absolute edict address. External restore dispatcher/base behavior is covered in linked packets; absence of local restart calls is not a claim that the entire load pipeline never invokes Precache.

## 0x100fd650 — CAmbientGeneric_ObjectCaps

Возвращает нулевую маску возможностей; если E.parent14 задан, перед возвратом вызывает его виртуальный ObjectCaps и отбрасывает результат. Сам по себе не помечает ambient_generic как DONT_SAVE.

thiscall E, 15 native bytes. ECX=[E+14]; if nonnull, call [parent.vtable+40h]; XOR EAX,EAX; RET. Side effects of the parent call must remain even though its mask is not propagated. This is not a constant-return stub safe to remove blindly.

## 0x100fccc0 — CAmbientGeneric_InitModulation

Инициализирует громкость, высоту тона, ramp-состояние и фазу LFO; при выбранном пресете копирует все 25 DWORD из нативной таблицы. Сохраняет особенности оригинала: signed-проверку индекса без нижней границы, фиксированную точку с восемью дробными битами и позднее изменение pitch100 на101.

thiscall E, RET, no engine calls. First E.volrunf4=clamp(CVTTSS2SI(f32(V.health164*float10.0)),0,100). SSE conversion truncates toward zero; NaN/overflow with masked invalid exception yields INT_MIN then clamps to0. If preset e0 !=0 and signed preset<=27, copies exactly25 DWORDs from10218e84 + wrap32(100*preset) into E+e0..143 via REP MOVSD. There is NO positive lower-bound check: negative indices also enter the copy, potentially accessing unrelated/out-of-image memory. This was not executed. Preset0 and signed>27 skip the copy. A valid preset overwrites the just-computed health volume and all modulation state. Captured27 rows all have trailing runtime members118..140 zero in initial PE data.

Only after a preset copy: for each positive spinup/spindown/fadein/fadeout value n, convert to wrap32((101-n)<<6); nonpositive values are retained as saved rates120/124/130/134. Multiply volstartf8 and volrunf4 by10 with32-bit wrapping and no extra clamp; shift lforate108 left8. These conversions do not run on the already converted manual KeyValue path. The whole-table copy and subsequent scaling order must be retained.

Universal initialization: fadeinfc=fadeinsav130; fadeout100=0; vol12c=(fadeinsav!=0 ? volstartf8 : volrunf4). spinup ec=spinupsav120; spindownf0=0; pitch11c=(spinupsav!=0 ? pitchstarte8 : pitchrune4), replacing exactly0 with100. Sets lfofrac13c=0; pitchfrac128=wrap32(pitch<<8); volfrac138=wrap32(vol<<8). Takes two's-complement absolute value of lforate108 (INT_MIN remains negative under wrapping), sets cspincount118=1. lfomult140 is not explicitly reset on this universal path; preset copying resets it through its bytes.

If cspinup114!=0, sets pitchrune4=min_signed(255,wrap32(trunc_signed(wrap32(255-pitchstart)/cspinup)+pitchstart)). Uses IDIV, upper clamp only; custom/corrupt states can retain negative values or cause INT_MIN/-1 division overflow. Ordinary clamped KeyValue values do not produce that case. Finally, if (spinupsav!=0 OR spindownsav!=0 OR (lfotype!=0 AND lfomodpitch!=0)) AND selected pitch==100, writes pitch11c=101. This happens AFTER pitchfrac was set to100<<8 and does not update that fraction. It neither changes active/looping/source/channel nor schedules a callback. Next required analysis: RampThink and ToggleUse consuming this exact state.
