#pragma once
#include "CoreMinimal.h"
#include "MIAGA_Player_UseItemBase.h"
#include "MIAGA_Player_ReactiveHeal.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGA_Player_ReactiveHeal : public UMIAGA_Player_UseItemBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float ReactiveHealThreshold;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float ReactiveHealValue;
    
    UMIAGA_Player_ReactiveHeal();

};

