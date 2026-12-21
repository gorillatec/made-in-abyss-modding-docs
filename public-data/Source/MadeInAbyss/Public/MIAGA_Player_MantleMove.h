#pragma once
#include "CoreMinimal.h"
#include "MIAGA_Player_ClimbBase.h"
#include "MIAGA_Player_MantleMove.generated.h"

class UAnimMontage;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGA_Player_MantleMove : public UMIAGA_Player_ClimbBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* Step50Montage;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* Step70Montage;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* Step100Montage;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* Play_SlotA_Montage;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* Play_SlotB_Montage;
    
    UMIAGA_Player_MantleMove();

private:
    UFUNCTION(BlueprintCallable)
    void Internal_OnTick(float deltaTime);
    
};

