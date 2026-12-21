#pragma once
#include "CoreMinimal.h"
#include "MIAGA_PlayerBase.h"
#include "MIAGA_Player_AimReloadBase.generated.h"

class AMIAHoldingItem_RangedWeaponBase;
class UAnimMontage;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGA_Player_AimReloadBase : public UMIAGA_PlayerBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    AMIAHoldingItem_RangedWeaponBase* RefWeapon;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* NormalReloadMontage;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* AimingReloadMontage;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* PlayMontage;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bChangeBullet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 NewBulletId;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 PrevBulletId;
    
    UMIAGA_Player_AimReloadBase();

private:
    UFUNCTION(BlueprintCallable)
    void OnPlayMontageCompleted();
    
};

