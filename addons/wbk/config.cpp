class CfgPatches
{
    class SW_WBK_ACEAX
    {
        name = "Stone's Works - WBK Kit Menu ACEAX Patch";
        author = "Stoneworth";
        requiredVersion = 2.14;
        skipWhenMissingDependencies = 1;
        requiredAddons[] = {"WBK_KitArsenal", "aceax_gearinfo", "aceax_arsenal"};
        units[] = {};
        weapons[] = {};
        version = 1.0;
        versionStr = "1.0.0";
    };
};

class Extended_PreInit_EventHandlers
{
    class WBK_Project_KitMenu_PreInit
    {
        init = "call compile preprocessFileLineNumbers '\z\aceax\addons\wbk\preInit.sqf'";
    };
};

class Extended_PostInit_EventHandlers
{
    class WBK_Project_KitMenu_PostInit
    {
        init = "call (missionNamespace getVariable ['SW_WBK_ACEAX_postInit', {}])";
    };
};

class WBK_KITArsenalAlike
{
    onUnload = "call (missionNamespace getVariable ['SW_WBK_ACEAX_saveKitOnClose', {}])";
};
