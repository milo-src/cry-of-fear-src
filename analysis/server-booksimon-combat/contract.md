# PASS118 — Book Simon: damage, attack predicates и activity

Статический оригинальный server hl.dll, SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Восемь новых локальных контрактов; 15 сохранённых C и 15 полных native ranges. Target не запускался. Номера activity, offsets и masks ниже hex; distances, дробные константы и явно названные количества — decimal. M=this в ECX, V=[M+4], G=[10223188]. f32/d64 означают отдельное округление соответствующей инструкции, без FMA.

Concrete CBookSimon vtable101b9480 связан с factory/RTTI прежним lifecycle/death пакетами. Slots:50→Classify1006eea0;64→TakeDamage10070c30;170/174→range stubs1006ee80/1006ee90;178/17c→melee predicates1006ed80/1006ee00;1b0→SetActivity10070310. Порядок attack callbacks подтверждён общим dispatcher100bcef0 в `server-monster-attack-dispatch`. Следовательно10070310 — **SetActivity, не animation-event handler**, как было предварительно обозначено в очереди PASS117. Его полное тело теперь разобрано; MonsterThink1006f070 (concrete slot134) остаётся открытым. Исторический PASS117 сохранён; актуальная навигация ссылается сюда.

Native MONSTER descriptors называют M184=m_hEnemy, M214=m_Activity, M350=m_iClass; собственные BookSimon descriptors из PASS117: M368=m_iDamageToHide, M374=m_flSequenceTimeOverride, M37c=m_iBulletsLoaded, M380=m_iAimState, M384=m_iWeapon. M36c — порог/health budget по использованиям, исходное имя не доказано. Native ENTVARS: origin8,velocity20,absminc4,absmaxd0,sizef4..fc,health164,frags168,message1d8,flags1a8; map message здесь не target1cc и не targetname1d0.

## 0x10070c30 — CBookSimon_TakeDamageRedirectAndBudget

Отклоняет урон в скрытом/определённом aim-состоянии, для exact damageBits2 добавляет импульс и уменьшает damage, а при ненулевом frags перенаправляет урон и обновляет целочисленный порог перед общим TakeDamage.

ECX=M, stack(inflictor V*,attacker V*,float32 damage,DWORD bits), RET10h. Если V.effects low byte&80h — EAX0 без остальных действий. Иначе ordered V.frags==±0 пропускает aim gate; ненулевое значение и unordered NaN при M380==3 возвращают0. Собственных alive/takedamage/null-inflictor/sign/finite checks здесь нет. На accepted path общий1008bc50 вызывается в конце, его полный EAX возвращается без нормализации.

Только **bits==2 целиком**, не bits&2, включает knockback и scale. При других bits effectiveDamage=original damage с сохранением float bits. Для exact2 inflictor разыменовывается без NULL guard. Для каждой оси `delta = f32(V.origin - f32(f32(inflictor.absmax + inflictor.absmin) * 0.5f))`. Сумма квадратов вычисляется как f32(f32(f32(dy*dy)+f32(dx*dx))+f32(dz*dz)), затем перевод в double и SQRTSD; только ordered отрицательная сумма идёт в math fallback1016be90. Length округляется float32. Ordered length==±0 задаёт **направление (0,0,1)**: XY очищаются, Z сохраняет предварительно установленную1.0. Это не нулевой vector. Иначе reciprocal=f32(1.0/length), каждый компонент умножается с f32; NaN не отбрасывается.

DamageForce10087da0(ECX=M,original damage) использует size volume и исходный damage до scale: volume=f32(f32(size.y*size.x)*size.z), force=f32(d64(d64(73728.0/d64(volume))*d64(damage))*5.0), ordered force>1000 ограничивается1000. Затем V перечитывается, velocity по каждой оси получает f32(f32(direction*force)+oldVelocity); XY записываются одним QWORD, Z отдельнымDWORD. EffectiveDamage=f32(d64(original damage)*double0.3@101a1378). Здесь double0.3, не MULSS с заранее округлённым0.3f. Нет framerate/mass/ground gate; damage<0 не запрещён. Нулевой volume, overflow и FP exception configuration остаются как у исходных инструкций.

После возможного импульса fresh V.frags ordered zero сразу ведёт к generic1008bc50(M,original inflictor,original attacker,effectiveDamage,original bits). При nonzero/NaN сначала signed M368>=M36c →return0. **Knockback к этому моменту уже выполнен**, даже при отклонении по порогу. Другие первичные gates ранее не выполняли knockback.

Если порог ещё не достигнут, resolver10118590(NULL,G.stringbase+V.message1d8). Этот helper сначала пробует special-name resolution10118980, затем обычный targetname lookup10118480; это не простой поиск classname. При nonNULL target вызвать target.virtual64 с исходными inflictor/attacker/bits и effectiveDamage. Его EAX игнорируется. Нет проверки target!=M, класса, health, рекурсивности либо защитного увеличения счётчика до callback: self/циклический target может рекурсивно возвращаться в этот же путь. Полное alias resolution и runtime карты не проверялись.

После target callback свежие M368/M36c: `newCount=CVTTSS2SI(f32(f32(signed M368)+effectiveDamage))`; затем signed 32-bit SUB M36c−newCount с native wrap, M368=newCount, V.health=f32(signed difference). При ordered health<=0 поставить1.0; unordered не заменяется. Таким образом дробная часть отбрасывается **при каждом попадании**, это не накопление float damage с единственным финальным округлением. Для малых исходных integer counts effectiveDamage0.3 может не увеличить счётчик. Negative damage может уменьшить count; caller не clamp-ит его к0 или порогу. Перед дальнейшим generic вызовом damage принудительно становится **+0.0f**, pointers и bits сохраняются. Generic эффекты/guards всё ещё возможны; это не доказательство полной immunity или отсутствия pain/death callbacks. Effects/aim/порог заново после target callback не проверяются.

## 0x10070310 — CBookSimon_SetActivityWithOriginalEntryGate

Изменяет activity/sequence только при ordered frags==±0; сохранённый код специального weapon-idle перехода внутри тела недостижим при обычном входе в эту функцию.

ECX=M, stack activity int32, RET4. В начале XMM0=0, XMM1=V.frags; UCOMISS/LAHF/TEST44/JP возвращает при unequal либо unordered. До дальнейших повторных сравнений тех же XMM1/XMM0 нет вызовов, повторных загрузок frags или записей XMM-регистров. Поэтому в достижимом пути activity1 выбирает lookup1; activity3/4 выбирают3/4; для остальных передаётся original activity. Native conditional selection альтернативы30h у3/4 не срабатывает. Activity1 на1007038c JNP всегда уходит к100704f7; блок10070392..100704f6 не достижим от entry10070310 при обычном управлении и неизменённых регистрах. Это вывод по native control flow, не просьба удалить данные из архива.

Сохранённая недостижимая ветвь сначала делает LookupActivity(1eh), затем при frags nonzero/NaN, aimState2 и signed damageCount368<threshold36c сопоставляет current sequence с `{shotgun,glock,tmp}_{appear,idle}` для weapon0/1/2. Strict ordered G.time>M374 позволяет SetSequence соответствующего idle и ранний return без записи M214. Эти инструкции существуют в оригинале, но нельзя включать их в восстановленную обычную логику только потому, что декомпилятор показал вложенный if. Нет утверждения о внешнем входе в середину функции, изменении регистров обработчиком исключения или патченом бинарнике.

Достижимая ветвь: LookupActivity1000e950(M,chosenActivity)→full signed EAX sequence. После callback fresh V, M214=original requested activity **до** проверки результата. При sequence>=0, если V.sequence12c отличается либо Mfc loop flag==0, V.frame134=0. Затем V.sequence=result, ResetSequenceInfo1000e9e0(M), fresh virtual1c0() (concrete yaw setter100705f0). Если callbacks изменили frags, yaw setter использует новое значение; начальный frags gate не повторяется. M218 idealActivity в этом body не записывается.

При negative sequence: AlertMessage[1022303c](severity1,"%s has no sequence for act:%d\n",G.stringbase+V.classname,original activity), затем fresh V.sequence=0. M214 уже изменён, но нет frame reset, ResetSequenceInfo или yaw callback на этом пути. При раннем отказе по frags ни activity, ни sequence не меняются.

## 0x1006ed80 — CBookSimon_CheckMeleeAttack1

Возвращает1 только при подходящем режиме/оружии, близкой дистанции, достаточном dot и enemy на земле.

ECX=M, stack(float32 dot,float32 distance), RET8; полный EAX0/1. Mode gate: при ordered V.frags==±0 нужен M384==3; nonzero и NaN frags проходят независимо от weapon. Затем ordered distance<=64.0f; нижнего ограничения нет, поэтому отрицательная дистанция не отвергается. Dot расширяется из float32 в double и сравнивается с **double0.7** (101a1e58), ordered dot>=constant. NaN dot/distance отвергаются JB. `float32(0.7)` немного меньше double0.7 и поэтому не проходит; ближайшее большее float32 проходит. Не заменять на float32 threshold без изменения границы.

Затем10017780(ECX=&M184) проверяет edict/serial; при false0. При true заново100177a0(&M184) получает private pointer и caller сразу читает private+4→V, V.flags&200h. Маска200h соответствует FL_ONGROUND, **не player flag**: это enemy должен стоять на земле, own flags не проверяются. Повторный getter может вернутьNULL при отсутствующем private/lifetime change, дополнительного guard нет. IsPlayer/IsAlive/видимость/команда/health не читаются. Никаких записей, резервирования cooldown или расхода патронов здесь нет.

## 0x1006ee00 — CBookSimon_CheckMeleeAttack2

Вторая melee-проверка имеет тот же полный локальный алгоритм и ABI, что1006ed80, но является отдельным concrete slot17c.

ECX=M, dot/distance, RET8, EAX0/1. Условия: nonzero/NaN frags либо weapon3; ordered distance<=64.0f; promoted-double dot>=double0.7; валидный enemy EHANDLE и enemy.flags200h. Два getter вызова и отсутствие private NULL guard сохранены. Native bodies совпадают по инструкциям после нормализации локальных адресов ветвления; relative call bytes отличаются из-за расположения. Это не alias на один entry и не доказательство, что вызывающий AI выберет обе атаки одновременно. Собственных side effects нет.

## 0x1006ee80 — CBookSimon_CheckRangeAttack1AlwaysFalse

Concrete slot170 всегда возвращает полный EAX0 и снимает два stack arguments.

Ровно5 bytes: XOR EAX,EAX; RET8. this, dot, distance и globals не читаются; saved C с noargs неполон. Нулевая проверка стандартного range-condition пути не доказывает, что Book Simon вообще не стреляет: отдельный event/AI path1006f070 и scripted sequence могут выполнять атаки иначе.

## 0x1006ee90 — CBookSimon_CheckRangeAttack2AlwaysFalse

Concrete slot174 — отдельный пятибайтовый stub XOR EAX,EAX; RET8, всегда0.

Те же два ignored DWORD arguments и отсутствие side effects, что у первого range gate. Обе карточки отражают два сохранённых entry, а не две восстановленные системы стрельбы. Общий attack dispatcher проверяет их только при соответствующих capability bits; фактическая достижимость при различных режимах монстра остаётся отдельным вопросом.

## 0x1006eea0 — CBookSimon_ClassifyOverrideOrSeven

Возвращает M350=m_iClass при ненулевом значении, иначе numeric class7.

ECX=M, plain RET, полный EAX. MOV ECX,[ECX+350], MOV EAX,7, TEST ECX,ECX, CMOVNE EAX,ECX. Negative и неизвестные значения override не нормализуются; V, classname, frags, weapon, rules не читаются. Native descriptor подтверждает имя m_iClass; numeric7 не заменяется чужим SDK enum по догадке. Выбор отношенческой таблицы/реакций AI вне локального getter.

## 0x10070580 — Entity_SetSixRenderParameters

Записывает rendermode, RGB, renderamt и renderfx из шести аргументов без ограничений диапазона.

ECX=entity private, stack(mode,int red,int green,int blue,int amount,fx), RET18h. Mode DWORD→V.rendermode14c; signed int32 RGB через MOVD/CVTDQ2PS→float32 V.rendercolor154/158/15c; signed amount аналогично→V.renderamt150; fx DWORD→V.renderfx160. Порядок записей mode,R,G,B,amount,fx, V перечитывается между ними. Нет clamp0..255, gamma/linear conversion, умножения на255, check renderer mode или network message. Не приписывается изменение original resources/RTX: это только контракт native helper. Функция не присутствует в захваченных240h CBookSimon vtable; полная direct-call достижимость из AI в этом пакете не заявлена.

## Проверки и остаток

`capture.py` воспроизводит сохранённые full bodies, native literals и vtable. `verify.py` проверяет bytes независимым PE mapper, ABI/branches/callees, равенство melee bodies с нормализацией адресов, reachability существенных activity веток, точные FP constants и signed conversions. Все прежние REVIEW/contract/notes сохранены. Статические проверки не подменяют запуск игры.

Далее: полный1006f070, trigger_booksimon, writers368/36c/370/380/38c и реальные sequence events/weapon shots, runtime model tables и boss ownership/lifetimes. Предыдущий открытый damage10070c30 и SetActivity10070310 закрыты в рамках локальных тел; generic damage, special aliases и engine callbacks сохраняют свои прежние отдельные границы. Перенос в игру не выполнялся.
