#pragma once
#include "CoreMinimal.h"
#include "Animation/AnimInstance.h"
#include "GameplayTagContainer.h"
#include "MIAAnimFishingFloatBase.generated.h"

UCLASS(Blueprintable, NonTransient)
class MADEINABYSS_API UMIAAnimFishingFloatBase : public UAnimInstance {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FGameplayTag Tag;
    
    UMIAAnimFishingFloatBase();

};

