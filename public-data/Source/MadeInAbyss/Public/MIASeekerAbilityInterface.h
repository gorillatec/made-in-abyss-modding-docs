#pragma once
#include "CoreMinimal.h"
#include "UObject/Interface.h"
// Vector is supplied by CoreMinimal.h
#include "EMIADamageReactType.h"
#include "MIASeekerAbilityInterface.generated.h"

class AActor;
class UMIADamageTypeBase;
class UPrimitiveComponent;

UINTERFACE(Blueprintable, MinimalAPI)
class UMIASeekerAbilityInterface : public UInterface {
    GENERATED_BODY()
};

class IMIASeekerAbilityInterface : public IInterface {
    GENERATED_BODY()
public:
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void OnPostTakeDamage(float Damage, FVector HitLocation, UPrimitiveComponent* FHitComponent, const UMIADamageTypeBase* DamageType, AActor* DamageCauser, EMIADamageReactType reactType);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void OnDied();
    
};

