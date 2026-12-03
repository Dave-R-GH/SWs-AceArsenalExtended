private _preInit = preprocessFileLineNumbers "\WBK_KitMenu\XEN_PreInit.sqf";
private _postInit = preprocessFileLineNumbers "\WBK_KitMenu\XEH_postInit.sqf";
private _replaceOnce = {
    params ["_source", "_old", "_new"];
    private _index = _source find _old;
    if (_index < 0) exitWith {""};
    private _rest = _source select [_index + count _old];
    if ((_rest find _old) >= 0) exitWith {""};
    (_source select [0, _index]) + _new + _rest
};

private _pre = [_preInit, "player setUnitLoadout _kit;", "[player, _kit] call SW_WBK_ACEAX_applyKit;"] call _replaceOnce;
_pre = [_pre, "_this setUnitLoadout (_this getVariable ""WBK_AssignedKit"");", "_this call SW_WBK_ACEAX_restoreKit;"] call _replaceOnce;
_pre = [_pre, "copyToClipboard str getUnitLoadout _target;", "copyToClipboard str ([_target, false] call aceax_gearinfo_fnc_getUnitLoadout);"] call _replaceOnce;

private _post = [_postInit, "player setVariable [""WBK_AssignedKit"",getUnitLoadout player];", "player setVariable [""WBK_AssignedKit"", [player, false] call aceax_gearinfo_fnc_getUnitLoadout];"] call _replaceOnce;
_post = [_post, "copyToClipboard str getUnitLoadout player;", "private _target = missionNamespace getVariable ['ace_arsenal_center', player]; if (isNull _target) then {_target = player}; copyToClipboard str ([_target, false] call aceax_gearinfo_fnc_getUnitLoadout);"] call _replaceOnce;

if (_pre isEqualTo "" || {_post isEqualTo ""}) exitWith {
    diag_log "[SW WBK ACEAX] Unrecognised WBK scripts. Using the original WBK handlers.";
    SW_WBK_ACEAX_postInit = compile _postInit;
    call compile _preInit;
};

SW_WBK_ACEAX_applyKit = {
    params ["_unit", "_kit"];
    switch (count _kit) do {
        case 10: {
            _unit setUnitLoadout _kit;
            [_unit, [], false] call aceax_gearinfo_fnc_setTextureOptions;
        };
        case 11: {
            [_unit, _kit, false] call aceax_gearinfo_fnc_setUnitLoadout;
        };
        default {
            diag_log format ["[SW WBK ACEAX] Invalid kit length %1.", count _kit];
        };
    };
};

SW_WBK_ACEAX_saveKitOnClose = {
    if (!hasInterface || {isNull player} || {!local player}) exitWith {};
    if !(missionNamespace getVariable ["WBK_KitSystem_PlayerTookKit", false]) exitWith {};
    // WBK's camera script immediately saves the vanilla array when the dialog closes.
    // Keep a matching extended snapshot so its respawn handler can restore both parts.
    SW_WBK_ACEAX_savedKit = [player, false] call aceax_gearinfo_fnc_getUnitLoadout;
};

SW_WBK_ACEAX_restoreKit = {
    private _kit = _this getVariable ["WBK_AssignedKit", []];
    if (count _kit == 10 && {isPlayer _this} && {local _this}) then {
        private _extended = missionNamespace getVariable ["SW_WBK_ACEAX_savedKit", []];
        if (count _extended == 11 && {(_extended select [0, 10]) isEqualTo _kit}) then {
            _kit = _extended;
        };
    };
    [_this, _kit] call SW_WBK_ACEAX_applyKit;
};

SW_WBK_ACEAX_postInit = compile _post;
call compile _pre;
