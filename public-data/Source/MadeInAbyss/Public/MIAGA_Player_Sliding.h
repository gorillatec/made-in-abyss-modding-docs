#pragma once
#include "CoreMinimal.h"
#include "MIAGA_PlayerBase.h"
#include "MIAGA_Player_Sliding.generated.h"

class UAnimMontage;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGA_Player_Sliding : public UMIAGA_PlayerBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* StartMontage;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* EndMontage;
    
    UMIAGA_Player_Sliding();

};

