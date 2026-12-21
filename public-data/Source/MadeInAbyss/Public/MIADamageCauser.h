#pragma once
#include "CoreMinimal.h"
#include "GameFramework/Actor.h"
#include "AttackResult.h"
#include "EMIADamageReactStrengthType.h"
#include "EWeaponKind.h"
#include "MIADamageType.h"
#include "MIADamageCauser.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API AMIADamageCauser : public AActor {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    AActor* Causer;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIADamageType DamageType;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FAttackResult AttackResult;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EMIADamageReactStrengthType OverwriteDamageReactStrengthType;
    
    AMIADamageCauser(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetDamageValue() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    EWeaponKind GetCauserWeaponKind() const;
    
};

