# CLocusBeam и CBeam: создание, концы луча, параметры и срок жизни

Статический разбор оригинального server hl.dll, SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Девятнадцать primary C/native bodies прочитаны; пятнадцать support C и шестнадцать support native ranges сохранены для проверки связей. Это описание оригинального поведения, не готовые компилируемые исходники и не проверка исполнения игры. Предложенные имена методов отделены от подтверждённых RTTI, export и save-field имён.

## Быстрый маршрут

`locus_beam` 100ba020 → factory100b7ff0 → CLocusBeam vtable101d2d80. KeyValue заполняет настройки, Spawn строит beam flags, Use выбирает endpoints и вызывает CBeam_Create100926a0 → factory1008f620 → BeamInit10092850. Endpoints устанавливаются одним из EntsInit10094640 / PointEntInit10098b90 / PointsInit10098bf0, которые вызывают Relink1009a0e0. Далее Use задаёт параметры, необязательный таймер SUB_Remove и FireTargets.

M — CLocusBeam, B — CBeam (в нештатной ветке Use это activator), V=*(object+4), G=*10223188, S=*(G+98), A — входной activator. Числа адресов/смещений без префикса в тексте шестнадцатеричные; размеры с обозначением «байт» десятичные. RTTI: CLocusBeam → CPointEntity → CBaseEntity; CBeam → CBaseEntity. Обе сохранённые таблицы содержат 71 slot до +118. У CLocusBeam непосредственно после таблицы находится строка блока CLocusBeam по101d2e9c.

Поле | M offset | Save type | Назначение
--- | --- | --- | ---
m_iszSprite | dc | 1 STRING | спрайт луча
m_iszTargetName | e0 | 1 STRING | targetname созданного луча
m_iszStart | e4 | 1 STRING | start expression/entity name
m_iszEnd | e8 | 1 STRING | end expression/entity name
m_iWidth | ec | 10 INTEGER | ширина → B.V.scale
m_iDistortion | f0 | 10 INTEGER | искажение → B.V.body
m_fFrame | f4 | 0 FLOAT | B.V.frame
m_iScrollRate | f8 | 10 INTEGER | signed int → B.V.animtime
m_fDuration | fc | 0 FLOAT | относительная задержка удаления
m_fDamage | 100 | 0 FLOAT | B.V.dmg
m_iDamageType | 104 | 10 INTEGER | signed int → B.V.frags
m_iFlags | 108 | 10 INTEGER | верхний nibble beam rendermode

Own descriptors10216c38 содержат count1/flags0 для всех 12 полей. ENTVARS descriptors независимо подтверждают имена переиспользуемых полей: scroll rate хранится именно в animtime138, а damage type — во float frags168. Имя поля engine не следует заменять его прикладным смыслом.

Основания: [evidence](evidence.json), [capture](capture.py), [PE verifier](verify.py). Транзитивные границы: [P/Q resolvers](../server-calculation-resolvers/contract.md), [target lookup и FireTargets](../server-targets/contract.md), [serializer](../server-serializer/contract.md), [parent/scheduler](../server-parent-tree/contract.md), [lifecycle](../server-entity-lifecycle/contract.md). Engine API slots выведены из закреплённого [eiface.h](../../external/hlsdk-portable/engine/eiface.h): PrecacheModel0, SetSize5, CreateEntity21, RemoveEntity22, SetOrigin28, PvAllocEntPrivateData63, AllocString67, IndexOfEdict71, PEntityOfEntIndex72, LoadFileForMe95, FreeFile96.

## 0x100b7ff0 — CLocusBeam_CreatePrivate

Фабрика CLocusBeam: cdecl(V), EAX=object, 92 native байта. При отсутствии private object выделяет 10c/268 байт, записывает vtable101d2d80 и V в object+4. Существующий private object возвращает без проверки класса и без повторной инициализации полей.

При NULL V вызывает CreateEntity21; успешный edict даёт V=edict+80. Далее использует V+20c→edict и edict+7c→private. Для нового private вызывает PvAllocEntPrivateData63 с edict и размером10c. Локально нет memset, constructor chain, обнуления duration, установки ширины или строк. При отказе CreateEntity остаётся чтение NULL+20c; при отказе allocator выполняется запись V по NULL+4. Это свойства native ветвей, не утверждение о штатной достижимости.

Конкретные slots: Spawn2c→100b98f0, Precache30→100b96f0, KeyValue34→100b9270, Save38→100b9830, Restore3c→100b9750, Usee8→100b99c0. Унаследованные timer4→10017110, timer8→1000e1f0, predicate d0→1000db80. Фабрика сама не вызывает Spawn/Precache/Use.

## 0x100ba020 — locus_beam_ExportThunk

PE export locus_beam, ordinal663, — пятибайтовый JMP100b7ff0, bytes e9 cb df ff ff. Принимает ABI фабрики и возвращает её EAX без отдельного создания или настройки.

Развёрнутый фабричный C от декомпилятора не означает второе тело: собственная native граница export — 5 байт. Имя, ordinal, адрес export и JMP проверяются отдельно.

## 0x100b96f0 — CLocusBeam_PrecacheSprite

Precache slot30: thiscall M, RET, 25 native байт. Вычисляет S+M.dc и вызывает cdecl helper10116990(sprite). Не сохраняет model index, не проверяет успех и не меняет собственные поля; EAX helper проходит как побочный результат.

Helper10116990 при NULL/пустом имени выдаёт Warning через AlertMessage и возвращает0; имя с первым '*' возвращает0 без загрузки. Иначе вызывает LoadFileForMe95(name,0), при ненулевом буфере FreeFile96(buffer), затем PrecacheModel0(name) и возвращает его EAX. Неудачная загрузка возвращает0. Наличие файла на диске и дальнейшее engine поведение этим статическим разбором не подтверждаются.

## 0x100b98f0 — CLocusBeam_SpawnBuildFlags

Spawn slot2c: thiscall M, RET, 121 native байт. Сначала вызывает virtual30 Precache; затем берёт свежий V, очищает M108 и преобразует spawnflags в beam flags: 80→40, 100→80, 400→10, 200→20, именно в таком порядке.

Первый TEST/JNS проверяет знак младшего BYTE, то есть bit80, не знак всего DWORD. После каждой успешной промежуточной записи flags перечитывает V.spawnflags; V остаётся сохранённым после Precache. Все невыбранные биты M108 теряются. Нет base Spawn, записи solid=0, создания луча или установки defaults width/duration. Собственный восстановленный m_iFlags будет пересчитан лишь при внешнем вызове Spawn, не самим Restore wrapper.

## 0x100b9270 — CLocusBeam_KeyValue

KeyValue slot34: thiscall(M,K), RET4, 662 native байта. K+4 — key, K+8 — value, K+c — handled. Распознаёт одиннадцать точных case-sensitive ключей из таблицы полей, кроме m_iFlags. Первые три сравнения inline strcmp-style по парам байтов, остальные через boolean StringEquals1000aba0.

Четыре m_isz* передают value в AllocString67 и сохраняют string_t в dc/e0/e4/e8. m_iWidth, m_iDistortion, m_iScrollRate, m_iDamageType вызывают atoi bridge1016b55e и сохраняют EAX в ec/f0/f8/104. m_fFrame, m_fDuration, m_fDamage вызывают atof bridge1016f5ec, затем FSTP DWORD в f4/fc/100. После каждого распознанного присваивания handled=1. Нет clamp, проверки диапазона, отрицательных значений или parse-status.

atoi bridge строит character source из value с нулевым вторым словом и передаёт parser1016a01f аргументы с base10 и флагом1; atof bridge передаёт (value,0) в1016da44 и оставляет результат ST0. Полная CRT грамматика/locale/overflow не восстановлена данным wrapper-разбором. Unknown key передаётся base1000dba0, который имеет собственные parent/flags ветви и выставляет handled0 для неизвестного ему ключа. m_iFlags нельзя приписывать собственную KV ветвь на основании одного save descriptor.

## 0x100b9830 — CLocusBeam_Save

Save slot38: thiscall(M,saveContext), RET4, 95 native байт. Вызывает CBaseEntity_Save10018000; при EAX0 сразу возвращает0. Иначе вызывает WriteFields1011adc0 для блока CLocusBeam и12 descriptors10216c38, возвращая EAX writer без boolean-normalization.

Writer получает ECX=context, stack(ownerLabel,"CLocusBeam",M,table,12). OwnerLabel=S+targetname, если V.targetname ненулевой, иначе S+classname. Base сохраняет ENTVARS и22 base descriptors; своё virtual14 выполняется в base до записи. Own table сохраняет и строки endpoints, и числовые параметры, и уже вычисленный m_iFlags. Wrapper не создаёт beam и не сохраняет отдельный handle ранее созданного beam: такого поля среди own12 нет. Транзитивные правила remapping/ошибок writer принадлежат serializer contract.

## 0x100b9750 — CLocusBeam_Restore

Restore slot3c: thiscall(M,restoreContext), RET4, 49 native байт. Сначала CBaseEntity_Restore10017f30, при EAX0 заканчивает работу; иначе ReadFields10117010 с ECX=context и stack("CLocusBeam",M,10216c38,12). Возвращает EAX reader без преобразования.

Собственный wrapper не вызывает Spawn, не пересчитывает m_iFlags, не создаёт beam, не назначает callback. Это не отсутствие effects у base: base Restore читает ENTVARS/base fields, а при ненулевых modelindex/model выполняет precache, SetModel и восстановление bbox через SetSize; эта ветка возможна независимо от успешности base field read. Затем возвращает сохранённый статус. Уже изменённое inherited state при отказе собственного блока не откатывается. Полнота engine restore sequencing здесь не заявлена.

## 0x100b99c0 — CLocusBeam_UseCreateAndConfigure

Use slot e8: thiscall(M,activator,caller,useType,value), RET10h, 1062 native байта. Читает только activator A. Unsigned switch V.impulse<=3 выбирает четыре режима из table100b9de8; original caller/useType/value не управляют gate и не пересылаются далее.

Режим0 (100b99e4): resolver10118500(NULL,S+M.e4,A) для start, затем такой же для end M.e8; оба вызова происходят до NULL checks. Если любой результатNULL, return без beam/config/FireTargets. Иначе Create100926a0(S+M.dc,M.ec), затем IndexOfEdict для end первым и start вторым, затем EntsInit(B,startIndex,endIndex). Это индексы slot71, не edict offsets slot70.

Режим1 (100b9a8b): P100b8110(&scratch,M,A,S+e4) → копия start; lookup end entity10118500(NULL,S+e8,A), приNULL return. Затем Create, IndexOfEdict(end), PointEntInit(B,&start,endIndex). Режим2 (100b9b24): P для e4, копия start; P для e8, копия end до повторного использования scratch; Create, PointsInit(B,start,end). Режим3 (100b9bb5): P для e4, Q100b8240 для e8 с теми же M/A; копии результатов; Create; end по компонентам ADDSS(start,velocity), затем PointsInit(B,start,end). В отличие от entity lookup failure, vector resolver failure не отменяет создание: P/Q дают описанный в предыдущем контракте mutable fallback vector и диагностику, а не гарантированный ноль.

Нештатный impulse вне0..3 попадает100b9c70: ESI=A и сразу общий suffix настройки. Новый B не создаётся; нет NULL/class check. Activator трактуется как B, его render fields могут быть изменены и callback заменён на SUB_Remove. Возврат при неизвестном режиме был бы изменением оригинального поведения; достижимость такой ветки на реальных картах здесь не установлена.

Общий suffix: из свежего M.V читает rendercolor z/y/x, CVTTSS2SI каждого float, затем signed int→float CVTDQ2PS и запись B.V.rendercolor x/y/z. Аналогично преобразует renderamt. Это усечение через int32, не float-copy и не clamp0..255; invalid-conversion имеет native SSE semantics. Далее M.f0 bits→body114, M.f4 bits→frame134, signed M.f8→float animtime138. Rendermode14c=(M108&f0)|(oldBmode&f), верхние биты вне byte очищаются. M100 bits→dmg1e4, signed M104→float frags168. B.spawnflags |= свежий M.spawnflags&78. B.V перечитывается между stores, а не единожды для всего suffix.

Duration: UCOMISS(M.fc,+0), LAHF, TEST ah,44, JNP пропускает schedule только для ordered ±0. Nonzero, включая отрицательные, и unordered идут дальше. Сначала загружается B.vtable, затем B+78=SUB_Remove101028e0, затем заново M.fc, virtual8(B,delay). В конкретном CBeam slot8=1000e1f0 вызывает virtual4(delay,0), slot4=10017110. Последний выбирает clock V.ltime при movetype7, иначе G.time. Без parentM14, childM1c и V.flags bit20 записывает nextthink104 и M58/M5c=clock+delay; иначе M58=clock+delay и вызывает10018090,100c4880(M,0). Нет clamp delay, гарантии следующего кадра или прямого timer-add в самом Use. Для нештатного B=A используется фактическая таблица A, а не обязательно CBeam scheduler.

После scheduler заново берёт B.V и пишет targetname1d0=M.e0. При ненулевом свежем M.V.target1cc вызывает FireTargets10101ff0(S+target,B,M,3,+0.0): beam/нештатный activator — activator, locus — caller. Нет allocation-result checks в корректных режимах, snapshot lifetime или защиты после callbacks. SUB_Remove101028e0 сначала вызывает cleanup10102c50, затем при ordered health>0 обнуляет health и диагностирует вызов, после чего RemoveEntity22(V.edict). Внутренние cleanup/FireTargets policy закреплены предыдущими контрактами; здесь не заявлено, что создание немедленно наносит damage: собственный Use только задаёт поля.

## 0x1008f620 — CBeam_CreatePrivate

Фабрика CBeam: cdecl(V), EAX=object, 92 native байта. При отсутствии private выделяет dc/220 байт, записывает vtable101c0524 и V в+4. RTTI подтверждает CBeam→CBaseEntity; существующий private возвращается без проверки класса и повторного init.

CreateEntity21/PvAllocEntPrivateData63 и отсутствие guards на ошибки совпадают с описанной CLocusBeam factory схемой, но размер и vtable другие. Никаких собственных endpoint/damage/sprite defaults здесь нет. Slots4/8 привязаны к10017110/1000e1f0, d0→1000db80 возвращает0. Slots2c→1009c670 и30→10099010 требуют отдельного разбора; фабрика их не вызывает и текущий пакет не закрывает весь CBeam lifecycle.

## 0x100926a0 — CBeam_CreateSpriteWidth

Create: cdecl(spritePointer,signedWidth), RET, EAX=B, 56 native байт. Вызывает CBeam_CreatePrivate(NULL), сохраняет B, задаёт B.V.classname как literal101c0d3c("beam") минус свежий S, затем thiscall BeamInit10092850(B,sprite,width), возвращает B.

Это synthetic string_t из pointer subtraction, без AllocString. Нет проверки B наNULL, вызова Spawn, проверки результата Init или отдельного SetModel. Sprite pointer и width передаются без валидации. Новый object создаётся один раз; subsequent configuration выполняется callers.

## 0x10092850 — CBeam_BeamInit

BeamInit: thiscall(B,spritePointer,signedWidth), RET8, 216 native байт. OR V.flags1a8 с20000000; rendercolorXYZ и renderamt устанавливает255.0 (bits437f0000); body114, frame134 и animtime138 обнуляет.

V.modelb8=spritePointer−свежий S. Затем10116990(spritePointer), возврат записывается в modelindexb4 даже при0. Signed width через CVTDQ2PS становится float V.scale148. Skin110, sequence12c и rendermode14c обнуляются. V повторно загружается между stores и после callback. Нет SetModel, bbox, установки classname, health/solid или нормализации ширины. Pointer lifetime/string-base совместимость caller должен обеспечить; сам метод не копирует sprite string.

## 0x1009bfc0 — CBeam_SetStartEntity

SetStartEntity: thiscall(B,rawIndex), RET4, 70 native байт. Записывает sequence12c=((oldSequence&f000)<<12)|(rawIndex&fff), затем PEntityOfEntIndex72(rawIndex) и сохраняет edict в свежий B.V.owner19c.

Дополнительный SHL12 подтверждён native; это не conventional (old&f000)|(index&fff). Engine получает полный rawIndex, не low12. Нулевой edict тоже сохраняется. Метод не вызывает Relink, не проверяет диапазон/класс/serial и не задаёт rendermode. Initializers ниже дополнительно очищают всё кроме low12 в обоих packed fields.

## 0x1009be80 — CBeam_SetEndEntity

SetEndEntity: thiscall(B,rawIndex), RET4, 70 native байт. Записывает skin110=((oldSkin&f000)<<12)|(rawIndex&fff), вызывает PEntityOfEntIndex72 с полным rawIndex и помещает результат в свежий B.V.aiment198.

Последовательность и лишний по conventional формуле shift12 такие же, как у start setter, но owner/sequence не изменяются. NULL result сохраняется без fallback. Relink и rendermode здесь отсутствуют. Не следует заменять этот wrapper назначением одного pointer: getters впоследствии снова разрешают low12 index через engine.

## 0x10094b10 — CBeam_GetStartPositionPointer

GetStartPos: thiscall B, RET, EAX=borrowed vector pointer, 46 native байт. При (V.rendermode&f)==2 вызывает PEntityOfEntIndex72(V.sequence&fff) и возвращает edict+88. При остальных режимах возвращает V+8 (origin).

У entity режима нет NULL guard: NULL edict превращается в pointer88, не fallback origin. Это не значение вектора и не snapshot; дальнейший caller читает текущую память. Attachment bits/orientation не участвуют. Engine callback может изменить B.V, но entity branch использует возвращённый edict pointer.

## 0x10094ac0 — CBeam_GetEndPositionPointer

GetEndPos: thiscall B, RET, EAX=borrowed vector pointer, 67 native байт. При (V.rendermode&f)==0 либо3 возвращает V+50 (angles, используемые как endpoint). Остальные режимы вызывают PEntityOfEntIndex72(V.skin&fff).

Ненулевой edict даёт pointer edict+88. При NULL edict перечитывает B.V и возвращает V+50. В отличие от GetStart, это явный fallback. Нет attachment offset, копирования vector или lifetime protection. Формальное имя angles не означает интерпретацию как углы в данном методе.

## 0x10094640 — CBeam_EntsInit

EntsInit: thiscall(B,startIndex,endIndex), RET8, 85 native байт. V.rendermode=(old&f0)|2; вызывает SetStartEntity1009bfc0, затем SetEndEntity1009be80; после callbacks AND sequence12c и skin110 сfff; вызывает Relink1009a0e0.

Порядок end/start отличается от получения indices в CLocusBeam Use: здесь start setter первым. Upper bits вне старшего nibble byte rendermode теряются, packed attachment bits очищаются уже после setters. Origin/angles напрямую не задаются. Нет NULL checks полученных edicts; последующий GetStart в Relink может получить pointer88.

## 0x10098b90 — CBeam_PointEntInit

PointEntInit: thiscall(B,startVectorPointer,endIndex), RET8, 96 native байт. V.rendermode=(old&f0)|1. Копирует startXY через MOVQ в V.origin8, затем читает sourceZ и записывает V+10; вызывает SetEndEntity1009be80, очищает sequence/skin доlow12 и вызывает Relink.

Start entity setter не вызывается, owner не очищается; end setter обновляет aiment. Это не атомарная копия трёх координат: при alias/overlap sourceZ читается после записи XY. Вектор должен оставаться доступным. Остальные rendermode/packed high bits не сохраняются.

## 0x10098bf0 — CBeam_PointsInit

PointsInit: thiscall(B,startVectorPointer,endVectorPointer), RET8, 99 native байт. V.rendermode&=f0, startXY затемZ→V.origin8, затем свежий V и endXY затемZ→V.angles50. Очищает sequence12c/skin110 доlow12, вызывает Relink1009a0e0.

Entity setters здесь отсутствуют, owner/aiment не меняются. End input читается после start stores; overlapping pointers могут влиять на результат, поэтому две безусловно независимые snapshot копии были бы неточным восстановлением. Никакого trace, clamp или дальнейшего пересчёта end-start здесь нет.

## 0x1009a0e0 — CBeam_RelinkEndpointBounds

Relink: thiscall B, RET, 327 native байт. GetStart10094b10, затем GetEnd10094ac0; сохраняет возвращённые pointers, не snapshots. Последовательно MINSS(start,end) поXYZ→V.minsdc/e0/e4, затем MAXSS(start,end) поXYZ→V.maxse8/ec/f0, с повторными чтениями source pointers и V между stores.

Порядок SSE operands — start первым, end вторым. Equal, signed zero и unordered следуют MINSS/MAXSS second-source semantics; generic min/max с другим NaN/tie выбором меняет результат. Чтения для max происходят после min stores и могут видеть их при alias. Затем вычитает V.origin из mins и maxs отдельно: для каждой тройки арифметика до её stores, с новым V перед maxs. Ширина beam в bounds не добавляется, trace отсутствует.

Передаёт1011a030(V,&mins,&maxs), wrapper вызывает SetSize5(V.edict,mins,maxs). После engine callback перечитывает B.V, берёт &origin и вызывает10119fe0(B,&origin). Последний проверяет virtual d0; для конкретного CBeam это1000db80 (XOR EAX,EAX; RET), поэтому player-offset618/620 branch пропускается. Затем SetOrigin28(freshV.edict,&origin). Bounds и origin pointers передаются engine непосредственно; ошибки, side effects callbacks и dangling endpoint lifetime wrapper не устраняет.

## Границы и следующий маршрут

Сверяются 34 сохранённых C, 35 полных native ranges (включая19-byte atof bridge без C), две RTTI/vtable,12 own save descriptors и25 выбранных ENTVARS descriptors,11 key strings,4 switch targets,11 engine API bindings и export. Support captures не получают новых REVIEW. Проверка raw PE отдельным mapper и воспроизводимость файлов не заменяют semantic review; независимый второй аналитик и runtime equivalence не заявляются.

Следующий участок CBeam: Spawn1009c670, Precache10099010, а также вызываемые ими связи и beam damage/think path. Этот пакет закрывает перечисленные19 локальных тел и связи создания locus beam; он не доказывает полноту renderer, сетевого представления или damage системы.
