#pragma once
#include "CoreMinimal.h"
#include "Kismet/BlueprintFunctionLibrary.h"
#include "AttackResult.h"
#include "MIADamageType.h"
#include "Templates/SubclassOf.h"
#include "MIABattleFunctionLibrary.generated.h"

class AActor;
class AMIAEnemyBase;
class AMIAProjectileBase;
class UDamageType;
class UPrimitiveComponent;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIABattleFunctionLibrary : public UBlueprintFunctionLibrary {
    GENERATED_BODY()
public:
    UMIABattleFunctionLibrary();

    UFUNCTION(BlueprintCallable, BlueprintPure)
    static AActor* GetOwnerCauserFromDamageCauser(const AActor* DamageCauser);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static FMIADamageType GetDamageTypeFromAttackResult(const FAttackResult& AttackResult, const TSubclassOf<UDamageType> ExtraDamageTypeClass);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static TSubclassOf<UDamageType> GetDamageTypeClassFromAttackResult(const FAttackResult& AttackResult);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static float CalcDamageFromEnemy(const AMIAEnemyBase* Attacker, const AActor* DamagedActor);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static void CalcAttackResultFromProjectile(FAttackResult& AttackResult, const AMIAProjectileBase* Projectile, const AActor* DamagedActor, const UPrimitiveComponent* Collision, const float OffensiveScale);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static void CalcAttackResultFromMeleeWeapon(FAttackResult& AttackResult, const AActor* Attacker, const AActor* Target, const UPrimitiveComponent* Collision);
    
};

