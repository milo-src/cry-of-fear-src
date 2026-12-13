# PASS274 native lifecycle audit

Original server static analysis only; four full saved C/native bodies read. No game/DLL execution. M=this; P=*(M+4) entvars, G=*(10223188), stringBase=*(G+98), offsets hex.

## 0x1002bee0 — CCutsceneModel_Precache

Загружает заданную model через штатный helper проверки файла, а при нулевом model ID использует models/null.mdl.

Thiscall(), plain RET. Читает P.model(+b8) один раз. При ID!=0 передаёт stringBase+ID в cdecl10116990; иначе literal101a9af4 models/null.mdl. Это helper, проверяющий внешний файл и затем вызывающий engine PrecacheModel; данный wrapper не делает SetModel и не валидирует результат. EAX helper сохраняется технически, но контракт virtual Precache не делает его признаком успешного Spawn. Иных звуков/моделей, перебора animation keys или инициализации полей здесь нет.

## 0x1002bf10 — CCutsceneModel_Restore

После CBaseAnimating читает четыре собственных save-дескриптора модели кат-сцены.

Thiscall(reader*), RET4, полный EAX несмотря на void в декомпиле. Вызов1000ea60(M,reader), zero→возврат0. Иначе после base callback заново читает reader из caller [EBP+8], ECX=reader,10117010("CCutsceneModel",M,102120d8,4). Собственный блок включает m_iNumAnimations188 int, m_cAnimation104 STRING[33], m_iCurrentAnimation18c int, m_iSequenceAdjust100 int. Это четыре descriptors, не четыре отдельных скалярных элемента.

Результат вызова reader возвращается напрямую, без Spawn, clamp индекса, пересчёта количества или повторной загрузки модели. Нет rollback при partially restored block; serializer имеет собственные ограничения статуса и token/field bounds. Mutable callback сохраняется в inherited base block; этот wrapper не назначает его заново.

## 0x1002bf50 — CCutsceneModel_Save

Пишет собственный блок CCutsceneModel после успешного сохранения CBaseAnimating.

Thiscall(writer*), RET4. Writer сохраняется в EDI до вызова1000eaa0(M,writer); результат0 немедленно возвращается. При nonzero ECX=тот же writer;1011adc0(ownerLabel,"CCutsceneModel",M,102120d8,4). Owner label — stringBase+P.targetname(+1d0), если ID ненулевой, иначе stringBase+P.classname(+0); он служит диагностике, не пятому полю.

Полный EAX writer возвращается без bool-нормализации или проверки целостности буфера. В native table STRING[33] покрывает M104..184, счётчик188 лежит сразу после массива; таблица не ограничивает runtime indexing. Остальные base/ENTVARS блоки сохраняются наследуемыми wrappers и не пересчитываются новым REVIEW.

## 0x1002c030 — CCutsceneModel_Spawn

Создаёт нетвёрдую модель кат-сцены с фиксированными bounds и назначает обработчик запуска анимации.

Thiscall(), plain RET. Сначала virtual+30 Precache(M); потом fresh P.model выбирает собственный model или models/null.mdl. SetModel10222f50(P.edict+20c,path). После callback строит два local vec3: mins(-16,-16,-36), maxs(16,16,36), и cdecl1011a030(fresh P,&mins,&maxs), engine SetSize bridge. Не берёт bounds из studio model/sequence и не делает DropToFloor/SetOrigin.

После SetSize fresh P.solid(+10c)=0(SOLID_NOT); ещё fresh P.movetype(+108)=8(MOVETYPE_NOCLIP). Если low byte P.spawnflags(+1a4)&1, OR effects(+118),20hex(EF_NOINTERP); иначе effects не меняет. Это не EF_NODRAW. Затем signed CMP M18c,1 выполняется перед unconditional store M80=1002beb0(ModelCameraUse), JGE использует сохранённые flags: current<1 заменяет на1, остальные значения включая превышающие массив/numAnimations остаются.

Не обнуляет M188/count, M100/adjust, строки массива, sequence/frame, Think или nextthink. Use находится в mutable slot M80, не новом virtual override. Первый animation не начинает до вызова Use; clamp при Spawn не обеспечивает безопасности последующих increments или восстановленного состояния.
