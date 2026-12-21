#pragma once
#include "CoreMinimal.h"
#include "Animation/AnimNotifies/AnimNotify.h"
#include "MIAAN_ForceFeedback.generated.h"

class UForceFeedbackEffect;

UCLASS(Blueprintable, CollapseCategories)
class MADEINABYSS_API UMIAAN_ForceFeedback : public UAnimNotify {
    GENERATED_BODY()
public:
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UForceFeedbackEffect* FFBE;
    
public:
    UMIAAN_ForceFeedback();

};

