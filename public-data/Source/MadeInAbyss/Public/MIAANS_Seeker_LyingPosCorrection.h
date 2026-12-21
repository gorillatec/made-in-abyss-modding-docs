#pragma once
#include "CoreMinimal.h"
#include "Animation/AnimNotifies/AnimNotifyState.h"
#include "EMIAANS_LyingPosCorrection_UpdateAttitudeMode.h"
#include "MIAANS_Seeker_LyingPosCorrection.generated.h"

UCLASS(Blueprintable, CollapseCategories, EditInlineNew)
class MADEINABYSS_API UMIAANS_Seeker_LyingPosCorrection : public UAnimNotifyState {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EMIAANS_LyingPosCorrection_UpdateAttitudeMode UpdateAttitudeMode;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float AttitudeBlendIn;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float AttitudeBlendOut;
    
    UMIAANS_Seeker_LyingPosCorrection();

};

