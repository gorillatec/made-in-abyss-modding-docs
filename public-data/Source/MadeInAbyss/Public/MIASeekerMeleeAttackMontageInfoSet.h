#pragma once
#include "CoreMinimal.h"
#include "Engine/DataAsset.h"
#include "GameplayTagContainer.h"
#include "MIASeekerMeleeAttackMontageInfo.h"
#include "MIASeekerMeleeAttackMontageInfoSet.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIASeekerMeleeAttackMontageInfoSet : public UDataAsset {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<FGameplayTag, FMIASeekerMeleeAttackMontageInfo> Infos;
    
    UMIASeekerMeleeAttackMontageInfoSet();

};

