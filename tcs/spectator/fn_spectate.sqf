/**
	Description:
		Starts the ACE Spectator based on the mission settings.
		Refactored with help from Claude Opus 5.6.

	Parameters:
		None
	
	Returns:
		None
*/

private _allSides = [west, east, independent, civilian];
private _allCameraModes = [0, 1, 2];
private _spectatableSides = [TCS_var_spectator_side, _allSides] select TCS_var_spectatorAllowOtherPlayerSides;

// ACE applies the additions after the removals, so removing everything leaves only what is configured.
// Set the restrictions before opening the spectator so it never starts with the wrong sides or camera mode.
// (Comment written by Claude Opus 5.6)
[_spectatableSides, _allSides] call ace_spectator_fnc_updateSides;
[TCS_var_cameraModesEnabled, _allCameraModes] call ace_spectator_fnc_updateCameraModes;

[true] call ace_spectator_fnc_setSpectator;
