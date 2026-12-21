#pragma once
#include "CoreMinimal.h"
#include "Engine/LevelScriptActor.h"
#include "MIAGameoverLevelUnique.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API AMIAGameoverLevelUnique : public ALevelScriptActor {
    GENERATED_BODY()
public:
    AMIAGameoverLevelUnique(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void GimmickDeath(int32 ID);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void EnemyDeath(int32 ID);
    
};

