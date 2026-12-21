#pragma once
#include "CoreMinimal.h"
#include "MIAAIBlackboard.h"
#include "MIAFishControllerBase.generated.h"

class AMIAFishBase;

UCLASS(Blueprintable)
class MADEINABYSS_API AMIAFishControllerBase : public AMIAAIBlackboard {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    AMIAFishBase* OwnerPawn;
    
    AMIAFishControllerBase(const FObjectInitializer& ObjectInitializer);

};

