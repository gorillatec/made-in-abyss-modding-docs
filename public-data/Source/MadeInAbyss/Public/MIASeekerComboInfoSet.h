#pragma once
#include "CoreMinimal.h"
#include "Engine/DataAsset.h"
#include "GameplayTagContainer.h"
#include "MIASeekerComboInfo.h"
#include "MIASeekerComboInfoSet.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIASeekerComboInfoSet : public UDataAsset {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<FGameplayTag, FMIASeekerComboInfo> Infos;
    
    UMIASeekerComboInfoSet();

};

