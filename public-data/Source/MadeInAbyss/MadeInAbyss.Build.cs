using UnrealBuildTool;

public class MadeInAbyss : ModuleRules {
    public MadeInAbyss(ReadOnlyTargetRules Target) : base(Target) {
        PCHUsage = PCHUsageMode.UseExplicitOrSharedPCHs;
        bLegacyPublicIncludePaths = false;
        bUseUnity = true;
        ShadowVariableWarningLevel = WarningLevel.Warning;
        
        PublicDependencyModuleNames.AddRange(new string[] {
            "AIModule",
            "CableComponent",
            "CinematicCamera",
            "Core",
            "CoreUObject",
            "Engine",
            "GameplayAbilities",
            "GameplayTags",
            "GameplayTasks",
            "InputCore",
            "LoadingScreen",
            "MIAAlt",
            "MediaAssets",
            "NavigationSystem",
            "SlateCore",
            "UMG",
            "USoundPlugin",
        });
    }
}

