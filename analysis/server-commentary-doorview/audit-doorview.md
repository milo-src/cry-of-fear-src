# PASS275 — CDoorPropView: четыре оставшихся метода

Исходная hl.dll, SHA256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Полностью прочитаны четыре saved C и native тела: **219 байт / 61 инструкция**. Независимый PE mapping сверяет байты objdump; `audit-doorview.json` хранит полные ASM/raw, хеши C, literals и exact_instruction. Три уже REVIEW helper перечитаны как support (241 байт / 85 инструкций), без нового зачёта. Нативный код не запускался.

M — объект, V=[M+4]. Identity-часть PASS275 подтверждает CDoorPropView : CBaseMonster, размер368, vptr101ad4ac, 145 slots с концом101ad6f0. Изменены относительно CBaseMonster только Spawn+2c, Precache+30 и Classify+50. CameraUse устанавливается в callback-поле +80, отдельного own Use override в vtable нет. Собственные Save/Restore отсутствуют; наследуются100c1ec0/100c19a0. Parent Classify100132a0 уже REVIEW и читает M350; рассматриваемый override этого поля не читает.

## 0x1002f080 — CDoorPropView::CameraUse

При активации подходящим игроком запрашивает сообщение «Raging nerd.»; само это тело не переключает камеру и не изменяет управление игроком.

Диапазон [1002f080,1002f0b0), thiscall с четырьмя DWORD аргументами Use, RET16. Входной ECX объекта вообще не разыменовывается и не используется. Activator из [EBP+8] сохраняется в ESI. NULL сразу завершает метод. Иначе вызывает activator.virtual+d0 (IsPlayer); проверяет **весь EAX** на ненулевое значение, не только AL. Нулевой результат завершает метод.

При ненулевом результате cdecl10119810 получает (сохранённый activator, literal101ad6f0 `Raging nerd.`, style2, broadcast0), затем caller очищает16 байт. Если predicate изменил исходный аргумент activator в стеке, всё равно передаётся сохранённый ESI. caller/useType/value не читаются. Нет SetView, SetOrigin, EnableControl, scheduler, target dispatch или записи состояния двери в этом теле. EAX после helper является побочным результатом void-метода, не статусом включённой камеры. Ненулевой activator и положительный predicate не доказывают lifetime объекта после callback.

10119810 — существующий UTIL_ProFontMessage, не TextMsg: broadcast0 дополнительно требует recipient !=NULL и recipient.virtual+d4 !=0; только затем MessageBegin(MSG_ONE_UNRELIABLE=8, messageID10226568,NULL, fresh recipient.edict), WriteByte(style), WriteString(text), tail JMP MessageEnd. Поэтому успешный IsPlayer в CameraUse ещё не гарантирует доставленное или показанное сообщение. UI/rendering и транспорт остаются существующими контрактами `server-client-effects`/`client-profont`.

## 0x1002f0b0 — CDoorPropView::ClassifyNone

Всегда возвращает полное целое 0 как классификацию, независимо от унаследованного поля класса.

Диапазон [1002f0b0,1002f0b3): XOR EAX,EAX; RET. Привязан к vtable+50. Не читает ECX, M350, память или аргументы и не делает callbacks. Константа соответствует CLASS_NONE; отличие от CBaseMonster parent100132a0 — постоянный ноль вместо live DWORD M350. Это не ObjectCaps и не predicate камеры.

## 0x1002f0c0 — CDoorPropView::PrecacheNullModel

Запрашивает предварительную загрузку единственного ресурса models/null.mdl через общий helper проверки существования файла.

Диапазон [1002f0c0,1002f0cc), без аргументов, plain RET. PUSH literal101a9af4, CALL10116990, POP ECX, RET. ECX после POP содержит значение со stack slot, EAX helper сохраняется; method не записывает индекс модели и не реализует fallback или реакцию на ошибку. Входной объект не читается. Имя ресурса не взято из V.model.

Helper10116990 уже REVIEW: для этого непустого имени, не начинающегося на `*`, делает LoadFileForMe(path,NULL); NULL даёт0, иначе FreeFile(buffer), затем engine PrecacheModel(path). Общие NULL/empty/brush ветви helper не достигаются с этим неизменённым литералом. Caller Spawn не проверяет возвращённое значение и продолжает SetModel даже при неудаче precache. Ресурс не изменялся, его содержимое и визуальная невидимость не выводятся из названия файла.

## 0x1002f0d0 — CDoorPropView::Spawn

Назначает null-модель, фиксированные границы, отсутствие solid-столкновений и movetype8, затем записывает начальное состояние CBaseMonster и callback CameraUse. Полноценная инициализация AI или камеры здесь не выполняется.

Диапазон [1002f0d0,1002f16c), thiscall(M), plain RET. Сохраняет M в ESI и вызывает текущий M.virtual+30 (Precache), до прочих записей. После callback перечитывает V и вызывает engine SetModel через10222f50 с ([V+20c], literal models/null.mdl). Нет проверки результата/существования модели после helper.

После SetModel формирует на стеке float32 min=(-16,-16,-36), max=(16,16,36). Перечитывает [M+4] и вызывает cdecl1011a030(V,min*,max*). Два аргумента предыдущего SetModel пока остаются ниже трёх новых; единый ADD ESP,14h после bounds очищает все пять DWORD. Это не пятиаргументный SetBounds. 1011a030 — уже REVIEW SetEntityBounds_EngineAdapter: вызывает engine SetSize через10222f5c с ([V+20c],min,max). Внешние правила relink/collision не заменяются предположением о простом копировании вектора.

После bounds снова загружает V и пишет [V+10c]=0 (SOLID_NOT). Затем ещё раз загружает V и пишет [V+108]=8 (MOVETYPE_NOCLIP). Между этими двумя stores нет callback. По сохранённому M пишет [M+31c]=FFFFFFFF (bloodColor=-1), [M+224]=0 (monster state), и **последним** [M+80]=1002f080. Callback-изменения этих трёх полей в precache/model/bounds будут перезаписаны поздними stores. Свежие чтения V после каждого внешнего этапа сохраняют перенаправление pev callback; M всё время сохранён в ESI.

Нет base Spawn/MonsterInit, записи health, сброса Think/таймера, установки frame/sequence, отдельной обработки spawnflags или начала анимации. Константы SOLID_NOT/MOVETYPE_NOCLIP подтверждаются native полями и SDK const.h; это не runtime-доказательство движения или полной невидимости. Наследуемые поля и методы CBaseMonster остаются за пределами этих четырёх тел.
