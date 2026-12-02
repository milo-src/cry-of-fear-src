# Ambient sound: class binding, StartPlayFrom и engine routing

Пять новых сохранённых C-файлов оригинального server hl.dll, SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. [evidence.json](evidence.json) содержит 11 C/11 native ASM, два PE exports, CAmbientGeneric RTTI/vtable, три ENTVARS descriptors, литералы и engine slots. [capture.py](capture.py) воспроизводит данные; [verify.py](verify.py) независимо проверяет PE mapping, каждый byte row, таблицы и ABI anchors. Автор прочитал пять primary C/native bodies; отдельный аналитик и runtime эквивалентность не заявляются. Игра и DLL не исполнялись.

Этот пакет устанавливает пути отправки звука и начало playback. Полный ambient lifecycle, RampThink, ToggleUse и modulation initialization остаются следующей частью разбора. Support dynamic emitter100fc9f0, suit wrapper100fcaf0, sentence resolver100fe300 и HudText1011a220 уже REVIEW и не засчитываются повторно.

## Данные и маршруты

E=private CAmbientGeneric, V=[E+4], G=[10223188], S=[G+98h]. Адреса и смещения hex. RTTI CAmbientGeneric → CBaseEntity, mdisp=0; allocation154h, vtable101de4fc. V.message1d8 содержит string_t имени sample/sentence; spawnflags1a4 bit40h выбирает путь через игрока в StartPlayFrom.

| Поле E | Роль, доказанная аргументами engine wrapper |
|---|---|
| dc | float attenuation |
| 11c | integer pitch |
| 12c | signed integer volume в сотых; преобразуется через double0.01 |
| 14c | сохранённый edict для EmitSound |
| 150 | сохранённый integer channel |
| 78 | Think callback, назначается RampThink100fd870 |

Это роли consumers, а не восстановленные имена save descriptors. Кто именно устанавливает поля14c/150 и modulation state, требуется доказать в Spawn/Precache/Init.

```text
ambient_generic export → private factory → CAmbientGeneric vtable
StartPlayFrom:
  bit40 absent → dynamic EmitSound(stored edict/channel, SND_SPAWNING, state parameters)
  bit40 set → player1 / offset0 fallback → suit wrapper(channel6, suitvolume, randomized pitch)
  both → callback RampThink; schedule .1

EmitAmbient wrapper101182b0:
  snapshot origin → resolve !sentence if needed → engine EmitAmbientSound
  !sentence branch always → HudText helper(original name, original origin pointer)
Stop wrapper1001e990 → dynamic EmitSound wrapper(volume0,attenuation0,SND_STOP,pitch100)
```

## 0x101004a0 — ambient_generic_ExportThunk

PE export ambient_generic, ordinal378, является пятибайтовым JMP на factory100fc710. Cdecl(entvars*); возвращаемый EAX private object pointer проходит через thunk без изменения ABI.

EAT/name/ordinal сопоставлены непосредственно с PE, target не forwarder. Сохранённая декомпиляция разворачивает factory внутрь export, но native body равен E9+rel32 длиной5. Это отдельный сохранённый C-файл для каталога, не второе выполнение allocation или полноценный конструктор класса.

## 0x100fc710 — CAmbientGeneric_ResolveOrCreatePrivateData

Разрешает существующий private object по entvars или выделяет154h bytes и пишет vtable101de4fc с pev pointer. Cdecl(entvars*), 92 native bytes, RET и EAX pointer; Spawn/Precache/Think здесь не вызываются.

Если входной VNULL, вызывает engine CreateEntity10222f9c; при ненулевом edict V=edict+80h. Затем читает V.containingedict20c. Если edict ненулевой и private edict+7c ненулевой, возвращает его без RTTI/classname проверки и без перезаписи pev. Иначе вызывает PvAllocEntPrivateData(edict,154h). Success пишет только [allocation]=vtable и [allocation+4]=V; остальные поля не инициализирует в этом теле.

Failure paths не являются безопасными NULL returns: если CreateEntity возвращаетNULL, следующий V+20c разыменовывается; если allocationNULL, native XOR EAX,EAX затем MOV[EAX+4],V. Это поведение сохранённого executable, не рекомендуемая реализация нового allocator. Политика zero-fill/attachment в engine остаётся границей.

Vtable bindings обнаруживают следующую очередь: Spawn100fe830, Precache100fd680, KeyValue100fcef0, Save100fe6b0, Restore100fddf0, Caps100fd650. Think+e0=1000e2a0 и Use+e8=1000e2e0 — уже REVIEW базовые dispatchers; callbackRampThink не доказывает прямой virtual override. Эти связи не закрывают ещё не прочитанные lifecycle тела.

## 0x100fed00 — CAmbientGeneric_StartPlayFrom

Запускает звук по выбранному маршруту и после возврата wrapper всегда назначает E.Think=RampThink100fd870 с schedule0.1f. Thiscall без stack arguments, RET; PE decorated export ?StartPlayFrom@CAmbientGeneric@@QAEXXZ имеет ordinal293 и напрямую указывает на это188-byte тело.

Сначала snapshot sample=S+V.message, затем читает spawnflags bit40h. При отсутствии bit40 передаёт100fc9f0(E.edict14c,E.channel150,sample,volume,E.attenuationdc,flags100h,E.pitch11c). Volume=f32(double(signed E.volume12c)*double0.01), подтверждён CVTDQ2PD/MULSD/CVTPD2PS и literal101a46f0. Нет промежуточного int→float перед умножением. Flags100h соответствуют SND_SPAWNING в pinned util.h. Здесь нет проверки stored edictNULL и fallback на собственный pev.edict, который встречается в других callers.

При bit40 выбирает engine PEntityOfEntIndex(1) через10223068. ЕслиNULL, вызывает PEntityOfEntOffset(0) через1022305c. У ненулевого результата читает private+7c, затем private.pev+4 и containingedict20c; отсутствующие edict/private приводят к незащищённому разыменованию. Не проверяет IsPlayer/IsAlive/maxClients и не использует activator: у метода его нет.

Этому получателю передаёт100fcaf0(edict,sample). Existing [sentence lifecycle](../server-sentence-lifecycle/contract.md) доказывает channel6=CHAN_STATIC, float suitvolume, attenuation0.8f, flags0, pitch100 либо RandomLong(0,6)+98 после RandomLong(0,1). RNG вызывается до ordered(double(volume)>double0.05) gate. Этот путь не передаёт сохранённые E.volume/attenuation/pitch и не сохраняет SND_SPAWNING; suppression wrapper не отменяет последующее назначение RampThink.

После любой штатно вернувшейся ветви пишет E+78=100fd870 и virtual+8(0.1f), даже если sample не найден или suitvolume suppresses playback. Virtual+8=1000e1f0 передаёт(delay,correctionMode0) в parent-aware scheduler10017110: [scheduler contract](../server-queue-b/contract-parent.md). Нет собственной проверки active/looping, инициализации ramp fields, смены spawnflags или гарантии успешного звука. Полный алгоритм RampThink не заявлен закрытым этой связкой.

## 0x1001e990 — Sound_StopThroughDynamicWrapper

Передаёт100fc9f0(edict,channel,sample,0.0f,0.0f,SND_STOP32,pitch100). Cdecl(edict*,int channel,const char* sample), RET; локальных guards, callback/timer mutations или обращения к engine EmitAmbientSound нет.

Три входных arguments передаются без изменения, плюс четыре фиксированных значения. Поэтому это не непосредственный engine stop с обходом остальных механизмов: dynamic wrapper продолжает проверять sentence prefix, разрешать !name и вызывать HudText helper даже для stop. Он также сохраняет свой global volume attenuation путь, хотя volume здесь0. Нет гарантии success-return и нет возврата специального boolean.

## 0x101182b0 — EmitAmbientSound_WithSentenceAndHudText

Передаёт engine EmitAmbientSound10222fc0 позиционный звук с семью аргументами, предварительно копируя xyz и при необходимости разрешая !sentence. Cdecl(edict*,origin*,sample*,float volume,float attenuation,int flags,int pitch), RET; wrapper имеет220 native bytes.

Origin.xyz копируется в stack vector до проверки sample и до resolver. OriginNULL не защищён даже при sampleNULL. Если sampleNULL или первый byte не'!', вызывает engine(edict,&snapshot,sample,volume,attenuation,flags,pitch) напрямую. NULL/empty sample не отклоняется wrapper; фактическое поведение определяет engine. Своего clamp volume/pitch/attenuation, precache или глобального ослабления громкости здесь нет.

Для sample[0]=='!' вызывает100fe300(originalSample,scratch32). Nonnegative index разрешает engine emit с новым scratch string !index и тем же origin snapshot. Отрицательный index пропускает emit; отдельного Unable-to-find warning в этом wrapper нет. В обеих случаях затем1011a220(originalSample,originalOriginPointer), не scratch string и не snapshot vector. Исходная позиция для HudText поэтому может отличаться от сохранённой позиции звука после engine/resolver callbacks.

Existing [sentence resolver](../server-sentence-groups/contract.md) и [HudText routing](../server-sentence-lifecycle/contract.md) доказывают: resolver ищет имя после первого символа и при успехе формирует числовую строку; HudText повторяет PAS message по eligible client predicates с NULL recipient. Не переименовывать этот вызов в гарантированную однократную адресную отправку конкретному игроку. Полнота engine playback/PAS/client rendering здесь не проверялась.

Dynamic emitter100fc9f0 использует другой engine slot EmitSound10222fbc, передаёт channel вместо origin и при global10226489!=0 масштабирует volume через double0.25, кроме точного pointer101a8e8c на literal player/morphine_dream.wav. Это pointer comparison, не сравнение текста. Для !sentence его HudText получает edict+88h. Эти support native различия объясняют, почему объединение двух wrappers в один безусловный путь изменит оригинал; новые REVIEW для support здесь не добавляются.

## Следующая очередь

Пять первичных записей закрыты; шесть support C повторно не засчитываются. Показаны exact routing, failure paths и snapshot timing, но состояние active/looping, preset initialization, fade/pitch/LFO и полная реакция на USE остаются открытыми.

Далее CAmbientGeneric Spawn100fe830, Precache100fd680, KeyValue100fcef0, Save100fe6b0, Restore100fddf0, Caps100fd650; InitModulation100fccc0; RampThink100fd870 и ToggleUse100ff9b0. Все эти адреса pending при сверке перед Pass72. StartPlayFrom, ambient_generic export/factory и два wrappers из этого пакета не возвращать в очередь. Speaker и trigger_sound остаются после ambient; radio_sentence и CSoundEnt pool уже REVIEW. Перед новым credit сверять актуальный каталог.
