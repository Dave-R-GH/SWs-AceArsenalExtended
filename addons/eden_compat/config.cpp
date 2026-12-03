class CfgPatches
{
    class SW_ACEAX_Eden_Patch
    {
        name = "ACEAX Eden Patch";
        requiredVersion = 2.14;
        requiredAddons[] = {"aceax_arsenal", "aceax_gearinfo", "cba_loadout"};
        units[] = {};
        weapons[] = {};
    };
};

class Extended_PreInit_EventHandlers
{
    class SW_ACEAX_Eden_Patch
    {
        init = "if (!is3DEN) exitWith {}; if (missionNamespace getVariable [""sw_aceax_eden_patch_registered"", false]) exitWith {}; [""CBA_loadoutGet"", { params [""_unit"", ""_loadout"", ""_extendedInfo""]; _extendedInfo set [""aceax_textureOptions"", [_unit, false] call aceax_gearinfo_fnc_getTextureOptions]; }] call CBA_fnc_addEventHandler; [""CBA_loadoutSet"", { params [""_unit"", ""_loadout"", ""_extendedInfo""]; private _textureOptions = _extendedInfo getOrDefault [""aceax_textureOptions"", []]; if (_textureOptions isNotEqualTo []) then { [_unit, _textureOptions, false] call aceax_gearinfo_fnc_setTextureOptions; }; }] call CBA_fnc_addEventHandler; missionNamespace setVariable [""sw_aceax_eden_patch_registered"", true]; diag_log ""[ACEAX Eden Patch] Registered Eden loadout save and restore handlers."";";
    };
};
