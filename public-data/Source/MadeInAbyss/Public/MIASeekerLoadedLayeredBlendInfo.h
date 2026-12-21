#pragma once
#include "CoreMinimal.h"
#include "GameplayTagContainer.h"
#include "MIASeekerLoadedLayeredBlend.h"
#include "MIASeekerLoadedLayeredBlendInfo.generated.h"

USTRUCT(BlueprintType)
struct FMIASeekerLoadedLayeredBlendInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    TMap<FGameplayTag, FMIASeekerLoadedLayeredBlend> LoadedLayeredBlend;
    
    MADEINABYSS_API FMIASeekerLoadedLayeredBlendInfo();
};

