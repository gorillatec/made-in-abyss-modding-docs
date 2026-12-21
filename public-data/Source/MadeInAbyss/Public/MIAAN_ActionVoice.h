#pragma once
#include "CoreMinimal.h"
#include "Animation/AnimNotifies/AnimNotify.h"
#include "MIAAN_ActionVoice.generated.h"

UCLASS(Blueprintable, CollapseCategories)
class MADEINABYSS_API UMIAAN_ActionVoice : public UAnimNotify {
    GENERATED_BODY()
public:
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 Index;
    
public:
    UMIAAN_ActionVoice();

};

