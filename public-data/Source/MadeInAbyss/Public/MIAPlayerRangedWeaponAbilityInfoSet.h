#pragma once
#include "CoreMinimal.h"
#include "Engine/DataAsset.h"
#include "GameplayTagContainer.h"
#include "MIAPlayerRangedWeaponAbilityInfo.h"
#include "MIAPlayerRangedWeaponAbilityInfoSet.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAPlayerRangedWeaponAbilityInfoSet : public UDataAsset {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<FGameplayTag, FMIAPlayerRangedWeaponAbilityInfo> Infos;
    
    UMIAPlayerRangedWeaponAbilityInfoSet();

};

