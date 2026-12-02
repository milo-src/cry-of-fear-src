# PASS116 — полные world keys и связь slot-model → MPModel → руки

Статический анализ оригинальных `hl.dll` и `client.dll`: SHA-256 закреплены в evidence.json. Прочитано полное server тело101208e0..10120e9d; client leaf1003a170..17c, registration window и полный fingers helper100648d0..10064a37 сверены по native. Ни DLL, ни игра не запускались. Это дополнение к ранее частичным REVIEW и соединение ранее раздельных доказательств, **0 новых saved-C карточек**; счётчик файлов не увеличивается.

Основная навигация: `analysis/server-client-admission/contract.md` описывает серверный выбор модели; `analysis/graphics/studio-custom-protocol.md`, `studio-texture-replacements.md`, `studio-material-contract.md` — прежние клиентские контракты. Старые документы не переписаны: их ограниченный scope сохранён. Полная локальная карта world handler ниже расширяет прежнюю карточку WorldSettings_KeyValue_CustomTexturePaths; её утверждение о частичном разборе относится к прежнему пакету.

## CWorld::KeyValue101208e0 — все 24 распознаваемых ключа

Thiscall ECX=W, один stack argument K, RET4. K+4=key pointer, K+8=value pointer, K+c=handled DWORD. W+4=V. Связь со slot34 native CWorld vtable101e6a48 закреплена pointer bytes. Нет NULL checks W/K/key/value в данном теле. Сначала сохраняет W, затем **безусловно BYTE[10222f24]=0 на каждом входе**, до определения key, включая неизвестный key. Первые три сравнения inline bytewise strcmp, остальные используют1000aba0 bool equality. Все сравнения case-sensitive, без trim/normalization.

В таблице offsets hex. «Handled» означает записать K+c=1; для всех24 распознанных ключей это происходит независимо от нулевого результата atoi/AllocString. Знакомые ключи не передаются base handler. Numeric conversions вызывают исходные CRT helpers; обработка locale, ошибок и overflow в глубине CRT здесь не считается полностью разобранной.

| Ключ | Действие после совпадения |
|---|---|
| skyname | CVarSetString("sv_skyname",value), handled |
| materialstxt | CVarSetString("sv_custommaterials",value), handled |
| sounds | atoi1016b55e(value)→globals+8c, handled |
| nosimon | atoi(value)!=0 → BYTE10222f24=1; при0 оставить уже выполненный0; handled |
| WaveHeight | x87 result numeric1016f5ec(value) × double0.125 → float32 V+148; handled; перечитать V+148 и CVarSetFloat("sv_wateramp",value) |
| MaxRange | numeric1016f5ec(value) → float32 V+1fc; handled |
| chaptertitle | AllocString(value)→V+1d4 (world переиспользует netname), handled |
| player1 | AllocString(value)→W+e0; handled |
| player2 | AllocString(value)→W+e4; handled |
| player3 | AllocString(value)→W+e8; handled |
| player4 | AllocString(value)→W+ec; handled |
| customsleeve | AllocString(value)→W+f0; handled |
| customfingers | AllocString(value)→W+f4; handled |
| customgloves | AllocString(value)→W+f8; handled |
| doctormap | AllocString(value)→W+dc; handled |
| startdark | atoi(value)!=0 → V.spawnflags+1a4 OR1; handled |
| newunit | atoi(value)!=0 → CVarSetFloat("sv_newunit",1.0); handled; при0 setter не вызывается |
| gametitle | atoi(value)!=0 → V.spawnflags OR2; handled |
| mapteams | AllocString(value)→V+1b0; handled |
| defaultteam | atoi(value)!=0 → V.spawnflags OR4; handled |
| allowmonsters | numeric1016f5ec(value) округлить в float32, CVarSetFloat("mp_allowmonsters",result); handled |
| noitemdropping | atoi(value)!=0 → V.spawnflags OR8; handled |
| lobbymap | atoi(value)→V.iuser1+248; handled |
| dualrevolver | atoi(value)→V.iuser3+250; handled |

Неизвестный key после всех проверок: ECX=W, CALL1000dba0(K), затем RET4. Сам world handler не меняет K.handled на этом пути; результат base handler/прочие entity keys — отдельный прежний контракт. Не трактовать неизвестный key как безусловный handled0: входное handled и действия base могут отличаться.

String branches сохраняют именно результат AllocString, включая0/пустую строку; не добавляют `models/`, расширение или ограничения длины, не проверяют существование ресурса. Повторный ключ заменяет previous pooled index. Они не отправляют клиентские сообщения и не сбрасывают client texture cache самостоятельно. V.spawnflags изменяются OR, поэтому value0 у startdark/gametitle/defaultteam/noitemdropping не очищает уже установленный бит. newunit0 не сбрасывает cvar. Это не симметричные boolean setters.

Важная зависимость порядка: `nosimon=1`, затем любой следующий вызов этого handler, например `player1=...`, сначала снимает10222f24. Только очередной nosimon с ненулевым atoi ставит его назад. Это прямое следствие byte stores101208eb/10120a04, не предположение по Ghidra. Не объявляем observed map bug: реальный порядок dispatch и другие writers всё ещё важны. В сохранённом корпусе дополнительные упоминания global есть в10070050 и10070660; MP PlayerSpawn100c9210 читает этот global вместе с102231a1. Они не заменены моделью «вечный map flag».

## Полная локальная цепочка выбора модели и invalidation

```text
world KeyValue player1/2/3/4
  -> AllocString -> world e0/e4/e8/ec
world Precache10120eb0 -> global10223190=W
server ClientUserInfoChanged1001d870 -> MP rules100c79e0
  -> slot1..4: map override, иначе police1..4
  -> после изменения userinfo: MSG_ONE MPModel(size0)
client HookUserMsg10038993 -> leaf1003a170
  -> ready byte104d26c7=0; return1
последующий подходящий studio fingers branch
  -> model selector ->100648d0 -> тот же texture id104d26c8
```

Серверная середина доказана PASS115. Client registration состоит из PUSH1003a170, PUSH literal10146288="MPModel", CALL[101b2650]=HookUserMsg. Handler13байт не читает args/payload и не меняет model string, custom path, active flag или GL texture ID. Он не загружает модель непосредственно и не сбрасывает все текстуры одежды. Поэтому прежнее описание MPModel как пустого уведомления согласуется с точным клиентским действием: только invalidation fingers ready.

Следующий вызов loader зависит от renderer gates, описанных в `studio-material-contract.md`: maxclients>1 либо custom-fingers active10542bb0, подходящая viewmodel/camera/entity ветка, допустимый local player и model selector. Сам packet не расширяет эту цепь до полной engine userinfo→studio model propagation и не утверждает немедленный render после получения сообщения.

## Fingers loader100648d0 — повторная загрузка после MPModel

Сначала при texture ID104d26c8==0 присваивает ему текущий DWORD1018fe8c и увеличивает счётчик, ещё до проверки ready/selector. При ready!=0 выходит; при ready==0 пишет0 снова, а при selectorNULL выходит без loader. Идентификатор не перевыделяется из-за MPModel: handler меняет только ready byte.

Selector — строка, передаваемая100d3cf0(selector,"police3") (прежний byte-equality helper), не bool/force. Match выбирает `police/police3_hands.tga`, mismatch — `police/police_hands.tga`. В обоих случаях10069630(path,0,currentID), сохранить result. После этого strlen(global1018a1dc)>2 включает override: сначала скопировать строку доNUL в stack256 без bound. Для non-police3 в повторный loader передаётся непосредственно1018a1dc. Для police3 повторное копирование начинается с **1018a1d8**, на4байта раньше path; затем к первомуNUL локального буфера копируется11байт suffix из1014d894 (`_black.tga` с trailing bytes), и loader получает local buffer. Нельзя подменять это нормальным удалением расширения `.tga`.

Результат второго loader заменяет результат первого. В конце читает текущий ready byte, при result!=0 заменяет его на1, иначе сохраняет прочитанное значение, затем записывает обратно. Локально ready был сброшен0 до всех calls; если callbacks не изменяли его, failed override оставляет0 даже после успешного base load. Отдельно: отсутствие bound на copies и старт override на−4 — поведение оригинала, не обещание корректного результата для любых строк. Shader/RTX пути этим анализом не затрагиваются.

## Проверки и остаток

`capture.py` воспроизводит один полный server range, два коротких client ranges и полный client helper. `verify.py` проверяет bytes через независимый PE reader, key literals/API slots, destinations/branches, все восемь private pooled-string stores, безусловный nosimon reset, регистрацию и leaf, loader gates/copies. Исторические REVIEW/contract/notes сохранены; catalog TOPICS/WORKBOARD ведут сюда как к расширению и связи.

Открыты: все world/model alias/bulk/save writers и lifetimes; dynamic setters и их полный model branch (прежние custom texture ветки покрывают только часть); engine KeyValue ordering/zero-fill, AllocString/CVar propagation; клиентские engine/studio model callback implementations; delivery ordering MPModel относительно userinfo; numeric CRT details, loader failure/GL context lifetime и runtime визуальное соответствие. Проверка статических байтов не закрывает эти пункты.
