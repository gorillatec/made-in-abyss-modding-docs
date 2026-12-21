#pragma once
#include "CoreMinimal.h"
#include "Engine/EngineTypes.h"
#include "GameplayTagContainer.h"
#include "AttackResult.h"
#include "EMIAComboAttackType.h"
#include "MIAHoldingItemBase.h"
#include "MIAHoldingItem_MeleeWeaponBase.generated.h"

class AActor;
class UParticleSystem;
class USphereComponent;

UCLASS(Blueprintable)
class MADEINABYSS_API AMIAHoldingItem_MeleeWeaponBase : public AMIAHoldingItemBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UParticleSystem* HitParticleTemplate;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UParticleSystem* CriticalHitParticleTemplate;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UParticleSystem* BlockedParticleTemplate;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bIsAttacking;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FGameplayTag AttackTag;
    
    UPROPERTY(EditAnywhere, meta=(AllowPrivateAccess=true))
    int64 AttackNotifyId;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    USphereComponent* BoundingSphereComponent;
    
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<AActor*, FGameplayTag> HitActorHistory;
    
public:
    AMIAHoldingItem_MeleeWeaponBase(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    void OnComboStart(EMIAComboAttackType atkType);
    
    UFUNCTION(BlueprintCallable)
    void OnComboMotionPlayStart();
    
    UFUNCTION(BlueprintCallable)
    void OnComboMotionPlayEnd();
    
    UFUNCTION(BlueprintCallable)
    void OnComboEnd();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsInvincible(AActor* Target) const;
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnHit(AActor* inDamagedActor, const FGameplayTag& inAttackTag, const FHitResult& inHitResult, const FAttackResult& inAttackResult);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnEndAttack();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnComboStart(EMIAComboAttackType atkType);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnComboMotionPlayStart();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnComboMotionPlayEnd();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnComboEnd();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnBeginAttack();
    
};

