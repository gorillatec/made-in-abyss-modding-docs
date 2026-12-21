#pragma once
#include "CoreMinimal.h"
#include "Animation/AnimNotifies/AnimNotifyState.h"
#include "EMIAANS_LayeredBlendExecType.h"
#include "EMIASeekerLayeredBlendType.h"
#include "MIAANS_Seeker_LayeredBlend.generated.h"

UCLASS(Blueprintable, CollapseCategories, EditInlineNew)
class MADEINABYSS_API UMIAANS_Seeker_LayeredBlend : public UAnimNotifyState {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EMIASeekerLayeredBlendType LayeredBlendType;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EMIAANS_LayeredBlendExecType ExecType;
    
    UMIAANS_Seeker_LayeredBlend();

};

