# CFlare: descriptor, persistence и общие virtual slots

PASS142, только статический разбор. Original server SHA256 751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Все24 primary C/native тела прочитаны; маленькие общие callbacks учитываются как отдельные адреса, не как24 новые игровые механики. Slot привязан к native CFlare vtable101a7bbc; это не доказывает единственность владельца общих функций. Нормальный возврат означает возврат при отсутствии fault/exception в callback. ECX=W, P=W160, V=W.pev, G=*10223188; offsets/адреса hex.

## 0x1011f200 — CFlare_Save_native

Сохранение CFlare после общего PlayerWeapon Save. Thiscall(W,save*), RET4, vslot38. Сначала1011ede0(W,тот же save); полный EAX0 немедленно возвращается. При успехе выбирает ownerLabel=G.stringBase98+V.targetname1d0 при nonzero offset, иначе stringBase+V.classname0. ECX=save, stack(ownerLabel,"CFlare",W,1021b820,3)→1011adc0; возвращает полный EAX writer. Это не void, несмотря на декомпилятор. OwnerLabel лишь для диагностики, имя блока — отдельный literal101e67ec. Нет rollback, локального reset или проверки pointers.

Native table1021b820, три16-byte descriptors, count1/flags0: m_bThrowing offset1f8/type12; m_fNextBurnTime offset1fc/type15; m_bThrown offset1f9/type12. Данные и имена прочитаны из raw PE. Generic writer type12 читает raw DWORD, не BYTE и не нормализует bool; type15 float-time записывает относительно save-data time. Поэтому первое поле захватывает1f8..1fb, третье1f9..1fc, включая младший байт m_fNextBurnTime. BYTE W1fa тоже попадает в эти диапазоны, хотя отдельного descriptor для него нет. Это подтверждает имена двух byte readers из предыдущих flare contracts, но не разрешает сузить wire до bool8.

Writer пропускает raw all-zero поля и идёт в порядке descriptors. Если m_bThrown record присутствует, его raw bytes1f9..1fc сериализуются после relative-time record; они не являются только логическим значением m_bThrown. Shared parent сохраняет свои weapon/item/entity блоки до CFlare. Нормальный EAX1 writer не гарантирует целостность всего save и может переживать low-level ошибки, как разобрано в server-serializer. Expiry/state находятся в entvars и не продублированы этими тремя descriptors. Игра и save roundtrip не запускались.

## 0x1011ea60 — CFlare_Restore_native

Восстановление CFlare после общего PlayerWeapon Restore. Thiscall(W,restore*), RET4, vslot3c.1011e7a0(W,context)→при EAX0 вернуть0; иначе ECX=context, stack("CFlare",W,1021b820,3)→10117010 и вернуть полный EAX. Нет собственных post-restore Particle/sound/HUD calls, переназначения Think или исправления flags; side effects могут быть только внутри родителя/общего reader.

Таблица та же: m_bThrowing1f8/type12, m_fNextBurnTime1fc/type15, m_bThrown1f9/type12, count1/flags0. При совпавшем block token reader сначала очищает все перечисленные raw диапазоны, затем декодирует records по именам. Type12=4bytes, type15=4bytes+time adjustment; диапазоны перекрываются. При обычном payload в порядке writer поздний m_bThrown DWORD перезаписывает1f9..1fc, включая low byte восстановленного relative-time float. При пропуске all-zero record такой поздней перезаписи не будет; произвольный порядок records обрабатывается reader в пришедшем порядке. Это не обещание сохранения всех битов таймера после смены time base. Нельзя автоматически заменять на три неперекрывающихся поля или чинить повреждение по догадке.

Block mismatch возвращает0, но уже изменённые родительские блоки не откатываются. После совпавшего token generic ReadFields может вернуть1 при unknown fields/частичных read errors. Состояние W1fa не названо отдельным native field, однако попадает в overlapping bool ranges. Восстановление всех engine entity handles и точное runtime scheduling остаются за пределами этого wrapper.

## 0x1003dc00 — CFlare_GetItemInfo_native

Thiscall(W,ItemInfo*out), RET4, EAX1; vslot13c. Записывает out18=G.stringBase+V.classname, out08=literal"flares", out0c=5, out10=NULL, out14=-1, out1c=-1, out00=2, out04=0, out20=13, out28=1. По ранее восстановленному ItemInfo layout: name, primary ammo/max5, secondaryNULL/max−1, maxClip−1, slot2/position0, id13/weight1. Это descriptor registration, не установка текущего ammo=5 и не выдача clip.

DWORD out24 flags НЕ записывается: сохраняется то, что было в output buffer. Поэтому нельзя приписать flare flags0 только по этому body, даже если вызывающий ранее обнулял buffer. Нет NULL/size guard, AllocString, ammo mutation или изменения W168; out.name использует classname экземпляра, не fixed"weapon_flare" literal. Generic registration1011fb60 копирует descriptor далее, но его initial buffer/policy — отдельная caller boundary.

## 0x1011f6b0 — PlayerItem_SetObjectCollisionBox_native

ECX=W, без args, RET; vslot4c. Прямо пишет V.absmin(+c4)=float32(origin.x−24,origin.y−24,origin.z+0), затем заново получает V и пишет absmax(+d0)=float32(origin.x+24,origin.y+24,origin.z+16). ADDSS с0 для Z действительно присутствует; не подменять bit-copy при обсуждении signed zero/NaN. Float literals24/0/16 проверены в raw PE.

Не меняет mins/maxs/size/solid, не вызывает SetSize/SetOrigin или engine relink. Форма48×48×16 относится к записанным абсолютным bounds, не автоматически ко всей collision shape. No NULL, finite, rotation или scale guards. Ghidra CONCAT44 — артефакт MOVQ двух соседних float, не integer geometry. Универсального EAX return status нет.

## 0x1001e0d0 — Item_Virtual120_WriteZeroVector_native

Vslot120: принимает один stack pointer out, пишет три DWORD0 вout/out+4/out+8, возвращает этот же out pointer в полном EAX, RET4. ECX игнорируется. Это zero vector result через output buffer, не void no-op и не scalar0; отсутствует NULL guard. Более широкое semantic имя vector без caller evidence не назначено.

## 0x1001e760 — Item_Virtual124_NoOp_native

Vslot124: единственная инструкция RET0. Нет чтений объекта/аргументов, writes, calls или определённого EAX/ST0 результата. Stack arguments не снимаются; отличие от RET4 важно для ABI. Не трактовать как boolean false.

## 0x1001e0b0 — Item_Virtual128_ReturnZero_native

Vslot128: XOR EAX,EAX; RET. Возвращает полный DWORD0, ECX/stack args не читает, побочных эффектов нет. Семантический тип bool/int/pointer отдельно не установлен; float0 через ST0 не возвращает.

## 0x1001e5d0 — Item_Virtual12c_NoOp_native

Vslot12c: только RET0. Не читает ECX/аргументы, не меняет объект, не вызывает callback, не определяет результат EAX или ST0. Не boolean-предикат по одному отсутствию тела в декомпиляторе.

## 0x1001e5c0 — Item_Virtual130_NoOp_native

Vslot130: только RET0. Никаких writes/reads/calls и stack cleanup; value return не установлен. Это отдельный native адрес, даже при побайтовом совпадении с другими пустыми callbacks.

## 0x1001f040 — Weapon_Virtual150_NoOp_native

Vslot150: только RET0. No object effects; полный EAX не задаётся, поэтому не считать отказом/успехом по умолчанию. Stack arguments этим callback не снимаются.

## 0x1001e5f0 — Weapon_Virtual154_NoOp_native

Vslot154: единственный RET0. Нет доступа к W/P/аргументам или внешних calls. Никакой bool/status не нормализуется; роль конкретного caller остаётся отдельно от доказанного пустого тела.

## 0x1011f5c0 — Weapon_GetSecondaryAmmoTypeMinusOne_native

Vslot16c: OR EAX,ffffffff; RET. Полный EAX=−1 при любом входном EAX, без обращения к объекту. Shared frame использует slot16c как secondary-ammo index, но при flare ItemInfo.secondaryName=NULL этот lookup там отсекается. Не читает поле W1e0 и не гарантирует безопасную индексацию для иных callers.

## 0x1001e120 — Weapon_Virtual174_ReturnThis_native

Vslot174: MOV EAX,ECX; RET. Возвращает исходный this pointer без проверки/разыменования, stack args не читает. В Ghidra пустое void тело потеряло значимый return; это не no-op с неопределённым EAX и не указатель на owner P.

## 0x1001ed20 — Weapon_Virtual178_NoOp_native

Vslot178: только RET0, без чтений/записей/calls и явного результата. Отсутствие stack cleanup доказано; неизвестную semantic роль не заменять предполагаемой механикой из SDK.

## 0x1001ed30 — Weapon_Virtual17c_NoOp_native

Vslot17c: только RET0. Объект не меняется, EAX/ST0 не устанавливаются. Отдельная запись справочника для этого native адреса, не утверждение о наличии скрытой логики.

## 0x1001f080 — Weapon_Virtual180_ReturnZero_native

Vslot180: XOR EAX,EAX; RET, полный DWORD0. Нет ECX dereference, stack args или side effects; scalar result не float ST0. Конкретное значение0 для caller не именовано без доказательства.

## 0x10018cb0 — Weapon_ExtractDefaultAmmoIntoSelfThenTrue_native

Vslot18c: загрузить vptr[ECX], PUSH ECX, CALL[vptr+184], затем EAX=1; RET. Пропущенный в декомпиляции stack argument — САМ W, а не отсутствие аргументов. ECX при callback также остаётсяW. CFlare slot184→1011d030 (ранее разобранный ExtractDefaultAmmoIntoRecipient), следовательно receiver и recipient одинаковы; helper RET4 снимает pushed argument.

Результат virtual184 игнорируется, после его нормального возврата полный EAX1. Нет guards pointer/clip/ammo, rollback или проверки, действительно ли что-либо извлечено. Возможные списания/default-ammo reset принадлежат helper и применяются к тому же объекту; это не отдельный новый ammo allocator.

## 0x1001ed50 — Weapon_TertiaryAttack_NoOp_native

Vslot1ac, используемый shared frame для tertiary attack: только RET0. Никаких действий/таймеров/ammo mutation, результат не задаётся. Наличие tertiary input в общем dispatcher не означает реализацию tertiary attack у flare.

## 0x1001f070 — Weapon_Virtual1b0_NoOp_native

Vslot1b0: только RET0, no reads/writes/calls/defined return. Привязка слота проверена; semantic имя действия оставлено открытым.

## 0x1001e920 — Weapon_Virtual1b4_NoOp_native

Vslot1b4: только RET0. Нет изменения rage/боезапаса/состояния и нет нормализованного return. Не объявляется boolean0 по пустому Ghidra C.

## 0x1001e930 — Weapon_RageNeededCallback_NoOp_native

Vslot1b8: только RET0. Shared weapon frame вызывает его при signed W14c<1, но этот override не меняет W14c, не пополняет rage и не задаёт return. Поведение последующего clamp остаётся общей логикой1011d560.

## 0x1001e0c0 — Weapon_RageDecreaseInterval075_native

Vslot1bc: FLD DWORD[101a9720]; RET, literal IEEEfloat0.75. Результат в x87 ST0, не вEAX; shared frame прибавляет его к now для W154. Не читает объект, RNG, skill/cvar или args. Это период generic rage callback, не скорость горения flare.

## 0x1001e980 — Weapon_Reload_NoOp_native

Vslot1c0, shared Reload action: только RET0. Не меняет reserve/clip/W1f0/deadlines, не проигрывает анимацию и не задаёт bool result. Flare maxClip−1 дополнительно влияет на допуск Reload в общем dispatcher; сам callback всё равно пуст независимо от caller.

## 0x1011ece0 — Weapon_ClearPlayerModelsAndRequestRulesSelection_native

Vslot1c8, ECX=W, без stack args, RET. СохранитьW вEDX и заранее PUSH W как ВТОРОЙ аргумент будущего rules call. Current P=W160, V=P.pev; V.viewmodel(+bc)=0. Заново прочитать P/V; V.weaponmodel(+c0)=0. Затем ECX=global rules10222ee4, PUSH current P и CALL[rules.vptr+1c](P,W). Декомпилятор потерял второй аргумент из более раннего PUSH EDX. При ожидаемом callee RET8 stack сбалансирован; это не one-argument callback и не передача только P.

После callback plain RET без проверки результата/rollback; EAX сохраняет callback result, но его boolean смысл этим wrapper не нормализован. Нет NULL rules/P guards, inventory remove или самостоятельного Holster/Deploy. Slots1c известных rules: singleplayer101de3b0→100fc2d0, multiplayer101d608c→100c8920. Их полные bodies ещё требуют разбора, поэтому фактическая следующая selection/return policy здесь не заявлена доказанной. Сам wrapper делает два model reset ДО обращения к rules.
