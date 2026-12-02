# CBoat: lifecycle, persistence, animation sound — pass204

Статический разбор шести полных C/native bodies исходного server hl.dll SHA256 751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Восемь вспомогательных тел сверены целиком. REA/Ghidra C — средство навигации; ABI, ветви, параметры и таблицы подтверждены сохранёнными ASM и исходными байтами. Ничего не запускалось и не переносилось в игру. Имена методов ниже восстановленные, кроме имён RTTI, строк и полей, непосредственно присутствующих в бинарнике. Это анализ, не готовые оригинальные исходники и не runtime parity.

Обозначения: B — private CBoat; V=*(B+4), G=*(10223188). Все offsets hex. V.edict находится +20c. RTTI .?AVCBoat@@: vptr101a7eb8, COL101f90ac, type1021ca38. Native slots +2c Spawn100231b0,+30 Precache10022ff0,+38 Save10023070,+3c Restore10023030,+11c event10022c30; +8 schedule1000e1f0. Предварительные обозначения Save/Restore в очереди pass201 уже исправлены pass202; исторические пакеты не переписываются.

## 0x10022c30 — CBoat_HandleAnimEvent_RowSound

Событие анимации с первым DWORD равным3 вызывает RandomLong(0,2) и один из boat/row_boat1.wav, row_boat2.wav, row_boat3.wav; прочие события игнорируются. Это thiscall B,event* с RET4, без проверки event на NULL.

Точный путь: cmp[event],3 в22c39; RandomLong slot102230b0 в22c42. Результат0→literal101aa654,1→101aa668,2→101aa67c. Иное значение молча выходит; выбор не clamp/modulo. После SUB цепочки вариант2 имеет EAX=0, используемый для flags и attenuation. Общий call100fc9f0 в22cb5 получает текущий V.edict,channel2(CHAN_VOICE),sample,volume1.0f,attenuation0.0f(ATTN_NONE),flags0,pitch100. Параметр options события не читается. Нет локального таймера, запрета повтора предыдущего sample, проверки воды или пассажира. DispatchAnimEvents из BoatThink — ранее разобранный caller, а не отдельный новый REVIEW.

Звук проходит общий wrapper100fc9f0: при byte10226489!=0 и sample pointer!=101a8e8c громкость преобразуется float→double, умножается на double0.25(101a1e18), сужается в float. Для всех трёх литералов исключение morphine pointer не действует, поэтому engine EmitSound10222fbc получает1.0 или0.25. Это pointer comparison, не сравнение текста. Эти sample не начинаются с !, поэтому sentence lookup/HudText ветка не вызывается. Смысл глобального переключателя и акустика движка здесь не восстанавливались.

## 0x10022ff0 — CBoat_Precache

В порядке вызовов подготавливает models/boat.mdl, затем row_boat1.wav, row_boat2.wav, row_boat3.wav и boat_idle.wav. Тело не читает ECX и заканчивается RET; вызывается через CBoat vtable+30.

Model literal101aa6c0 передаётся в10116990, четыре sound literal101aa654/668/67c/6d0 — в10116a30. Индексы и ошибки не проверяются; единая очистка stack14 после пяти cdecl calls. Нельзя заменить всю цепочку утверждением «всегда успешно загрузил пять ресурсов».

Model helper10116990: NULL/empty→AlertMessage(1,"Warning: modelname not specified\n") и0; префикс '*'→0; иначе LoadFileForMe102230c4(path,NULL), при NULL→0, при успехе FreeFile102230c8(buffer), затем engine PrecacheModel10222f48(path) и возврат индекса. После неудачного model helper лодка всё равно делает четыре sound calls. Sound helper10116a30 — короткий tail JMP engine PrecacheSound10222f4c, не потерянный switch/jumptable, как предупреждает декомпилятор.

## 0x10023030 — CBoat_Restore

Восстанавливает CBaseAnimating, затем блок CBoat из четырёх FIELD_TIME. thiscall B,reader*, RET4; нулевой EAX базового restore возвращается сразу, иначе возвращается полный EAX ReadFields10117010. Декомпилятор ошибочно вывел void.

1000ea60 сначала вызывает CBaseDelay Restore10102850; лишь при ненулевом результате читает CBaseAnimating(table10211178,count5). Затем CBoat wrapper передаёт reader в ECX и stack args "CBoat",B,table10211fc0,4. Четыре descriptor16: boattime1 B100, boattime2 B104, boattime3 B108, boattime4 B10c; каждый type15,count1,flags0. Native type15 reader добавляет savedata.time+550 к сохранённому float, а не сохраняет абсолютный deadline между сессиями; подробности decoder в server-serializer.

При block-token mismatch ReadFields откатывает cursor на4 и возвращает0. При совпадении сначала очищает допустимые destination fields, затем разбирает записи; неизвестное поле и void low-level read failure сами по себе не дают0. Нет локального rollback уже восстановленного базового состояния, проверки полноты архива, повторного Precache, ResetSequenceInfo, SetSize или переустановки Think. Возврат1 нельзя приравнивать к доказательству корректности всего save.

## 0x10023070 — CBoat_Save

Сначала сохраняет CBaseAnimating, затем WriteFields1011adc0 для четырёх таймеров CBoat. thiscall B,writer*, RET4; возвращает0 базового save либо полный EAX writer без boolean-normalization. Предположение void из C не соответствует ASM.

Base helper1000eaa0 делегирует CBaseDelay Save10102ac0, затем пишет CBaseAnimating count5: m_flFrameRate Bec/type0,m_flGroundSpeed Bf0/type0,m_flLastEventCheck Bf4/type15,m_fSequenceFinished Bf8/type12,m_fSequenceLoops Bfc/type12, каждый count1/flags0. Native child table10211fc0 — только boattime1..4 offsets100/104/108/10c; обе таблицы сохранены в evidence.

После успешного base: ownerLabel=G.stringBase98+V.targetname1d0 при targetname!=0, иначе G.stringBase98+V.classname0. ECX=writer, args ownerLabel,"CBoat",B,table,4. Это diagnostic owner label, не пятое сохраняемое поле. FIELD_TIME writer вычитает savedata.time550 из float; исходно пустые поля пропускаются согласно общему writer. Обычный возврат WriteFields устанавливает EAX=1 даже после некоторых warning/overflow, поэтому wrapper не удостоверяет успех записи на диск.

В собственных четырёх descriptors нет B110 selected exit, B114 last hint exit или B118 passenger. Это ограниченное утверждение о child block: базовые классы, entvars, player handle и последующая обработка save — отдельные уровни. Нельзя писать «лодка сохраняет всего четыре поля» или автоматически исправлять оригинал, добавляя указатели в архив. Связи таймеров: B100 гребные ripple, B104 damping,B108 idle deadline,B10c wake ripple — native consumers разобраны в server-boat-motion.

## 0x100230d0 — CBoat_SetSizeFromCurrentSequence_Candidate

Берёт bbox текущей studio sequence и передаёт его в engine SetSize. При GetModelPtr10223070(V.edict)==NULL выводит AlertMessage(1,"Unable to fetch model pointer!\n") и возвращается без локального SetSize. Полное тело разобрано, но достижимость этого helper из лодочного lifecycle пока не доказана.

При модели M!=NULL заново читает V; descOffset=low32(V.sequence12c*0xb0)+M.seqindexa8. Передаёт1011a030(V,M+descOffset+60,M+descOffset+6c). Native IMUL и pointers подтверждают структуру mstudioseqdesc_t, corroboration studio.h. Это текущая sequence, не union всех animations; нет поворота по yaw, масштабирования, проверки sequence index/count или валидности model header.

1011a030 — cdecl(entvars*,min*,max*), вызывает SetSize10222f5c(V.edict,min,max), а не просто пишет V.mins/maxs. Правила engine clipping/relink отдельно. В сохранённых первых0x128 байтах CBoat vtable entry100230d0 не найден; это не доказывает отсутствие callers вообще. Spawn100231b0 сам задаёт фиксированный bbox и этот helper не вызывает. Имя CBoat у helper — контекстный кандидат, не отдельное RTTI/export доказательство владельца.

## 0x100231b0 — CBoat_Spawn

Создаёт лодку models/boat.mdl с фиксированными bounds(-25,-25,-8)..(25,25,56), movetype5(MOVETYPE_FLY),solid3(SOLID_SLIDEBOX),friction1.5f,gravity0.8f,body1. Затем выбирает idle и устанавливает BoatUse/BoatThink с планированием delay0.

Порядок native: vcall+30 Precache; engine SetModel10222f50(current V.edict,model); helper10119fe0(B,&fresh V.origin8). Последний вызов потерял аргументы в C, но PUSH в231d8/231d9 их подтверждают. Helper проверяет vcall+d0 и при nonzero копирует origin в object+618/620, после чего всегда engine SetOrigin10222fb8. На этом основании нельзя заменять его простым memcpy или объявлять player-only ветку выполненной для лодки.

Далее stack-local max/min constants, запись movetype5,solid3,helper1011a030(V,min,max). После этого отдельные fresh V loads для friction bits3fc00000,gravity bits3f4ccccd,body1; 0.8 — именно float approximation. Выбор "idle" через10023130(B,101aa610), затем B80=10022690 BoatUse,B78=10021c40 BoatThink,virtual+8(0.0f). Это установка callback и schedule, не синхронное исполнение BoatThink. Установленная gravity не доказывает действие gravity в MOVETYPE_FLY: engine movement отдельно.

Named sequence helper из pass201: signed lookup>=0, reset frame при изменении sequence либо loops==0, всегда ResetSequenceInfo; failure warning с оригинальным %f/pointer mismatch и sequence0 без reset. Spawn не проверяет результат Precache/SetModel/sequence lookup, не вызывает hull helper100230d0 и не содержит прямой очистки B100..118, occupant, exit, iuser fields или health/takedamage. Инициализацию allocator/base/map нельзя вывести из отсутствия таких stores в этом теле.

# Проверка и границы

capture.py повторно извлекает те же14 full ASM из исходного DLL, проверяет каждый байт и фиксирует hash C/native/support. verify.py независимо сопоставляет PE sections, проверяет ABI/calls/ветвления, resource strings, RTTI slots,18 native field descriptors и constants. Это контроль зафиксированных выводов и воспроизводимости, не автоматическое доказательство полноты игры и не peer-review другого аналитика.

Следующие связи: marker factories/Spawn boat_exit и boat_hide_spot; client Boat/Ripple handlers и производители boat commands; входящие ссылки100230d0; модельные event records/cadence и фактическое поведение save/load на лодке. Ни один из этих пунктов этим пакетом не объявляется закрытым. Старые REVIEW не заменяются; шесть новых адресов считаются один раз.
