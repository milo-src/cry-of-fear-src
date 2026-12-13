# PASS287 root notes — independent peer check

Result: semantic PASS for all13 notes; one catalog-navigation correction recommended before import. This review changes only this report. Root notes, author files, catalog and game remain unchanged.

## Reviewed snapshots

- analysis/local/p287_notes_root.json: 93458fcf379b943eebf710d44aa5b3f2d507fe5946ce929fea5020a39d98525a
- analysis/local/p287_root.md: ec752023439802247f02b010c6033ccf13057b8e12cfc0fee3349998995f73d6
- analysis/local/p287_root.json: cc60671ff5b6b51badc095995f5eab63b599de5defcb4013561360de774ee2cd
- analysis/local/p287_root_fixtures.py: 6feba97ec44fa6a526b5eeaaf3c70a8d0e519b459cdc4569f31756a145331abb
- analysis/local/p287_root_fixtures.md: c6943e7c663863713942453afe4c8d8f40d3cb2354073995362d7618900b61a3

## Scope and independent verification

Read every note and the full root contract, then all245 captured native instruction lines for13 procedures. Independently mapped original PE sections, checked binary SHA751a68831e4fe3541bbbb24da3c785fb9f6cd3d7e6dcd92125fe1e18f0fce641, all643 primary bytes, fresh objdump instruction strings, raw pins, canonical C/dependency SHA and all14 native descriptor tuples/name strings. Notes contain exactly the13 audit entries, no extra1006a220 discovery credit. This is a review of notes against the frozen author evidence; it does not claim a new independent full canonical-C audit or rerun of the author's fixture interpreter. Root fixture report remains244cases/4622steps/245of245 as author evidence.

Checked factory92B argument mutation, cdecl/fullEAX, existing-object bypass, three allocation sizes/vptrs, CreateEntityNULL dereference20c and allocatorNULL write4. Export5B thunks correctly retain tail-jump semantics rather than decompiler-expanded factory bodies. Classification DWORD350/nonzero CMOVNE/default7 and Head owner BYTE228&8 select12/13 match native. SetYawSpeed float90 store and incidental EAX are accurately scoped.

Restore parent-first/fullEAX gate, Boss12 versus Head2 descriptors, labels/tables and RET4/ReadFieldsRET16 are correct. Save parent-first fresh pev/global strings, targetname/classname selection, native32 wrap, diagnosticOwner separate from actual serialized fields, WriteFieldsRET20 and unchanged fullEAX return match native. No false atomicity/safe-load claim. Descriptor type15 time versus type10 int and DWORD Boolean type12 are distinguished from gameplay BYTE writes. No source recovery percentage or whole-class completion claim is introduced.

## Finding N1 — catalog topic routing (metadata, not native semantics)

All13 root notes use subsystem server-roofboss. tools/catalog_decompiled.py SUBSYSTEM_TOPIC has no such key, and topic_for() has no matching prefix; it falls back to runtime. This separates these Boss/Head factory/classification/save notes from A/B notes using monsters, weakening the requested navigation catalog.

Recommended minimal correction: change these13 subsystem values to monsters before import (or deliberately add an explicit mapping if a separate subsystem is wanted). No behavioral note needs rewriting. This report does not modify notes or the catalog tool.

Evidence paths intentionally refer to the future portable analysis/server-roofboss package. Parent must materialize exact files before catalog import, which checks existence. Missing future paths at draft time are not a semantic blocker. No DLL/game execution, engine behavior validation or visual testing was performed.
