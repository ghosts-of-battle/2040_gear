# 2040 Gear

`z\g2040_gear\addons\*` — everything a soldier wears or carries.

Copied out of `ghost` on 2026-08-10. Ghost was not modified.

## What is here

Uniforms (`uniform`, `uniform_eu`, `uniform_sof`), vests (`vests`,
`vests_aegis`, `vests_efa`, `vests_jca`, `vests_sof`, `vests_ws`), headgear
(`headware`, `headware_jca_ie`, `2035mrp`), backpacks (`backpack`, `boc`),
optics (`optics`, `optics_ef`), medical bags (`medbags`), faces, the satcom
mast, the VS-17 panel and the field equipment pack.

## Naming

| | |
|---|---|
| PBO prefix | `z\g2040_gear\addons\<addon>` |
| Class prefix | `g2040_gear_` |
| Functions | `g2040_gear_<addon>_fnc_<name>` |

Exception: `2035mrp` keeps its own standalone `\2035mrp\…` PBO prefix
(`ignore_pboprefix`), because ~517 of its own configs and rvmats reference that
path internally.

## Reaching into the core mod

A content addon occasionally needs the core mod's shared floor — `common`'s
item queue and site finder, or the notification widget. Those go through the
`CORE*` macros in `addons/main/script_macros.hpp`, which are the same shape as
the `ACE*` macros already in that file:

```cpp
[_unit, "ACE_morphine", 16, _order, _overflow] call COREFUNC(common,addItem)
```

`medbags` and `vs17` are the two addons that use them today.

## Dependencies

`g2040_core_main` (via this mod's `main`), plus CBA, ACE and the CDLC/mod
content each addon already named — JCA, SOF Characters, EFA, Western Sahara,
Aegis.
