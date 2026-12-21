#pragma once
#include "CoreMinimal.h"
#include "Engine/LevelScriptActor.h"
#include "MIAGameoverLevelCommon.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API AMIAGameoverLevelCommon : public ALevelScriptActor {
    GENERATED_BODY()
public:
    AMIAGameoverLevelCommon(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void UnknownDeath();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void PhysiologyDeath();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void FallingDeath();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void CurseDeath();
    
};

