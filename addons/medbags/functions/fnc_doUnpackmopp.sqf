#include "..\script_component.hpp"
/*

 * \g2040_gear_medical\supplies\functions\fn_doUnpackDrugKit.sqf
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
 * [player] call g2040_gear_medical_supplies_fnc_doUnpackDrugKit;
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
        playSound QGVAR(Medical_MedicKit_Open_1);
    } else {
        playSound3D ["z\g2040_gear\addons\medbags\data\sounds\medickit_open_1.ogg", _unit];
    };

    g2040_gear_MEDICAL_SUPPLIES_UNPACK_SUCCESS = false;
    g2040_gear_MEDICAL_SUPPLIES_UNPACK_FAILURE = false;

    [
        2,
        [], 
        { g2040_gear_MEDICAL_SUPPLIES_UNPACK_SUCCESS = true; }, 
        { g2040_gear_MEDICAL_SUPPLIES_UNPACK_FAILURE = true; },
        "Unpack MOPP Bag....",
        {true},
        ["isNotInside", "isNotSitting", "isNotSwimming"]
    ] call ACE_common_fnc_progressBar;

    waitUntil {if ((g2040_gear_MEDICAL_SUPPLIES_UNPACK_SUCCESS) || (g2040_gear_MEDICAL_SUPPLIES_UNPACK_FAILURE)) exitWith {true}; false};

    if (g2040_gear_MEDICAL_SUPPLIES_UNPACK_SUCCESS) exitWith {

        _unit removeItem "g2040_gear_medbags_mopp";

        private _order = [3,2,1];
        private _overflow = true;

        [_unit, "JCA_U_NBCD_Suit_01_olive_F", 1, _order, _overflow] call COREFUNC(common,addItem);
        sleep 0.3;
        [_unit, "JCA_G_AirPurifyingRespirator_03_black_clear_F", 1, _order, _overflow] call COREFUNC(common,addItem);
        sleep 0.3;
        [_unit, "ACE_adenosine", 4, _order, _overflow] call COREFUNC(common,addItem);
        sleep 0.3;
    };
};
