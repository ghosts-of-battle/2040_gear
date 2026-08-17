#include "script_component.hpp"

ADDON = false;

if (isNil QEGVAR(main,g2040_gear_enabled) || !(EGVAR(main,g2040_gear_enabled))) exitWith {};

PREP_RECOMPILE_START;
#include "XEH_PREP.hpp"
PREP_RECOMPILE_END;

#include "initSettings.inc.sqf"

GVAR(markerIndex) = 0;
GVAR(marker3DQueue) = [];

ADDON = true;


