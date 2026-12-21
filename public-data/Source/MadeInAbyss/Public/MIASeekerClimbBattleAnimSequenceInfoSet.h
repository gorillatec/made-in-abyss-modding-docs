#pragma once
#include "CoreMinimal.h"
#include "Engine/DataAsset.h"
#include "GameplayTagContainer.h"
#include "MIASeekerClimbBattleAnimSequenceInfo.h"
#include "MIASeekerClimbBattleAnimSequenceInfoSet.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIASeekerClimbBattleAnimSequenceInfoSet : public UDataAsset {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<FGameplayTag, FMIASeekerClimbBattleAnimSequenceInfo> Infos;
    
    UMIASeekerClimbBattleAnimSequenceInfoSet();

};

