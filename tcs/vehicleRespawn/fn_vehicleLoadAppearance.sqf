/*
	File:
		fn_vehicleLoadAppearance.sqf
	
	Author:
		Written with Claude (Claude Opus 5.6)

	Description:
		Applies the appearance saved by TCS_fnc_vehicleSaveAppearance to a vehicle.
		Call it a moment after the vehicle was created, otherwise Global Mobilization
		overwrites the markings with random ones.

	Parameters:
		0 : OBJECT
				- Vehicle to apply the appearance to.
		1 : HASHMAP
				- Appearance saved by TCS_fnc_vehicleSaveAppearance.
	
	Example:
		[_newVehicle, _appearance] call TCS_fnc_vehicleLoadAppearance;
*/
if (!isServer) exitWith {};
params [
	["_vehicle", objNull, [objNull]],
	["_appearance", createHashMap, [createHashMap]]
];

if (!("textures" in _appearance) || {!alive _vehicle}) exitWith {};

// Materials go first, as setting one can reset how the texture is shown.
private _currentMaterials = getObjectMaterials _vehicle;
{
	if (_x != (_currentMaterials param [_forEachIndex, ""])) then {
		_vehicle setObjectMaterialGlobal [_forEachIndex, _x];
	};
} forEach (_appearance get "materials");

// An empty texture hides a marking, so it also has to be applied when the new vehicle has one there.
private _currentTextures = getObjectTextures _vehicle;
{
	if (_x != "" || {(_currentTextures param [_forEachIndex, ""]) != ""}) then {
		_vehicle setObjectTextureGlobal [_forEachIndex, _x];
	};
} forEach (_appearance get "textures");

private _plateNumber = _appearance get "plateNumber";
if (_plateNumber != "") then {
	_vehicle setPlateNumber _plateNumber;
};
