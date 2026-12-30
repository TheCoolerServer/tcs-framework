/**
	Description:
		Event handler for the onPlayerRespawn of the TCS_OneLife respawn template.
*/

[false] call ace_spectator_fnc_setSpectator; // Changed from the vanilla spectator to ACE with help from Claude Opus 5.6

[] spawn TCS_fnc_initPlayerRadios;

TCS_var_mapClickTeleport_Rejoin = true;

[false] call TCS_fnc_mapClickTeleportAction;

if (CBA_missionTime > TCS_var_allowVoluntarySpectatorAfter) then {
	[TCS_var_spectatorOptionTimeout] call TCS_fnc_addSpectateAction;
};