using UnrealBuildTool;

public class AngelscriptCode : ModuleRules {
    public AngelscriptCode(ReadOnlyTargetRules Target) : base(Target) {
        PCHUsage = PCHUsageMode.UseExplicitOrSharedPCHs;
        bLegacyPublicIncludePaths = false;
        bUseUnity = true;
        ShadowVariableWarningLevel = WarningLevel.Warning;
        
        PublicDependencyModuleNames.AddRange(new string[] {
            "AssetRegistry",
            "Core",
            "CoreUObject",
            "Engine",
            "InputCore",
            "Slate",
            "UMG",
        });
    }
}

