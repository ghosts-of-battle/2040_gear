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

params ["_unit", "_target"];

private _order = [1, 2, 3];
private _overflow = true;

_target removeItem "g2040_gear_medbags_FirstAid";

[_unit, "g2040_gear_medbags_FirstAid", 1, _order, _overflow] call COREFUNC(common,addItem);
