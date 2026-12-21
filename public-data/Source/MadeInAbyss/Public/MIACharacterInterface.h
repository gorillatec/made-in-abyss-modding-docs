#pragma once
#include "CoreMinimal.h"
#include "UObject/Interface.h"
#include "Engine/EngineTypes.h"
#include "GameplayTagContainer.h"
#include "GameplayTagContainer.h"
#include "MIACharacterInterface.generated.h"

class AActor;
class UMIABloodyExpressionComponent;
class UMIACharacterStatus;
class UMIAFacialManagerComponent;
class UMIAGameplayAbility;
class UMIAModularCharacterComponent;
class UUSoundVowelComponent;

UINTERFACE(Blueprintable, MinimalAPI)
class UMIACharacterInterface : public UInterface {
    GENERATED_BODY()
};

class IMIACharacterInterface : public IInterface {
    GENERATED_BODY()
public:
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void ResetCapsuleCollision();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool OnHit(AActor* DamagedActor, const FGameplayTag& AttackTag, const FHitResult& HitResult, AActor* DamageCauser, const float ActualDamage);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool IsOnceOverlap() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool IsMoving() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool IsInAir() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool IsIdle() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool IsBusy() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    UUSoundVowelComponent* GetUSoundVowelComponent() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    UMIAModularCharacterComponent* GetModularCharacterComponent() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    UMIAFacialManagerComponent* GetFacialManagerComponent() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    UMIAGameplayAbility* GetCurrentAbility(const FGameplayTag Tag);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    UMIACharacterStatus* GetCharacterStatus() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    UMIABloodyExpressionComponent* GetBloodyExpressionComponent() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void EventRespawn();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool CanMotionCancelNow() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void CancelAbility(const FGameplayTag Tag);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void CancelAbilities(const FGameplayTagContainer Tags);
    
};

