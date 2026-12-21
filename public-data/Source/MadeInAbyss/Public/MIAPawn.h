#pragma once
#include "CoreMinimal.h"
#include "GameFramework/Pawn.h"
#include "MIAPawn.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API AMIAPawn : public APawn {
    GENERATED_BODY()
public:
    AMIAPawn(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnPostInitializeComponents();
    
};

