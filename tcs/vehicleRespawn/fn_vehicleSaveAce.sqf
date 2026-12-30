/*
	File:
		fn_vehicleSaveAce.sqf
	
	Author:
		Written with Claude (Claude Opus 5.6)

	Description:
		Saves the ACE refuel, repair, rearm and cargo settings of a vehicle so they
		can be applied again on respawn. Must be spawned, as it waits for ACE.

	Parameters:
		0 : OBJECT
				- Vehicle to save the settings from.
		1 : HASHMAP
				- Hashmap the settings are written to.
	
	Example:
		[_vehicle, _aceSettings] spawn TCS_fnc_vehicleSaveAce;
*/
if (!isServer) exitWith {};
params [
	["_vehicle", objNull, [objNull]],
	["_aceSettings", createHashMap, [createHashMap]]
];

if !(isClass (configFile >> "CfgPatches" >> "ace_common")) exitWith {};

// ACE queues makeSource calls made in init fields until its settings are ready, so the values can't be read before that.
waitUntil {
	sleep 0.5;
	time > 0 && {missionNamespace getVariable ["ace_common_settingsInitFinished", false]}
};
// ACE loads the spare wheels and tracks shortly after its settings are ready.
sleep 1;
if (!alive _vehicle) exitWith {};

if (!isNil "ace_refuel_fnc_getCapacity") then {
	// Capacity is -1 when the vehicle is not a fuel source and -10 when its fuel is infinite.
	_aceSettings set ["fuelCapacity", [_vehicle] call ace_refuel_fnc_getCapacity];
	_aceSettings set ["fuelAmount", [_vehicle] call ace_refuel_fnc_getFuel];

	private _fuelHooks = _vehicle getVariable "ace_refuel_hooks";
	if (!isNil "_fuelHooks") then {
		_aceSettings set ["fuelHooks", _fuelHooks];
	};
};

// Only set when it was changed from the default of the vehicle class.
private _isRepairVehicle = _vehicle getVariable "ACE_isRepairVehicle";
if (!isNil "_isRepairVehicle") then {
	_aceSettings set ["isRepairVehicle", _isRepairVehicle];
};

// Read directly, ace_rearm_fnc_getSupplyCount only works with the "Limited" ammo supply setting.
private _rearmSupply = _vehicle getVariable "ace_rearm_currentSupply";
if (!isNil "_rearmSupply") then {
	_aceSettings set ["rearmSupply", _rearmSupply];
	_aceSettings set ["isRearmSource", _vehicle getVariable ["ace_rearm_isSupplyVehicle", false]];
};

if (!isNil "ace_cargo_fnc_getCargoSpaceLeft") then {
	// ACE only stores the space left, so add the size of the loaded items to get the total.
	private _cargoSpace = [_vehicle] call ace_cargo_fnc_getCargoSpaceLeft;
	private _cargoItems = [];
	{
		_cargoSpace = _cargoSpace + (([_x] call ace_cargo_fnc_getSizeItem) max 0);
		// Spare wheels and tracks are class names, other cargo can be objects.
		_cargoItems pushBack (if (_x isEqualType "") then {_x} else {typeOf _x});
	} forEach (_vehicle getVariable ["ace_cargo_loaded", []]);

	_aceSettings set ["cargoSpace", _cargoSpace];
	_aceSettings set ["cargoItems", _cargoItems];
};
