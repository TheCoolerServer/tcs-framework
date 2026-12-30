/*
	File:
		fn_vehicleLoadAce.sqf
	
	Author:
		Written with Claude (Claude Opus 5.6)

	Description:
		Applies the ACE settings saved by TCS_fnc_vehicleSaveAce to a vehicle.
		Must run in a scheduled environment, as it waits for the default ACE cargo.

	Parameters:
		0 : OBJECT
				- Vehicle to apply the settings to.
		1 : HASHMAP
				- Settings saved by TCS_fnc_vehicleSaveAce.
	
	Example:
		[_newVehicle, _aceSettings] call TCS_fnc_vehicleLoadAce;
*/
if (!isServer) exitWith {};
params [
	["_vehicle", objNull, [objNull]],
	["_aceSettings", createHashMap, [createHashMap]]
];

if ("fuelCapacity" in _aceSettings) then {
	private _sourceArguments = [_vehicle, _aceSettings get "fuelCapacity"];
	if ("fuelHooks" in _aceSettings) then {
		_sourceArguments pushBack (_aceSettings get "fuelHooks");
	};
	_sourceArguments call ace_refuel_fnc_makeSource;
	// The tank can hold more than it started with. Ignored by ACE if the fuel is infinite or disabled.
	[_vehicle, _aceSettings get "fuelAmount"] call ace_refuel_fnc_setFuel;
};

if ("isRepairVehicle" in _aceSettings) then {
	_vehicle setVariable ["ACE_isRepairVehicle", _aceSettings get "isRepairVehicle", true];
};

if ("rearmSupply" in _aceSettings) then {
	private _rearmSupply = _aceSettings get "rearmSupply";
	if ((_aceSettings get "isRearmSource") && {_rearmSupply >= 0}) then {
		[_vehicle, _rearmSupply] call ace_rearm_fnc_makeSource;
	} else {
		// Ammo trucks by config already have the actions, a negative supply disables them.
		_vehicle setVariable ["ace_rearm_currentSupply", _rearmSupply, true];
	};
};

if ("cargoSpace" in _aceSettings) then {
	// ACE adds the default spare wheels and tracks shortly after the vehicle is created.
	sleep 1;
	if (!alive _vehicle) exitWith {};

	// isNil runs the code unscheduled, so players can't change the cargo halfway through.
	isNil {
		[_vehicle, _aceSettings get "cargoSpace"] call ace_cargo_fnc_setSpace;

		// Replace the default cargo with the saved cargo, otherwise the spare parts would be doubled.
		{
			[_x, _vehicle] call ace_cargo_fnc_removeCargoItem;
		} forEach +(_vehicle getVariable ["ace_cargo_loaded", []]);
		{
			[_x, _vehicle, true] call ace_cargo_fnc_loadItem;
		} forEach (_aceSettings get "cargoItems");
	};
};
