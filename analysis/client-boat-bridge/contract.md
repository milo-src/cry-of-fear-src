# Client Boat/Ripple bridge — pass206

Пять ранее отсутствовавших в корпусе C-тел извлечены REA/Ghidra12.1.4 из оригинального client.dll SHA256 e0d0ef0eac981bda321c834e7d73ad7a905cc66bcbed13706bc8e24eac284360. Сохранены portable Evidence, запросы, успешное закрытие и подтверждение неизменности DLL. Подключённому REA не хватало GHIDRA_INSTALL_DIR; использован существующий tools/rea_ghidra.py с установленным Ghidra без изменения настройки приложения. DLL не запускалась как target; игра, ресурсы и исходники реализации не изменялись.

Прочитаны все5 primary C/native,4 full support C/native (reader init,coord,short,Initialize),3 bounded support (hook,boat commands,cvar registration). Всего12 C/12 ASM. Бounded участки не закрывают целиком CHud::Think10073610,HUD init1006cf00 или input init10079a60; их прежние REVIEW не пересчитываются и не заменяются. Имена новых функций восстановленные; поля runtime globals обозначены адресами, не выдуманными оригинальными C++ names.

## 0x1006e530 — MsgFunc_Boat_Forward

cdecl(name,size,buffer) добавляет fixed context1018a0c0 первым stack argument и вызывает cdecl1006fa50(context,name,size,buffer). Возвращает полный EAX helper, обычный RET. Ghidra void не отражает сохранённый результат1.

PUSH buffer,size,name,context в6e533..6e53c,CALL6fa50 в6e541,caller cleanup10h. Нет проверки payload/length, локального parser или ECX-thiscall. Hook1006d289..6d299 привязывает callback1006e530 к literal1014e9d8="Boat" через engine[101b2650]=pfnHookUserMsg. Связь API table101b2608 с engine аргументом Initialize1001d5a0 подтверждена native101 DWORD copy и SDK slot18. Wrapper не создаёт entity и не получает её по classname.

## 0x1006fa50 — Client_Boat_DecodeBorrowedEntity

Читает один signed SHORT и устанавливает глобальный borrowed entity pointer10542bbc: index>0→GetEntityByIndex(index),иначе0. Cdecl(context,name,size,buffer),первые context/name не читаются; EAX1 при любом обычном завершении.

Вызовы10080850(buffer,size),10080a10(),signed JG в6fa68. При положительном значении engine GetEntityByIndex101b26dc вызывается без дополнительных index/classname/owner проверок; EAX сохраняется в10542bbc даже если NULL. При index<=0 записывает0, не освобождает entity. Сетевой FFFF декодируется−1 и снимает привязку; 8000..FFFF также неположительные. Серверный Embark посылает SHORT edict index,Disembark SHORT−1 (server-boat-boarding). Регистрация Boat variable-size не меняет фактический2-byte payload этих senders.

Reader init сбрасывает cursor105440bc и bad105440c0,ставит buffer105440b4,size105440b8. Short reader проверяет signed(cursor+2)<=size; при недостатке bad=1,result−1,cursor без движения. Поэтому обычное сообщение длины0/1 приводит к detach10542bbc=0,а handler всё равно возвращает1; отдельного bad-read gate нет. При size>=2 потребляет только2 bytes,остаток здесь игнорируется. NULL buffer/аномальные sizes дополнительно не валидируются: описывается native условие,не безопасность parser. Жизненный цикл borrowed pointer,смена карты и прочие writers остаются отдельными задачами.

## 0x1006e9c0 — MsgFunc_Ripple_Forward

cdecl(name,size,buffer)→cdecl100716f0(1018a0c0,name,size,buffer); возвращает EAX helper без преобразования,RET. Native wrapper аналогичен Boat,но callee другой; самостоятельной логики рисования в нём нет.

Hook1006d29c..6d2ac:callback1006e9c0,literal1014e9e0="Ripple",pfnHookUserMsg101b2650. Stack argument forwarding подтверждён PUSH в6e9c3/c6/c9/cc и caller cleanup10h. Сервер регистрирует Ripple variable-size; три COORD и один SHORT дают8 bytes для разобранных boat senders,а не четыре float32. Не смешивать cdecl fixed HUD pointer с ECX receiver.

## 0x100716f0 — Client_Ripple_DecodeAndCreateFx

Сбрасывает shared message reader,читает x,y,z через ReadCoord10080910 и signed SHORT параметра,затем передаёт четыре float по значению в10086190. Всегда возвращает1 при обычном завершении,независимо от успешного выделения эффекта.

Порядок: init(buffer,size),три ReadCoord,каждый ST0 сохраняется в float32 local;ReadSignedShort;CVTDQ2PS signed int→float32;stack[x,y,z,parameter]→call10086190. Ghidra ошибочно добавил param_4,param_3,fVar5 к ReadShort: native этот call не PUSH-ит arguments,это старые значения стека,а reader использует globals. Временная переиспользованная stack area после init не меняет четырёх аргументов FX constructor.

ReadCoord делает signed int32→double,умножает double0.125(1013ee58),сужает в float32 и возвращает через x87 ST0. Для valid signed16 диапазон−4096..4095.875,шаг0.125. Error−1 становится−0.125; отдельного bad-read gate нет. Short size parameter сначала становится float,затем creator использует CVTTSS2SI; для корректного signed16 преобразование точное,включая−1. Нельзя трактовать это как беззнаковый радиус или float-wire.

При обычной короткой payload длины0..7 последовательные попытки чтения продолжаются: успешные SHORT двигают cursor на2,ошибочные возвращают−1 без движения. Недостающие coordinates становятся−0.125,недостающий final parameter−1; creator всё равно вызывается. Handler не проверяет наличие лодки,water contents,положительность размера или relation sender/player. Сервер BoatThink передаёт10 для гребных кругов и60 для следа; binding к native creator подтверждает потребление значений,но форма/скорость renderer здесь отдельно не доказаны.

## 0x10086190 — Client_Ripple_CreateWeatherFxType2

Создаёт FX запись type2 в общем indexed pool с stride0x34,если cl_ripples.value не равен0 и signed global count1054504c<4000. Cdecl(x,y,z,float_parameter); возвращаемое EAX не является определённым success boolean. При лимите или нехватке элемента выводит diagnostic через Con_Printf.

Global10543398 — cvar pointer: bounded registration10079f95..79fbd передаёт pfnRegisterVariable101b2640("cl_ripples",literal"1",flags1),затем сохраняет возвращённый EAX в10543398. Следующие PUSH между call79fa6 и store79fb8 готовят другой cvar и не меняют EAX; их нельзя ошибочно принять за cl_ripples arguments. Это новая native привязка,уточняющая прежнюю оговорку analysis/graphics/weather.md; старый файл не переписывается.

Creator сразу dereference[10543398]+c без NULL guard. UCOMISS cvar.value с0.0,LAHF,TEST AH44,JNP: именно равенство ±0 отключает; отрицательное ненулевое значение и unordered NaN идут дальше. После этого signed CMP count,4000/JL. При >=4000 печатает "Rain error: FX limit overflow!\n" и выходит без list mutation,RNG или увеличения count. Вызов от server Ripple использует тот же погодный FX pool; имя diagnostic не означает,что это только атмосферный дождь.

Pool step native: H=DWORD10190248,F=DWORD10190240,P=DWORD1019023c. При H==F→"Rain error: failed to allocate FX object!\n" без изменения list. Иначе next=*(P+H*34),*(P+H*34)=*P,*P=H,Hglobal=next; после повторных loads payload=P+(*P)*34+4. Ненулевой payload проверяется лишь после перестановки link-ов. Нет предварительной валидации P/index или rollback list mutation,если вычисленный payload==0. Это observed indexed-list операции,не доказательство полного allocator lifecycle/инициализации/освобождения.

Записи payload-relative: +14 float1.0; +8=x,+c=y,+10=z,затем +10 перезаписывается float32(double(z)+0.5). Далее GetClientTime101b26e0 ST0→float32 +0;RandomFloat101b2714(0.7f,1.0f) ST0→float32 +4; +18 DWORD2,+1c DWORD0,+20 int32(CVTTSS2SI parameter);в конце INC global count. Все32-bit integer поля подтверждены MOV: Ghidra float* выводит type2 как2.8026e−45 и ошибочно придаёт полю+20 float-смысл. Не копировать эти типы как исходную структуру.

RNG и время запрашиваются после успешной перестановки pool и записи позиции. +20 для server values10/60 хранит целое10/60,не float bits41200000/42700000. Для произвольного NaN/вне int32 float аппаратная CVTTSS2SI имеет особые результаты; входной протокол здесь signed16 и не создаёт таких значений. Payload+24..2f эта функция не инициализирует. Точные значения alpha/lifetime/radius semantics,draw,expiry/recycle и влияние других writers требуют consumers; имена полей кроме наблюдаемого type/position/time остаются описательными.

# Bounded boat input bridge

CHud Think10073610 диапазон10073700..10073765 проверяет pointer10542bbc!=0 один раз на входе. Затем четыре независимых test BYTE[state]&1:10543428→boatup(1014f060),10543434→boatdown(1014f068),10543458→boatleft(1014f074),10543464→boatright(1014f080);каждый вызывает pfnServerCmd101b2654(string). API slot19 подтверждён table/SDK. Нет локального debounce,cooldown,else-if или повторного pointer gate между четырьмя calls. Все активные направления отправляются в этом порядке при каждом проходе блока,даже противоположные; это не однократное событие нажатия. Физические клавиши и частота вызовов Think зависят от отдельного input/frame path.

Server counterpart в server-boat-steering проверяет player m_pBoat serial handle/private и вызывает нужный метод; rowing forward/back gates там различаются,steering всегда изменяет angular velocity. Клиентский pointer gate сам по себе не доказывает авторизацию server command. По завершении блока исполнение продолжается с wheelchair pointer10542bb8; здесь не закрывается весь HUD Think и его FOV ветка. Выход boatdisembark и прочие consumers указателя10542bbc ещё не разобраны этим пакетом.

# Проверка и учёт

Пять новых C-файлов добавлены в корпус: общий размер растёт8772→8777;новые REVIEW3528→3533,файлы с REVIEW3640→3645. Старых pending этим добавлением не закрывается,их остаётся5132. Это расширение покрытия за пределы ранее сохранённой выборки,не регресс и не готовые оригинальные source files.

capture.py воспроизводит native ranges,проверяет все ASM bytes и сохраняет hash исходных C/support. verify.py независимо сопоставляет PE sections и REA records с normalized C,проверяет complete provider ranges,ABI/branches/calls,hook/cvar/API bindings и boundary cases reader. Никакой runtime graphics/gameplay parity,second analyst peer или полной реализации погодного renderer не заявлено. Дальше: boatdisembark input,borrowed-pointer lifetime/view consumers,type2 FX renderer/expiry,pool lifecycle,100230d0 incoming references и остальные очереди справочника.
