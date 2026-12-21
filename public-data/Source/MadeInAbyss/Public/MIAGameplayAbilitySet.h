#pragma once
#include "CoreMinimal.h"
#include "Engine/DataAsset.h"
#include "GameplayTagContainer.h"
#include "MIAGameplayAbilityBindInfo.h"
#include "MIAGameplayAbilitySet.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGameplayAbilitySet : public UDataAsset {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<FGameplayTag, FMIAGameplayAbilityBindInfo> Abilities;
    
    UMIAGameplayAbilitySet();

    UFUNCTION(BlueprintCallable)
    void Sort();
    
};

