using UnrealBuildTool;

public class MadeInAbyss_SDKEditorTarget : TargetRules {
    public MadeInAbyss_SDKEditorTarget(TargetInfo Target) : base(Target) {
        Type = TargetType.Editor;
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
