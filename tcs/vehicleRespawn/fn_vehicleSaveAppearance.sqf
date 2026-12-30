/*
	File:
		fn_vehicleSaveAppearance.sqf
	
	Author:
		Written with Claude (Claude Opus 5.6)

	Description:
		Saves the textures, materials and license plate a vehicle is showing so they
		can be applied again on respawn. This covers custom textures and the Global
		Mobilization markings (insignia, tactical signs, numbers and license plates),
		which BIS_fnc_getVehicleCustomization doesn't return.
		Must be spawned, as it waits for the markings to be applied.

	Parameters:
		0 : OBJECT
				- Vehicle to save the appearance from.
		1 : HASHMAP
				- Hashmap the appearance is written to.
	
	Example:
		[_vehicle, _appearance] spawn TCS_fnc_vehicleSaveAppearance;
*/
if (!isServer) exitWith {};
params [
	["_vehicle", objNull, [objNull]],
	["_appearance", createHashMap, [createHashMap]]
];

// Global Mobilization applies its markings shortly after the vehicle is created.
waitUntil {
	sleep 0.5;
	time > 0
};
sleep 2;
if (!alive _vehicle) exitWith {};

_appearance set ["textures", getObjectTextures _vehicle];
_appearance set ["materials", getObjectMaterials _vehicle];
_appearance set ["plateNumber", getPlateNumber _vehicle];
