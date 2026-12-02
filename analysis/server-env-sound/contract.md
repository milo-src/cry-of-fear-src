# CEnvSound: выбор звуковой зоны, trace/radius и roomtype

Статический разбор шести новых сохранённых C-файлов оригинального server hl.dll, SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. [evidence.json](evidence.json): 13 C/14 ASM, CEnvSound RTTI/vtable, два own save descriptors и четыре ENTVARS descriptors, литералы и engine slots. Numeric wrapper1016f5ec captured как 19-byte ASM-only support. [capture.py](capture.py) воспроизводит данные; [verify.py](verify.py) независимо проверяет PE mapping, byte rows и ABI anchors. Первичные C и native bodies прочитаны автором; отдельный аналитик и runtime эквивалентность не заявляются. Игра и DLL не исполнялись.

## Структура и связи

E=private CEnvSound, V=[E+4], P=private CBasePlayer, G=[10223188], S=[G+98h]. Адреса и смещения hex. RTTI CEnvSound → CPointEntity → CBaseEntity, mdisp=0; allocationE4h уже установлен в [environment exports](../server-environment-exports/contract.md). Vtable101de714 связывает Spawn100fe960, KeyValue100fd470, Save100fe710, Restore100fde30 и direct virtual Think100ff800(+e0). Spawn не устанавливает E+78 callback.

| Поле | Роль, подтверждённая native body |
|---|---|
| E+dc | m_flRadius: own native FIELD_FLOAT |
| E+e0 | m_flRoomtype: own native FIELD_FLOAT, даже при short сетевом формате |
| P+22b8 | edict ранее выбранного env_sound |
| P+22bc | копия float roomtype выбранного env_sound |
| P+22c0 | сохранённая float дистанция до выбранного env_sound |

Последние три названия описательные: own player serialization здесь не установлена. Эти поля не принадлежат entvars. Не подменять edict на EHANDLE или private object pointer без отдельного доказательства.

```text
Spawn → RandomFloat(0,.5) → schedule
Think → FindClientInPVS(source edict) → nonzero engine edict offset → player private
  selected source == this and valid offset:
    cached roomtype/range nonzero → range helper → update range OR clear cached floats
    never acquire again through candidate branch in this invocation
  other/no valid selected source:
    range helper → closer than cached range OR cached range==0 → select+send roomtype
```

Virtual+8=1000e1f0(delay) передаёт(delay,correctionMode0) virtual+4=10017110. Часы и parent-aware scheduling описаны в [scheduler](../server-queue-b/contract-parent.md), не сводятся всегда к globals.time. Factory helpers и serializer уже REVIEW, их support captures не увеличивают счётчик.

## 0x100fd470 — CEnvSound_KeyValue

Обрабатывает case-sensitive radius и roomtype через narrow numeric wrapper1016f5ec с FSTP32 в E+dc/E+e0. Thiscall(KeyValueData*), RET4; неизвестные ключи не передаёт base handler и не изменяет handled.

Radius: сравнение с literal101c19b0, вызов wrapper(value), FSTP DWORD E+dc, handled=1. После этого нет раннего return: заново берёт kv.key и делает второе сравнение с roomtype literal101de83c. Roomtype аналогично пишет float E+e0 и handled=1. Это два последовательных if, не else-if. Никакого integer atoi для roomtype здесь нет.

Wrapper1016f5ec имеет19 bytes, передаёт(value,NULL) в1016da44. Ghidra wchar_t* не доказывает wide-string ABI; полный CRT parser/locale/overflow остаётся отдельной границей. Нет local clamp radius>=0, допустимого набора roomtype, изменения timer, нового сообщения клиенту или нормализации NaN. Собственный handler не вызывает1000dba0 даже для неизвестного ключа; более ранний engine key dispatch не исследуется этим телом.

## 0x100fe960 — CEnvSound_Spawn

Запрашивает engine RandomFloat(0.0f,0.5f), округляет ST0 через FSTP32 и передаёт delay в virtual+8. Thiscall без stack arguments, RET; первого Think непосредственно не вызывает.

Native сохраняет vtable pointer до вызова RNG и использует сохранённый slot+8 после него. Нет base/CPointEntity Spawn, Precache, установки solid/effects/movetype, присвоения defaults radius/roomtype или назначения callbackE+78. Think100ff800 является virtual override+e0. Отсутствие собственной инициализации полей не доказывает значения allocator memory.

## 0x100fcb70 — CEnvSound_TestAudibleRange

Проверяет trace между source/view point и player/view point, затем радиус; возвращает integer0/1 и при успехе необязательно пишет float расстояние. Cdecl(sourcePev*,playerPev*,outRange*), RET; outputNULL допустим, input pointers не проверяются.

Сначала100fc770(sourcePev) разрешает private CEnvSound через factory. Existing private fast path не проверяет RTTI; отсутствие private может вызвать allocation. Caller не проверяет результат factory. Затем start.component=f32(source.view_ofs+source.origin), end.component=f32(player.view_ofs+player.origin). Native ENTVARS offsets origin8/view_ofs178; это не bbox center и не просто позиция entity.

TraceLine1011a800(start,end,1,source.containingedict,trace) передаёт ignore-monsters=true в engine slot10222fc4. Source edict исключён; player edict как skip не передаётся. Проверки TraceResult: если fInOpen(+8)!=0 И fInWater(+c)!=0, вернуть0; иначе fraction(+10) должен быть ordered==1.0f. Unordered fraction отклоняется. fAllSolid и fStartSolid отдельно не проверяются. Одно только inWater или inOpen не подавляет успех.

Distance считается от сохранённого start до trace.vecEndPos, не напрямую до исходного end buffer. dx/dy/dz и их квадраты вычисляются float32; sum=f32(f32(dy²+dx²)+dz²). Затем sum преобразуется в double, SQRTSD и CVTSD2SS в float32. Для ordered negative sum имеется call1016be90, precise-sqrt fallback; его полный CRT body здесь не объявляется разобранным. Не менять порядок суммирования или переносить всю длину в double при точной реконструкции.

Финальная проверка native COMISS(distance,E.radius), JA failure отклоняет только ordered(distance>radius). Equality и unordered проходят. Поэтому радиусNaN или NaN distance при продолжающемся исполнении masked FP exceptions могут дать success: Ghidra условие distance<=radius в этом месте неполно. Для обычных конечных значений граница включительна. Успех пишет *outRange=distance, если pointer ненулевой, и возвращает1; failure не записывает output. Radius перечитывается после trace/factory side effects. Нет отдельного контроля finite, нормализации radius или нижнего порога.

## 0x100ff800 — CEnvSound_Think

Выбирает одного игрока через engine FindClientInPVS(source edict), поддерживает или заменяет его выбранный env_sound и при замене отправляет SVC_ROOMTYPE37. Thiscall без stack arguments, RET; это не собственный цикл по всем игрокам.

FindClientInPVS slot10222f8c возвращает edict. NULL или нулевой EntOffsetOfPEntity(edict) через10223060 → только schedule0.75f. Этот второй callback переводит edict в offset, а не возвращает private pointer и не является проверкой IsPlayer. Далее100125e0(edict+80h) разрешает CBasePlayer private; собственного результатаNULL guard/IsAlive/IsPlayer здесь нет. Engine selection и memory validation не подменять предположениями этого caller.

Если P.selectedEdict22b8 ненулевой и EntOffsetOfPEntity(selectedEdict)!=0, сравнивает его с fresh source.containingedict. При равенстве выполняется только ветвь удержания текущей зоны. Если cached roomtype22bc И cached range22c0 оба не ordered-zero, вызывает range helper. Эти UCOMISS проверки принимают unordered NaN за nonzero. Helper success обновляет только cached range и ставит schedule0.25f; не обновляет cached roomtype и не отправляет сообщение.

Helper failure в текущей зоне очищает cached range и cached roomtype до+0.0f, но сохраняет selectedEdict. Затем schedule0.75f, без SVC_ROOMTYPE0. Если один из двух cached floats уже ordered-zero, helper вообще не вызывается, также schedule0.75. Следовательно, этот метод сам не приобретает ту же сохранённую зону заново после её такого обнуления; внешние writers или выбор другой зоны остаются отдельным вопросом. Roomtype0 и distance0 попадают в эту ветвь ожидания. Это не доказательство окончательного слышимого результата без engine/client consumer.

Если selectedEdict отсутствует, его offset0 либо он относится к другой зоне, идёт candidate branch. Range helper вызывается для текущего env_sound. При успехе выбирает его только при ordered(cachedRange>newRange) ИЛИ ordered(cachedRange==0). Равная ненулевая дистанция сохраняет предыдущего владельца. Unordered cachedRange не даёт победы; непригодный selectedEdict сам по себе не обнуляет прежнюю дистанцию и не обходит это сравнение.

При победе сначала пишет P.selectedEdict=fresh source.containingedict, P.cachedRoomtype=raw E.roomtype bits, P.cachedRange=newRange. Затем MessageBegin(MSG_ONE1,37,NULL,playerEdict), перечитывает E.roomtype, CVTTSS2SI, CWDE от low16 и WriteShort, MessageEnd. Получатель — выбранный игрок; это engine service message, не user-message registration. Серверный cachedRoomtype остаётся float, а wire argument signed16 после усечения float к integer. При masked invalid CVTTSS2SI даёт80000000 и low16 становится0. Значение перечитывается после MessageBegin, поэтому payload не гарантированно равен предшествующему cache snapshot при callback side effects.

Вся candidate branch заканчивается schedule0.25f, даже при helper failure или проигрыше сравнения. Ни такая неудача, ни отсутствие игрока не очищают его прежний cache. Нет packet при сохранении зоны, ForceClientUpdate, fire targets, удаления env_sound или прямого воспроизведения WAV. Изменение E.roomtype не отправляется повторно через ветвь удержания; собственных cooldown кроме описанного scheduler нет.

## 0x100fe710 — CEnvSound_Save

После успешного CBaseEntity_Save10018000(writer) пишет блок CEnvSound по двум FIELD_FLOAT descriptors102199d8. Thiscall(writer*), RET4; при base EAX0 немедленно возвращает0.

Own native names m_flRadius+dc и m_flRoomtype+e0, count1, flags0. После base success выбирает ownerLabel=S+fresh V.targetname1d0 при ненулевом string_t, иначе S+classname0. Вызывает1011adc0 на ECX=writer с пятью stack args(ownerLabel,"CEnvSound",E,table,2). Owner label не является именем блока. EAX helper проходит к return без принудительной1; rollback не доказан.

Player selectedEdict/cachedRoomtype/cachedRange находятся в другом private object и не включены в эти own descriptors. Времена и inherited поля относятся к base/ENTVARS. Сериализатор и caller описаны в [serializer](../server-serializer/contract.md) и [save dispatch](../server-save-dispatch/contract.md), повторно не засчитываются.

## 0x100fde30 — CEnvSound_Restore

После успешного CBaseEntity_Restore10017f30(reader) читает блок CEnvSound с той же таблицей двух float fields. Thiscall(reader*), RET4; base failure0 проходит наружу, иначе возвращается EAX reader helper10117010.

Native read call имеет ECX=reader и четыре stack args("CEnvSound",E,102199d8,2). Нет собственного Spawn/Think, пересчёта radii, clamp roomtype, сообщения игроку или очистки player selection. Base Restore имеет свои ENTVARS/model side effects; полный restore dispatcher и восстановление чужих player caches этим wrapper не установлены.

## Следующая очередь и ограничения

Шесть primary bodies закрыты статическим разбором; семь support C и CRT wrapper не дают новых REVIEW. Client/DSP применение SVC_ROOMTYPE, другие writers player caches, жизненный цикл PVS iterator и floating-point exception modes не проверялись исполнением. Сохранённые C не дают полноты всех callers или writers при поиске только текстовых смещений.

Следующий блок: ambient_generic export101004a0 → private factory/vtable, CAmbientGeneric RampThink100fd870, StartPlayFrom100fed00, ToggleUse100ff9b0. Затем speaker export101004d0 и SpeakerThink100feb00/ToggleUse100ffea0, trigger_sound export101004e0. Эти перечисленные адреса pending при сверке Pass70. Radio_sentence export101004c0 и CSoundEnt pool101004f0..10100a60 уже REVIEW: не засчитывать повторно. Перед каждым новым credit сверять актуальный каталог.
