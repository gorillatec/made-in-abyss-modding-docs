#pragma once
#include "CoreMinimal.h"
#include "MIAGA_Player_AttackBase.h"
#include "MIAGA_Player_ChargeAttack.generated.h"

class UAnimMontage;
class UMIAAnimSeekerBase;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGA_Player_ChargeAttack : public UMIAGA_Player_AttackBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* ChargingMontage;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* FullChargedMontage;
    
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* CrntMontage;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIAAnimSeekerBase* RefAnimInst;
    
public:
    UMIAGA_Player_ChargeAttack();

    UFUNCTION(BlueprintCallable)
    void OnTick(float deltaTime);
    
};

