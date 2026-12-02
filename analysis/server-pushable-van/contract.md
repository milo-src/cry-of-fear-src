# CPushableVan — lifecycle and cooperative pushing, pass93

Original server hl.dll SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Static REA/Ghidra C + complete native ranges + RTTI + PE exports + native save descriptors. No target execution, game/source/resource modification or runtime-equivalence claim. Capture/verification scripts replay evidence against that binary; independent PE mapping is not a second analyst. Seven primary files, seventeen support C. Dependencies do not inflate primary coverage.

Обозначения: B — CPushableVan, P — private object игрока, V=[object+4], G=*[10223188]. Смещения hex. Подтверждённые поля V: origin8, velocity20, angles50, fixanglea0, modelb8, minsdc, maxse8, nextthink104, movetype108, solid10c, sequence12c, frame134, button184, flags1a8, netname1d4, fuser3=260, fuser4=264. PLAYER: m_afButtonPressed22b0, m_afButtonReleased22b4, m_afPhysicsFlags22e4. BASE: m_pMoveWith14, m_pfnThink78, m_pfnUse80. Не выдавать fuser3/4 за fuser1/2. Дескриптор для player+4f4 или V+130 в выбранных таблицах не найден, имя остаётся рабочим по поведению. Native тип некоторых полей (flags/fixangle как FLOAT) не переопределять по SDK-ожиданию.

Собственные B+100/+101 — два byte-переключателя осей; +104 и +108 — вычисленные signed integer размеры; +114/+118 — два сырых player pointers, не EHANDLE. Имена этих полей описательные, отдельные save descriptors для них здесь не установлены. Vtable101b5ffc: Spawn2c=100612e0, Precache30=100612b0, caps40=10061290, scheduler8=1000e1f0→virtual4=10017110, Thinke0=1000e2a0, Usee8=1000e2e0. Последние вызывают member callbacks; сами VanThink/VanUse не перепутаны с этими virtual slots.

## 0x10061230 — CPushableVan_GetClassPtr_factory

Factory принимает entvars* либо NULL, возвращает private pointer в EAX. Если private отсутствует, выделяет0x11c байт через engine PvAllocEntPrivateData и ставит vptr101b5ffc/entvars+4. Владение CPushableVan подтверждено RTTI, не одним соседним именем.

При NULL argument CreateEntity21 возвращает edict, успешный edict преобразуется в entvars по+80; далее entvars.edict20c/private7c. Ненулевой готовый private возвращается без проверки класса. При CreateEntity==NULL идёт чтение NULL+20c; при allocator==NULL ветка пишет [0+4]=entvars. Не придумывать graceful failure. Локально не очищаются slots114/118 и axis fields, не вызывается Spawn, Precache или scheduler; начальное содержимое зависит от allocator/loader. Ghidra void и iRam00000004 — артефакты прототипа/ветвления. Полное native тело92 байта.

## 0x10061290 — CPushableVan_ObjectCaps_parent_mask_continuous_use

ObjectCaps возвращает full EAX0x12 без move-with parent либо (parent.virtual40() & 2) | 0x10 с родителем. Это не передача всех capabilities родителя.

Parent+14 подтверждён BASE metadata; callback вызывается до AND2/OR10 и его побочные эффекты сохраняются. Bit10 соответствует FCAP_CONTINUOUS_USE в закреплённом cbase.h; точная маска доказана независимо от имени. Нет bit4 MUST_SPAWN и bit80 FORCE_TRANSITION. Сам этот callback не проверяет число толкающих игроков или кнопку; фактический VanUse имеет отдельные условия. Тело28 байт, plain RET.

## 0x100612b0 — CPushableVan_Precache_optional_model

Precache читает V.model+b8; только ненулевой string ID вызывает10116990(G.pStringBase+model). Нулевой ID сразу заканчивает тело без выбора default model.

Caller не проверяет результат helper и не пишет model обратно. Support10116990 предупреждает о NULL/пустом имени, для не-brush имени проверяет файл через engine LoadFileForMe/FreeFile, затем вызывает PrecacheModel; имя с первым '*' пропускается. Поэтому наличие вызова этого wrapper не доказывает успешную загрузку ресурса. Native тело34 байта; ни sounds, ни push animation names здесь не precache-ятся явно.

## 0x100612e0 — CPushableVan_Spawn_model_bounds_axis_slots

Spawn последовательно вызывает virtual Precache, при model ID!=0 engine SetModel, helper SetOrigin(B,&B.V.origin), устанавливает SOLID_BBOX2 и задаёт bbox по текущей studio sequence через100180e0. Затем назначает VanUse, relative nextthink1.0, VanThink и вычисляет параметры оси из mins/maxs.

Порядок native: virtual30 на100612e7; SetModel2 на1006130b; cdecl10119fe0 получает ДВА аргумента, хотя сохранённый C потерял их; solid2 на10061329; bounds helper100180e0 на10061333. Последний уже разобран в server-entity-use-bounds: GetModelPtr и sequence bounds, с предупреждением при отсутствии modelptr, без проверки sequence index. Spawn продолжает и после такого возврата. SetOrigin helper выполняет engine spatial update; нельзя заменять его присваиванием origin. Отсутствующий model не останавливает последующие bounds/назначения.

На1006133d B.memberUse80=10061860; затем virtual8 получает float1.0; только ПОСЛЕ scheduler B.memberThink78=100613f0. Concrete scheduler обычный1000e1f0/10017110 с parent-timebase условиями, не постоянное присваивание G.time+1 для всех объектов. Нет локального назначения movetype, очистки slots114/118 или Touch. Сохранить порядок callback-visible stores.

COMISS mins.x(V+dc) против mins.y(V+e0), JBE: только ordered x>y выбирает X-ветку; equality, x<y и unordered (если FP продолжился) идут Y. X: WORD[B+100]=0001, то есть byte100=1,101=0; B+104=abs32(trunc32(mins.x))+abs32(trunc32(maxs.x)); B+108=trunc32(maxs.y). Y: WORD[B+100]=0100; B+104=abs32(trunc32(mins.y))+abs32(trunc32(maxs.y)); B+108=trunc32(maxs.x). CVTTSS2SI truncates toward zero; NaN/out-of-range возвращают integer-indefinite80000000 при замаскированном invalid. Abs реализован xor/sub, INT_MIN остаётся80000000; сумма wrap32, нет clamp. Это сравнение самих mins.x/y, не сравнение ширины/длины bbox. B+108 в исследованных VanUse/Think не читается.

## 0x100613f0 — CPushableVan_VanThink_two_player_ordered_push

Экспорт ordinal357 VanThink, thiscall без stack arguments. Обходит ровно два raw slots B+114 иB+118 по порядку, поддерживает локальные число удерживающих игроков и баланс команд движения, затем назначает следующий relative Think через virtual8(0.05f). Баланс обнуляется при каждом вызове, не хранится между кадрами.

Для ненулевого slot сначала увеличивается кандидат-счётчик, вызывается P.virtualbc. Если результат0, fuser4(V+264) не ordered zero, edict.free DWORD[edict]!=0 или (button | m_afButtonPressed | m_afButtonReleased)&20==0, выполняется release. Все три набора кнопок участвуют: не заменять union только текущим button. NaN fuser4 идёт release. Сам P — сырой pointer без serial validation; edict/private lifetime не гарантирован. Valid slot получает angles.pitch=0, angles.yaw=B.yaw+180, fixangle DWORD1; roll и v_angle здесь не меняются.

Далее свежий union кнопок проверяется маской2000. При set баланс=MIN(balance+1,2), при clear balance=MAX(balance-1,0). Это integer balance, не число всех игроков с выставленным битом. Каждый valid slot немедленно выполняет ветку текущего баланса: balance>0 даёт movetype5, solid3, B.velocity += 1.1f * G.v_forward (float32 по компонентам). VanThink НЕ вызывает MakeVectors: forward читается из общего globals и может зависеть от других engine calls, включая предыдущий Use. После сложения вычисляется length = float32(sqrt(double(float32(x*x+y*y+z*z)))); при ordered length>5 velocity нормализуется и умножается на5. NaN не проходит COMISS/JBE в clamp, negative radicand имеет CRT sqrt fallback1016be90. Объект не ускоряется на deltaTime; шаг задан на valid-slot обработку.

Затем текущий P получает B.velocity*10, после чего P.velocity.z явно0. LookupSequence1000e9b0(P,"push_van") возвращает индекс; только -1 заменяется на0. Если sequence отличается, V.frame134=0 и V+130=0; engine GetModelPtr74 получает ТОЛЬКО edict. Индекс уже лежит на стеке для следующего cdecl1000f390(model,index), не является дополнительным аргументом GetModelPtr. Длительность ST0 + G.time записывается float32 в P+4f4; затем повторно проверяется текущая sequence, при отличии записываются sequence/frame и вызывается ResetSequenceInfo1000e9e0. Model/animation validation остаётся в helpers; ресурсы здесь не проверялись запуском.

При balance==0 B.velocity получает текущий global vector10222f34..3c, затем этот vector копируется в текущего P и вызывается100ea240(P,"push_van_idle",1). Это writable global vector, не обещание константного нуля; stock identity и отсутствие иных writers отдельно. В конце обхода если validCount==0 ИЛИ balance==0, B.velocity снова получает тот global vector, но скорости всех ранее обработанных P не пересчитываются. Поэтому slot order существенен: set2000 в первом и clear2000 во втором могут обнулить B в конце, хотя первый P уже получил скорость; обратный порядок приводит к иному результату. Idle/release не восстанавливают movetype/solid обратно после5/3.

Release: optional AlertMessage(1,"%s just released use\n",P.netname), затем100f9140(P,0,0.0), P.V.fuser3=0,100f2a50(P,0),100f67f0(P), slot=NULL; кандидат-счётчик возвращается к значению до этого slot.100f9140 отправляет MSG_ONE по runtime ID102265ac с BYTE0/COORD0;100f67f0 отправляет ID10226628 BYTE0/SHORT255 и очищает P+2814. Значение параметра0 для100f2a50 подтверждено, полный downstream weapon/animation эффект не заменён выдуманным названием. После virtualbc и logging slot может быть перечитан; optional NULL guard для log не защищает последующие обращения, reentrant mutation не обрабатывается.

В empty-slot ветке оставлено предупреждение "Max nerds are grabbing\n" при count>=2, но до второго из двух slots нормальный счётчик не может превышать1. Не считать эту строку доказательством третьего участника. Все выходы обычного полного прохода вызывают scheduler0.05 (bits3d4ccccd). Конкретные engine collision, input bindings маски2000, точное время Think и удаление участников не наблюдались и не объявлены восстановленными этой статической проверкой.

## 0x10061860 — CPushableVan_VanUse_join_first_eligible_slot

Экспорт ordinal358 VanUse, thiscall(activator,caller,useType,value), RET16. Использует только activator; caller/type/value не читаются. Повторный Use уже присоединённого игрока не переключает его на release: release происходит в VanThink по своим условиям.

NULL activator возвращается. Иначе activator.V передаётся100125e0 GetClassPtr CBasePlayer: этот helper способен выделить private при его отсутствии, а не только привести тип. Ненулевой результат P должен пройти virtuald0 и virtualbc. Затем проверяются оба slots на совпадение P; любое совпадение заканчивает Use. Последовательно рассматриваются slot1(+114) иslot2(+118); выбирается первый, удовлетворяющий всем условиям. Чужой занятый slot не перезаписывается.

Для каждого slot вызывается10119320(&B.V.angles), native tail-JMP engine MakeVectors19. F=G.v_forward; signed integer B+104 преобразуется в float. Вычисляется двумерный D=P.origin.xy - (B.origin.xy + F.xy*float(B+104)), нормализуется поXY (ordered length==0 даёт D=(0,0)), затем dot=F.x*D.x+F.y*D.y. Требуется ordered dot>=0; COMISS/JB отвергает также unordered. Далее slot==NULL, (P.flags&4200)==200, и (BYTE[P+22e4]&8)==0. Вертикальная дистанция, максимальная дальность и трасса до фургона локально не проверяются; внешний Use-dispatch может ограничивать достижимость, это отдельный слой.

Сначала store raw P в выбранный slot, потом лог "%s grabbed the van\n" с netname. Начальная позиция копируется из P.origin. Если B.byte100!=0, X заменяется на B.origin.x-36 дляslot1/+36 дляslot2. Если B.byte101!=0, Y заменяется на B.origin.y-16/+16. Z остаётся исходным. Эти боковые offsets заданы мировыми осями, не поворачиваются по yaw; оба byte ненулевые применят обе замены. SetOrigin10119fe0(P,&newOrigin) вызывается до pose lock, обновляет также player cache+618 при IsPlayer и engine origin. Collision-safe teleport или коррекция по трассе здесь не выполняются.

Далее текущий pointer выбранного slot используется для pitch0/yaw=B.yaw+180/fixangle1 и начальной velocity=G.v_forward*20. Затем100f9140(slotPlayer,1,666.0f). Важно: после этого callback код использует исходный P, перезаписывает его velocity global vector10222f34..3c, вызывает100ea240(P,"push_van_idle",1), пишет P.V.fuser3=50.0f и вызывает100f68a0(P). Промежуточный velocity*20 не является конечной скоростью Use, но существует до message callback и потому не должен без доказательства удаляться из реконструкции.

100f9140 отправляет runtime-ID102265ac BYTE1/COORD666;100f68a0 отправляет ID10226628 BYTE1, SHORT связанного entity index при своих rules/EHANDLE условиях либо255 и выставляет P+2814=1. Значение и клиентский consumer этих IDs здесь не названы по предположению. fuser3 остаётся50 до последующего release; VanThink gate использует другой fuser4. Активный слот не защищён EHANDLE, вход не проверяет grounded/distance повторно после callbacks. Движковая геометрия, анимационные данные и клиентский эффект сообщений требуют отдельного наблюдения.

## 0x10061bf0 — cof_pushablevan_export_factory_thunk

PE export cof_pushablevan ordinal485 — ровно пять native байт E9 rel32, tail-JMP10061230. Сохраняет cdecl argument/return stack и результат factory в EAX; собственных allocation или Spawn-вызовов нет.

Сохранённый Ghidra C разворачивает factory и выглядит как второе полное тело. Native range10061bf0..10061bf4 доказывает thunk; считать файлом каталога допустимо, считать отдельной реализацией всей factory — нет. PE EAT, имя, ordinal и target проверены отдельно, не только provider comment.
