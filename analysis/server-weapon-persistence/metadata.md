# Native weapon persistence metadata — PASS280

Root independently read all30 canonical C bodies and all2160 original bytes/900 decoded instructions. The metadata capture uses a separate PE32 mapper; it derives each section/table/count from both native bodies, then checks every declared descriptor. Original DLL is data only.

## Scope and linkage

Fifteen Save/Restore pairs,34 descriptors,seven RTTI/vtable-linked classes. Eight section-only CS pairs have no exactLE32 entry-pointer or corresponding class/struct RTTI-name match in the scanned PE raw sections. Negative searches do not prove dead code, unreachable code or absence of every possible dynamic binding. Original class availability cannot be inferred from a serialization section name.

| Section | Restore | Save | Descriptor table / count | Verified vptr |
|---|---|---|---|---|
| CCSAWP | 0x1011e820 | 0x1011eea0 | 0x1021b750 / 1 | Not established |
| CCSAug | 0x1011e860 | 0x1011ef00 | 0x1021b740 / 1 | Not established |
| CCSBomb | 0x1011e8a0 | 0x1011ef60 | 0x1021b760 / 3 | Not established |
| CCSElites | 0x1011e8e0 | 0x1011efc0 | 0x1021b790 / 1 | Not established |
| CCSFamas | 0x1011e920 | 0x1011f020 | 0x1021b7a0 / 2 | Not established |
| CCSFlashbang | 0x1011e960 | 0x1011f080 | 0x1021b7c0 / 4 | Not established |
| CCSG3SG1 | 0x1011e9a0 | 0x1011f0e0 | 0x1021b800 / 1 | Not established |
| CCSM4A1 | 0x1011e9e0 | 0x1011f140 | 0x1021b810 / 1 | Not established |
| CM16 | 0x1011eae0 | 0x1011f2c0 | 0x1021b730 / 1 | 0x101b2264 |
| CMobile | 0x1011eb20 | 0x1011f320 | 0x1021b540 / 3 | 0x101b26c8 |
| CRevolver | 0x1011eb60 | 0x1011f380 | 0x1021b590 / 5 | 0x101b703c |
| CRifle | 0x1011eba0 | 0x1011f3e0 | 0x1021b680 / 4 | 0x101b7470 |
| CShotgun | 0x1011ebe0 | 0x1011f440 | 0x1021b6c0 / 4 | 0x101b8e9c |
| CSwitchblade | 0x1011ec20 | 0x1011f4a0 | 0x1021b700 / 2 | 0x101bb808 |
| CSyringe | 0x1011ec60 | 0x1011f500 | 0x1021b720 / 1 | 0x101bbb70 |

## Native field inventory

Descriptor layout: DWORD type/namePointer/objectOffset, signed WORD elementCount, WORD flags; stride16. All34 selected descriptors have count1,flags0. Generic size table1021b140 gives4bytes for selected types10,12,15. Existing serializer contract proves type10/12 rawDWORD and type15 relative-time conversion; BOOL-looking native names do not reduce serialization to one byte.

| Section | Index | Native name | Offset | Type | Generic bytes |
|---|---|---|---|---|---|
| CCSAWP | 0 | m_bZoomed | 0x1f8 | 12 | 4 |
| CCSAug | 0 | m_bZoomed | 0x1f8 | 12 | 4 |
| CCSBomb | 0 | m_bPlanting | 0x1f8 | 12 | 4 |
| CCSBomb | 1 | m_bPlanted | 0x1f9 | 12 | 4 |
| CCSBomb | 2 | m_fPlantProgress | 0x1fc | 15 | 4 |
| CCSElites | 0 | m_bRight | 0x1f8 | 12 | 4 |
| CCSFamas | 0 | m_bBurst | 0x1f8 | 12 | 4 |
| CCSFamas | 1 | shoot_num | 0x1fc | 10 | 4 |
| CCSFlashbang | 0 | m_bPrimed | 0x1f8 | 12 | 4 |
| CCSFlashbang | 1 | m_bThrown | 0x204 | 12 | 4 |
| CCSFlashbang | 2 | m_flGrenadeThrowTime | 0x1fc | 15 | 4 |
| CCSFlashbang | 3 | m_flRedrawTime | 0x200 | 15 | 4 |
| CCSG3SG1 | 0 | m_iZoomLevel | 0x1f8 | 10 | 4 |
| CCSM4A1 | 0 | m_bSilencer | 0x1f8 | 12 | 4 |
| CM16 | 0 | b_BurstMode | 0x200 | 12 | 4 |
| CMobile | 0 | m_bPhoneCall | 0x204 | 12 | 4 |
| CMobile | 1 | m_bDisabled | 0x1f9 | 12 | 4 |
| CMobile | 2 | m_bWaitingToFix | 0x1f8 | 12 | 4 |
| CRevolver | 0 | m_bReloading | 0x1fc | 12 | 4 |
| CRevolver | 1 | m_bWantToEndReload | 0x1fd | 12 | 4 |
| CRevolver | 2 | m_bInsertBullet | 0x1fe | 12 | 4 |
| CRevolver | 3 | m_flInsertTime | 0x200 | 15 | 4 |
| CRevolver | 4 | m_iRotation | 0x1f8 | 10 | 4 |
| CRifle | 0 | m_bRaised | 0x106 | 12 | 4 |
| CRifle | 1 | m_bWaitingToReload | 0x208 | 12 | 4 |
| CRifle | 2 | m_iWantToEjectShell | 0x200 | 10 | 4 |
| CRifle | 3 | m_flNextShellEjectTime | 0x204 | 15 | 4 |
| CShotgun | 0 | m_flNextReload | 0x1fc | 15 | 4 |
| CShotgun | 1 | m_fInSpecialReload | 0x1c8 | 10 | 4 |
| CShotgun | 2 | m_flNextReload | 0x1fc | 15 | 4 |
| CShotgun | 3 | m_flPumpTime | 0x1c4 | 15 | 4 |
| CSwitchblade | 0 | b_KnifeStance | 0x204 | 12 | 4 |
| CSwitchblade | 1 | m_iBloodAmount | 0x1f8 | 10 | 4 |
| CSyringe | 0 | b_HasUsed | 0x1fc | 12 | 4 |

## Preserve original quirks

- CCSBomb descriptors0/1 overlap1f9..1fc, and1/2 overlap1fc..1fd (exclusive ends).
- CMobile descriptors1/2 overlap1f9..1fc.
- CRevolver0/1 overlap1fd..200,0/2 overlap1fe..200,1/2 overlap1fe..201,1/3 overlap200..201,2/3 overlap200..202. The three BOOL-looking descriptors overlap each other and the relative-time descriptor.
- CRifle m_bRaised offset is exactly106h; this is not normalized to a nearby offset.
- CShotgun descriptors0 and2 are byte-identical m_flNextReload at1fch,type15. Count remains4; preserve the duplicate and original order.

Overlap calculations describe declared generic byte intervals. They do not prove every actual stream value, lifetime, native C++ field declaration, or complete save round-trip. No bugfix/normalization is applied to original behavior. Historical packets remain immutable.

## ABI and failure boundary

All30 wrappers are thiscall with one context DWORD and RET4. Each calls the existing base weapon serializer first and tests fullEAX. Zero skips the derived block; nonzero continues, without rollback of base side effects. Save caches context inEDI before the base call; Restore reloads the caller context slot after the base returns. Each retains weapon this inESI and propagates the final callee fullEAX. No wrapper-local boolean normalization or post-restore gameplay fixup occurs.

After successful base Save, the current weapon.pev and global stringbase are read. Nonzero pev.targetname offset1d0 selects the diagnostic owner label; otherwise pev.classname offset0 is used. Pointer addition is32bit. The section literal is a separate argument. The writer is called as ECX=cachedContext with five stack DWORDs ownerLabel,section,this,table,count; callee RET14h. Restore passes four DWORDs section,this,table,count to ECX=reloadedContext; callee RET10h. No NULL, string bounds or overflow guards are added.

Generic serializer errors/status and relative-time semantics are inherited from analysis/server-serializer/contract.md; a wrapper success is not a transactional save guarantee. Author fixture reports distinguish explicit mocked calls from full serializer execution and actual game behavior.
