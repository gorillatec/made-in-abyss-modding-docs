#pragma once
#include "CoreMinimal.h"
#include "GameplayTagContainer.h"
#include "MIAPlayerRangedWeaponAbilityInfo.generated.h"

USTRUCT(BlueprintType)
struct FMIAPlayerRangedWeaponAbilityInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FGameplayTag AimingAbilityTag;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FGameplayTag ReloadAbilityTag;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FGameplayTag CancelAbilityTag;
    
    MADEINABYSS_API FMIAPlayerRangedWeaponAbilityInfo();
};

