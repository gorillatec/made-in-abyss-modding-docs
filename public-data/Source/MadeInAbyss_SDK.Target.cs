using UnrealBuildTool;

public class MadeInAbyss_SDKTarget : TargetRules {
    public MadeInAbyss_SDKTarget(TargetInfo Target) : base(Target) {
        Type = TargetType.Game;
        DefaultBuildSettings = BuildSettingsVersion.V2;
        ExtraModuleNames.AddRange(new string[] {
            "MadeInAbyss",
            "MIAAlt",
            "USoundPlugin",
            "LoadingScreen",
            "AngelscriptCode",
            "CascadeExtensionPlugin",
        });
    }
}
