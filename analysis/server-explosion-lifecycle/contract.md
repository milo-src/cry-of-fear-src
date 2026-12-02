# CEnvExplosion: создание, взрыв, дым и сериализация

Статический разбор оригинального server `hl.dll`, SHA-256 `751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641`. Девять новых сохранённых C-файлов; игра и DLL не исполнялись. Это продолжение [разрушения объектов](../server-breakable-damage/contract.md). Пакет не восстанавливает компилируемый исходник и не меняет игру.

[evidence.json](evidence.json) закрепляет 24 C, 25 диапазонов ASM, RTTI, префикс vtable, save descriptors, литералы и константы. [capture.py](capture.py) воспроизводит чтение PE/objdump; [verify.py](verify.py) независимо проверяет PE mapping, каждый byte row, таблицы и критичные инструкции. Registration fragment `100e6370..100e638d` является поддерживающим свидетельством, не отдельным разобранным файлом. Отдельный аналитик не заявлен.

Обозначения: E — private object, V=[E+4] — entvars, G=[10223188], S=[G+98h]. Адреса и смещения hex; числовые величины в формулах десятичные. `f32` означает округление до float32, `i32wrap` — результат 32-битного integer SUB. Для unordered сравнений описано поведение при продолжающемся исполнении; режим исключений FP задаётся средой.

## Маршрут и структура

```text
env_explosion export100ab3f0 → factory100aa8e0 → vtable101ca988
Breakable::Die → ExplosionCreate100aa9a0
  → Create10017950 → DispatchSpawn100167d0 → Spawn100aad10
  → KeyValue100aaa50(iMagnitude) → Spawn100aad10 → Use100ab000
Use → calc_position100b8110 (optional) → TraceLine1011a800
    → decal101180b0 (optional)
    → Aurora10094060 twice + mydlight OR TE_EXPLOSION(scale0)
    → RadiusDamage1008a9e0 (optional)
    → Think=Smoke100aac60, schedule0.3 → smoke and optional UTIL_Remove
    → Create(spark_shower) 0..3 times (optional)
```

RTTI: CEnvExplosion → CBaseMonster → CBaseToggle → CBaseAnimating → CBaseDelay → CBaseEntity, все mdisp=0. Factory выделяет370h bytes. Подтверждённые слоты vtable: +4=10017110, +8=1000e1f0, +2c=100aad10, +34=100aaa50, +38=100aac00 Save, +3c=100aabc0 Restore, +e8=100ab000 Use. Сохранены93 слота префикса, полный размер vtable не утверждается.

Native save table10214450: FIELD_INTEGER(10), m_iMagnitude at368h и m_spriteScale at36ch, count1/flags0 каждый. BASE descriptors дополнительно подтверждают m_MoveWith18h, m_iLFlags60h, m_iStyle64h и m_pfnThink78h. ENTVARS descriptors закрепляют classname0, origin8, angles50h, model b8h, movetype108h, solid10ch, effects118h, spawnflags1a4h, target1cch, targetname1d0h.

## 0x100aa8e0 — CEnvExplosion_ResolveOrCreatePrivateData

Разрешает существующий private object или выделяет370h bytes для CEnvExplosion; cdecl(entvars*), результат в EAX. Ghidra void и фиктивная iRam00000004 не описывают корректно native fast path.

При входном V==NULL вызывает engine CreateEntity slot10222f9c; ненулевой edict переводится в V=edict+80h. Затем без дополнительного guard читает V.containingedict(+20ch). Если edict ненулевой и его private(+7ch) ненулевой, возвращает этот указатель без смены класса, vtable или pev. Иначе вызывает PvAllocEntPrivateData(edict,370h).

При успешной allocation записывает только vtable101ca988 и E.pev=V; здесь нет собственного zero-fill, вызова Spawn или инициализации magnitude/scale. Если CreateEntity вернул NULL, продолжается dereference NULL+20ch. Если private allocation вернула NULL, native100aa934 обнуляет EAX и пишет [EAX+4]=V. Это реальные небезопасные failure paths, не корректный return NULL.

## 0x100ab3f0 — env_explosion_ExportThunk

Экспорт env_explosion — ровно5 bytes, JMP100aa8e0; сохраняет caller stack и результат factory. Развёрнутое тело в Ghidra является представлением перехода, не вторым inline-конструктором.

Отдельная карточка соответствует отдельному сохранённому C-файлу; не означает второй независимо реализованный lifecycle. Фабрика проверена в соседней карточке и native диапазоне100aa8e0..100aa93b.

## 0x100aa9a0 — ExplosionCreate_ConfigureAndTrigger

Создаёт env_explosion, передаёт magnitude через KeyValue, повторно вызывает Spawn и немедленно Use; cdecl(origin*,angles*,ownerEdict,magnitudeInt,doDamageInt), RET без очистки caller arguments.

Вызывает10017950("env_explosion",origin*,angles*,ownerEdict). Уже этот helper копирует origin/angles/owner и вызывает DispatchSpawn100167d0, который вызывает virtual2c. Возвращаемый Create указатель здесь не проверяется. Затем sprintf-подобный1001f160 пишет в128-byte local buffer формат "%3d" и signed magnitude. Ширина3 — минимальная ширина, не ограничение тремя цифрами. Локальный KeyValueData имеет key="iMagnitude", value=buffer; classname и handled перед вызовом не инициализируются. Concrete KeyValue читает только key/value и записывает handled.

Если doDamage==0, OR spawnflags с1; при любом ненулевом значении бит1 не очищается. После этого virtual2c Spawn снова вычисляет scale уже с установленным magnitude; virtuale8 вызывается с(NULL,NULL,USE_TOGGLE=3,0.0f). Owner не передаётся как activator/attacker. Возвраты KeyValue/Spawn/Use игнорируются; meaningful object return не заявляется. Присутствует compiler security cookie, не игровая проверка.

## 0x100aaa50 — CEnvExplosion_KeyValue

Обрабатывает четыре case-sensitive ключа: iMagnitude, movewith, skill и style; thiscall(KeyValueData*), RET4. Неизвестный ключ получает handled=0; вызова base KeyValue нет.

iMagnitude → CRT atoi1016b55e(value) → E+368h. movewith → engine AllocString(value) → E+18h. skill → atoi → E+60h m_iLFlags. style → atoi → E+64h m_iStyle. Каждый известный ключ пишет handled=1. Собственного clamp, проверки pointer/value, пересчёта scale или side effects для style здесь нет. Это сохранение параметров, не установка света или разрешение parent в момент KeyValue.

## 0x100aad10 — CEnvExplosion_Spawn

Делает объект невидимым и несолидным, вычисляет целочисленный масштаб дыма из magnitude; thiscall без stack arguments. Нет собственного precache, вызова base Spawn или установки touch/use/think callback.

Последовательно V.solid=0, V.effects=80h (полная замена, не OR), V.movetype=0. Затем n=i32wrap(magnitude−50); native CVTDQ2PD переводит n прямо в double, MULSD умножает на double0.6 из101b9400, CVTPD2PS округляет в f32. MAXSS с исходным destination10.0f берёт максимум, CVTTSS2SI усекает к нулю, результат пишет E+36ch. Формула: scale=trunc(max(10.0f,f32(double(n)*double0.6))). Ghidra float-умножение здесь неточно; нельзя сначала округлять n в float или применять float0.6. Верхнего clamp до255 нет. Память magnitude здесь не инициализируется и не проверяется.

## 0x100ab000 — CEnvExplosion_Use

Выполняет оригинальную цепочку взрыва: позиция/trace, decal, Aurora или temp entity, damage, дым и spark_shower; thiscall(activator,caller,useType,value), RET10h. Читает activator только для calc_position; caller/type/value не управляют разрешением взрыва.

Сначала V.model=0 и V.solid=0. Если V.target==0, basePos берётся из V.origin. Иначе100b8110(out,E,activator,S+V.target) возвращает calc_position; это не FireTargets. Support resolver принимает numeric vector либо ищет targetname с activator context; при неудаче пишет warning и возвращает runtime reference vector. Здесь нет отмены взрыва из-за resolver failure.

TraceLine1011a800 получает start=(f32(x+0),f32(y+0),f32(z+8)), end=(f32(x+0),f32(y+0),f32(z−32)), mode1, skip=V.containingedict, local TraceResult. Wrapper преобразует mode в bool(mode==1) и tail-jumps engine TraceLine10222fc4. Если fraction ordered==1, V.origin восстанавливается из исходного basePos (без прибавленных нулей к x/y). Иначе, включая unordered fraction, n=i32wrap(magnitude−24), k=f32(n), и каждый origin component=f32(endPos.component + f32(f32(normal.component*k)*float0.6)); float0.6 лежит101cac24. Это другая точность и другая формула, чем scale в Spawn. Origin записывается напрямую, без SetOrigin/relink. Нет собственной проверки startsolid/allsolid или валидности normal при miss.

Если свежий spawnflags не содержит10h, RandomFloat(0,1) сохраняется через FSTP32 поверх первого stack argument. Ordered r<0.5 выбирает decal11; r>=0.5 или NaN выбирает12 (COMISS0.5,r/JBE). Вызов101180b0(trace,id) делается и при miss; helper сам пропускает ordered fraction1 и отрицательный registry entry. Для11/12 дополнительно вызывает scorch helper10117fe0. Переиспользованный slot activator больше ниже не читается.

Если свежий spawnflags bit4 отсутствует, дважды вызывается10094060: сначала literal101cabe8 "aurora/explosion.aur", затем101aafac "aurora/blacksmoke.aur". Точный cdecl payload каждого: (literal−S,1,origin.xyz by value,skin0,delay0.1f,unusedDWORD=E,velocity.xyz=(0,0,0)). Native передаёт44 bytes, в Ghidra последние четыре DWORD отсутствуют. Первый call очищает только32 bytes и переиспользует оставшиеся12 bytes под вторую нулевую velocity; после второго и MessageBegin стек очищается совместно. E в unused slot не делает particle владельцем взрыва: helper10094060 этот DWORD не читает. Результаты particle factory игнорируются; второй origin перечитывается после первого callback.

После Aurora ветви MessageBegin(MSG_PAS=5,global1022655c,&V.origin,NULL), WriteCoord свежие x/y/z, WriteByte25, WriteByte15, WriteByte30. Регистрация100e6370..100e638d связывает global1022655c с RegUserMsg("mydlight",−1); это runtime ID, не фиксированный TE subtype. Смысл трёх byte-полей на клиенте здесь не выводится из их значений. Значения не масштабируются magnitude.

Если bit4 присутствует, вместо Aurora/mydlight отправляется MessageBegin(5,SVC_TEMPENTITY=23,&V.origin,NULL), WriteByte(TE_EXPLOSION=3), coords x/y/z, WriteShort(signExtend16(global10231f10)), WriteByte0(scale), WriteByte15(framerate), WriteByte0(flags). Поэтому bit4 не означает отсутствие любого explosion message. В обеих ветвях ровно один завершающий MessageEnd после выбранного payload; render/audio interpretation принадлежит клиенту/engine.

После MessageEnd, если свежий spawnflags bit1 отсутствует, вызов thiscall1008a9e0(E,V,V,f32(magnitude),classIgnore0,damageBits40h). И inflictor, и attacker — V самого взрыва, не owner. Support wrapper передаёт1008a690 origin.xyz, те же V/V, damage, radius=f32(double(damage)*double2.5), classIgnore0 и DMG_BLAST40h. Здесь нет отсечения отрицательного magnitude или проверки owner. Полная существующая damage chain не засчитывается повторно.

Безусловно устанавливает E.think=100aac60 Smoke, затем virtual8(0.3f). Уже после scheduler проверяет свежий spawnflags bit20h; при отсутствии вызывает RandomLong(0,3). Любое positive возвращённое n исполняет ровно n итераций Create10017950("spark_shower",fresh V.origin,trace.planeNormal*,ownerNULL); <=0 не создаёт ничего. Нормаль передаётся в аргумент angles helper, без преобразования в Euler angles и без hit guard; CShower затем использует эти компоненты как направление. Return Create игнорируется. Повторный Use не блокируется и перепланирует тот же smoke callback; нет FireTargets и нет собственного cooldown.

## 0x100aac60 — CEnvExplosion_Smoke

Отложенно посылает TE_SMOKE и удаляет невоспроизводимый объект; экспортированное имя ?Smoke@CEnvExplosion@@QAEXXZ подтверждает назначение. thiscall, RET; не запускает повторный взрыв автоматически.

Если spawnflags bit8 отсутствует: MessageBegin(5,23,&V.origin,NULL), WriteByte5, WriteCoord свежие x/y/z, WriteShort(signExtend16(global10231f14)), WriteByte(zeroExtend8(E+36ch)), WriteByte12, MessageEnd. Масштаб читается именно как low byte: например int256 даст0, int300 даст44, без saturation. V и spawnflags перечитываются после MessageEnd. Если bit8 установлен, этот payload полностью пропускается; ранний Aurora blacksmoke из Use от него не зависит.

Если актуальный spawnflags bit2 отсутствует, вызывает10119900(E) UTIL_Remove. Support helper помечает FL_KILLME40000000h и очищает targetname после собственных cleanup callbacks; это не немедленный free private memory. Если bit2 присутствует, функция возвращает без нового scheduler и без явной очистки E.think. Повторный Use остаётся внешним событием. Нет отдельного восстановления initial origin/scale.

## 0x100aabc0 — CEnvExplosion_Restore

Восстанавливает CBaseMonster, затем два поля блока CEnvExplosion; thiscall(restore*), RET4. Native EAX сохраняет результат reader; Ghidra void не следует считать контрактом возврата.

Вызывает100c19a0(E,restore). При EAX0 сразу возвращает0. Иначе10117010 на restore получает("CEnvExplosion",E,table10214450,count2) и его EAX возвращается. Собственного Spawn или scale recomputation нет: сохранённый scale восстанавливается независимо от magnitude. Base Restore имеет свои side effects, включая сброс части monster state; этот пакет не подменяет его простым memcpy.

## 0x100aac00 — CEnvExplosion_Save

Сохраняет CBaseMonster и затем два поля блока CEnvExplosion; thiscall(save*), RET4, возвращает native EAX writer либо0 при неуспехе base.

Вызывает100c1ec0(E,save). Если EAX0, не пишет свой блок. Иначе debug/entity name выбирается как S+V.targetname при ненулевом string_t, иначе S+V.classname. Затем1011adc0 на save получает(name,"CEnvExplosion",E,table10214450,count2). Пустота самой строки targetname не проверяется. Magnitude и scale — FIELD_INTEGER count1 каждый; другие данные наследования принадлежат base serializer. Никаких callbacks/параметров взрыва эта функция не пересчитывает.

## Что остаётся и где искать

Следующая связанная очередь: CShower factory100aa940, export100ab400, caps100aabb0, Spawn100aad70, Think100aaef0, Touch100aaf70 — шесть файлов без REVIEW на момент этого пакета. Не засчитывать повторно уже разобранные10017950,100b8110,10094060,1008a9e0,101180b0,100c19a0,100c1ec0.

Particle ABI и последующее удаление: [server-event-effects](../server-event-effects/contract.md). Decal support: [server-beam-lifecycle](../server-beam-lifecycle/contract.md). CalcPosition resolver: [server-calculation-resolvers](../server-calculation-resolvers/contract.md). Сериализация: [server-serializer](../server-serializer/contract.md). Клиентские handlers mydlight/TE, lifetime engine, .aur resources и все остальные callers не закрываются фактом разбора этого server producer. Число файлов корпуса не является процентом восстановления всей игры.
