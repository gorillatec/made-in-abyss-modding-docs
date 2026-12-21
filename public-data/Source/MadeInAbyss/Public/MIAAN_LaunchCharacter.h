#pragma once
#include "CoreMinimal.h"
// Vector is supplied by CoreMinimal.h
#include "Animation/AnimNotifies/AnimNotify.h"
#include "MIAAN_LaunchCharacter.generated.h"

UCLASS(Blueprintable, CollapseCategories)
class MADEINABYSS_API UMIAAN_LaunchCharacter : public UAnimNotify {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FVector LaunchDirectionLS;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float LaunchPower;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bXYOverride;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bZOverride;
    
    UMIAAN_LaunchCharacter();

};

