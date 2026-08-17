#include "script_component.hpp"

if (isNil QEGVAR(main,g2040_gear_enabled) || !(EGVAR(main,g2040_gear_enabled))) exitWith {};

if (hasInterface) then {
    #include "initKeybinds.inc.sqf"

    [QGVAR(marker3D), {_this call FUNC(show3DMarker)}] call CBA_fnc_addEventHandler;
};

