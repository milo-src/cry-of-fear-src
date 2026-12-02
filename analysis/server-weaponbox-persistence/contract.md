# CWeaponBox persistence and CGlockAmmo transfer

Статический пакет для оригинального server hl.dll SHA256 751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641. Три primary C полностью сопоставлены с native:1011f560,1011eca0,10045640. Support из восьми C не засчитывается повторно. capture.py сохраняет native ranges, RTTI, descriptors и строки; verify.py использует отдельный PE mapper. DLL не выполняется, реализация порта и ресурсы не меняются.

Этот пакет уточняет границы предыдущих server-weaponbox-lifecycle и server-ammo-lifecycle: Save/Restore контейнера и derived Glock AddAmmo теперь разобраны ниже. Полнота всех serializer, inventory, engine и derived callbacks из этого не следует. Owner label и block name различаются; сохранённые C void-типы не заменяют фактический EAX return.

## 0x1011f560 — CWeaponBox_Save_BaseThenFiveFields

Сохраняет базовую сущность, затем пять полей блока CWeaponBox; thiscall(writer*), RET4, возвращает полный EAX базового отказа либо WriteFields. Псевдокод void не отражает native ABI.

ECX=B, аргумент writer сохраняется в EDI, B в ESI. Сначала10018000(writer) с исходным this=B. При EAX0 немедленно возвращает0, без собственного WriteFields. Иначе перечитывает B.V; owner label берёт из V.targetname+1d0 при ненулевом string_t, иначе из V.classname+0; оба преобразуются через текущую stringbase globals+98. Даже пустое строковое содержимое не вызывает fallback, если ID ненулевой.

Затем ECX=writer и вызов1011adc0(ownerLabel,"CWeaponBox",B,1021b4f0,5). После обеих веток нет изменения EAX перед RET4. Descriptor order: m_rgAmmo@178 INTEGER10 count32; m_rgiszAmmo@f8 STRING1 count32; m_rgpPlayerItems@e0 CLASSPTR3 count6; m_cAmmoTypes@1f8 INTEGER10 count1; weaponmodel@dc STRING1 count1. Все пять flags0; поле weaponmodel не MODELNAME16, не V.weaponmodel.

Базовый Save10018000 имеет собственный timer reconcile, ENTVARS и BASE22; его side effects уже произошли до дочернего блока. Не добавлять локальную проверку count/валидности ammo/link chains: её здесь нет. CLASSPTR использует entity-reference serializer, STRING — строковый serializer; descriptor offset не означает запись process pointers прямо в save. Формат и ошибки writer описаны в server-serializer, base persistence — в server-parent-tree. Native vtable101e614c+38 указывает сюда.

## 0x1011eca0 — CWeaponBox_Restore_BaseThenFiveFields

Восстанавливает базовую сущность, затем блок CWeaponBox с той же таблицей из пяти полей. thiscall(reader*), RET4; полный EAX0 при base failure, иначе полный EAX10117010, без bool-нормализации.

Сначала10017f30(reader) с this=B. При EAX0 возвращается немедленно; это не доказывает отсутствие предыдущих изменений: base Restore уже мог читать поля и восстанавливать model/bounds. При успехе ECX=reader, ReadFields10117010("CWeaponBox",B,1021b4f0,5). Owner targetname/classname аргумент здесь отсутствует; нельзя симметрично копировать аргументы WriteFields.

После ReadFields не пересчитывает m_cAmmoTypes, не уплотняет дырки в ammo slots, не восстанавливает списки ручным обходом, не вызывает Spawn, Materialize или отдельный Precache. Конкретное восстановление entity references определяется core serializer и последующим dispatch. Здесь нет rollback при отказе дочернего чтения. Vtable101e614c+3c и raw descriptors подтверждают класс/поля независимо от предложенного имени.

## 0x10045640 — CGlockAmmo_AddAmmo_15WithRulesCarryLimit

Просит у получателя 15 патронов glock, выбирая maxCarry45 при ненулевом rules.virtual20, иначе150. thiscall(other), RET4; возвращает EAX1 при любом GiveAmmo result, отличном от -1, и EAX0 только при -1.

Сохраняет this=A в ESI, читает rules10222ee4. NULL rules сразу выбирает150; иначе вызывает virtual+20 без аргументов. Конкретные проверенные SP vtable101de3b0+20→100fc430 возвращает полный0, MP101d608c+20→100c90b0 возвращает полный1. Это подтверждает150 для этих SP rules и45 для этих MP rules, но произвольный override определяется результатом callback, не названием режима. Это именно предел для данного запроса, не размер магазина и не универсальный предел всех выдач.

На ECX=other вызывает свежий virtual+94(15, pointer101adf18="glock", выбранный maxCarry,0). Четвёртый аргумент у CBasePlayer — BYTE suppressPickupText; NULL other и IsPlayer/IsAlive в этом методе не проверяются. Конкретный player virtual94→100e04d0. Только точное EAX==-1 считается отказом: индекс0, другие отрицательные значения от произвольного override или индекс без реальной прибавки проходят как успех. Для штатного player результат index может означать accepted<=0 без мутаций, но достижимость при полном боезапасе дополнительно ограничивается его rules admission; не утверждается безусловное поглощение полного pickup во всех режимах.

При успехе через100fc9f0 звучит weapons/item_get.wav с edict именно A.V.edict, channel3, volume1.0, attenuation0.8, flags0, pitch100. Затем EAX1; при -1 звука нет и EAX0. Сам AddAmmo не очищает Touch/Use, не удаляет A, не вызывает Respawn и не пишет amount в A. Это делает внешний base DefaultTouch1011c5e0 по возвращённому EAX и disposition rules; его успешная ветвь ранее разобрана отдельно. CGlockAmmo RTTI/vtable101b08d8+11c прямо связывает derived callback с этим entry. Runtime audio и сетевые сообщения здесь не проверялись.
