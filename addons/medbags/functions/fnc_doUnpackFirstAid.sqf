#include "..\script_component.hpp"
/*

 * \g2040_gear_medical\supplies\functions\fn_doUnpackFirstAid.sqf
 * by YonV
 *
 * unpack medical supplies
 *
 * Arguments:
 * 0: unit - <OBJECT>
 *
 * Return:
 * nothing
 *
 * Example:
 * [player] call g2040_gear_medical_supplies_fnc_doUnpackFirstAid;
 *
 */

// -------------------------------------------------------------------------------------------------

private ["_unit"];

_unit = [_this, 0, objNull, [objNull]] call BIS_fnc_param;

// -------------------------------------------------------------------------------------------------

if (isNull _unit) exitWith {};

// -------------------------------------------------------------------------------------------------

[_unit] spawn {

    params ["_unit"];

    _unit playAction "Gear";

    if (!isNull objectParent _unit) then {
        playSound QGVAR(Medical_FirstAid_Open_1);
    } else {
        playSound3D ["z\g2040_gear\addons\medbags\data\sounds\FirstAid_Open_1.ogg", _unit];
    };

    g2040_gear_MEDICAL_SUPPLIES_UNPACK_SUCCESS = false;
    g2040_gear_MEDICAL_SUPPLIES_UNPACK_FAILURE = false;

    [
        2,
        [],
        { g2040_gear_MEDICAL_SUPPLIES_UNPACK_SUCCESS = true; },
        { g2040_gear_MEDICAL_SUPPLIES_UNPACK_FAILURE = true; },
        "Unpacking Boo Boo Bag....",
        {true},
        ["isNotInside", "isNotSitting", "isNotSwimming"]
    ] call ACE_common_fnc_progressBar;

    waitUntil {if ((g2040_gear_MEDICAL_SUPPLIES_UNPACK_SUCCESS) || (g2040_gear_MEDICAL_SUPPLIES_UNPACK_FAILURE)) exitWith {true}; false};

    if (g2040_gear_MEDICAL_SUPPLIES_UNPACK_SUCCESS) exitWith {

        _unit removeItem "g2040_gear_medbags_FirstAid";

        private _order = [1,2,3];
        private _overflow = true;

        [_unit, "ACE_fieldDressing", 6, _order, _overflow] call COREFUNC(common,addItem);
        sleep 0.3;
        [_unit, "ACE_quikClot", 6, _order, _overflow] call COREFUNC(common,addItem);
        sleep 0.3;
        [_unit, "ACE_tourniquet", 2, _order, _overflow] call COREFUNC(common,addItem);
        sleep 0.3;
        [_unit, "ACE_EarPlugs", 1, _order, _overflow] call COREFUNC(common,addItem);
        sleep 0.3;
        [_unit, "ACE_salineIV_500", 1, _order, _overflow] call COREFUNC(common,addItem);
        sleep 0.3;
        [_unit, "ACE_splint", 1, _order, _overflow] call COREFUNC(common,addItem);
        sleep 0.3;
        [_unit, "GHOST_Apap", 2, _order, _overflow] call COREFUNC(common,addItem);
    };

    if (g2040_gear_MEDICAL_SUPPLIES_UNPACK_FAILURE) exitWith {};
};
