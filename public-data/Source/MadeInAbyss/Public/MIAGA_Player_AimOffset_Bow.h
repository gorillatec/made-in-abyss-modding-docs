#pragma once
#include "CoreMinimal.h"
#include "MIAGA_Player_AimOffsetBase.h"
#include "MIAGA_Player_AimOffset_Bow.generated.h"

class UAnimMontage;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGA_Player_AimOffset_Bow : public UMIAGA_Player_AimOffsetBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 LoopCount_Before;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 LoopCount_After;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float RedrawWaitTime;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* IdleToAimMontage;
    
    UMIAGA_Player_AimOffset_Bow();

private:
    UFUNCTION(BlueprintCallable)
    void OnExpiredRedrawWaitTime();
    
};

