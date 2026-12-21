#pragma once
#include "CoreMinimal.h"
#include "Engine/DataAsset.h"
#include "GameplayTagContainer.h"
#include "MIAFacialPresetData.h"
#include "MIAFacialPresetDataSet.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAFacialPresetDataSet : public UDataAsset {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<FGameplayTag, FMIAFacialPresetData> Presets;
    
    UMIAFacialPresetDataSet();

};

