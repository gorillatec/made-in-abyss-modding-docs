#pragma once
#include "CoreMinimal.h"
#include "GameplayTagContainer.h"
#include "MIAGA_PlayerBase.h"
#include "MIAGA_Player_ClimbAttackBase.generated.h"

class UAnimMontage;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGA_Player_ClimbAttackBase : public UMIAGA_PlayerBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FGameplayTag AttackTag;
    
    UMIAGA_Player_ClimbAttackBase();

protected:
    UFUNCTION(BlueprintCallable)
    void OnWeaponBroken();
    
public:
    UFUNCTION(BlueprintCallable, BlueprintPure)
    UAnimMontage* GetMontage() const;

public:
    bool bClimbWeaponBroken = false;
};

