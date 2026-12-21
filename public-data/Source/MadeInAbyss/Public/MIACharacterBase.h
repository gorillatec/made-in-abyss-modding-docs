#pragma once
#include "CoreMinimal.h"
// Vector is supplied by CoreMinimal.h
#include "GameFramework/Character.h"
#include "Engine/EngineTypes.h"
#include "Engine/EngineTypes.h"
#include "Engine/EngineTypes.h"
#include "AbilitySystemInterface.h"
#include "GameplayTagContainer.h"
#include "GameplayTagAssetInterface.h"
#include "GameplayTagContainer.h"
#include "EMIACustomMovementMode.h"
#include "EMIAErrorCodeEnum.h"
#include "EMIASignificanceLevel.h"
#include "ETrapType.h"
#include "MIACharacterInterface.h"
#include "MIACharacterStateDelegateDelegate.h"
#include "MIACharacterTagNotifyBeginDelegateDelegate.h"
#include "MIACharacterTagNotifyEndDelegateDelegate.h"
#include "MIACharacterTagNotifyTickDelegateDelegate.h"
#include "MIAEventInterface.h"
#include "MIAExecAbilityArgument.h"
#include "MIAGameplayTagsNotify.h"
#include "MIASignificanceManageable.h"
#include "MIATargetedInterface.h"
#include "Templates/SubclassOf.h"
#include "MIACharacterBase.generated.h"

class AActor;
class AMIACharacterBase;
class UFootIKComponent;
class UGameplayAbility;
class UGameplayEffect;
class UMIAAbilitySystemComponent;
class UMIAActionVoiceComponent;
class UMIAAnimInstanceBase;
class UMIAAttributeSet;
class UMIAGameplayAbility;
class UMIAGameplayAbilitySet;

UCLASS(Blueprintable)
class MADEINABYSS_API AMIACharacterBase : public ACharacter, public IAbilitySystemInterface, public IGameplayTagAssetInterface, public IMIAGameplayTagsNotify, public IMIACharacterInterface, public IMIATargetedInterface, public IMIASignificanceManageable, public IMIAEventInterface {
    GENERATED_BODY()
public:
    virtual UAbilitySystemComponent* GetAbilitySystemComponent() const override;
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UMIAAbilitySystemComponent* AbilitySystemComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIAGameplayAbilitySet* GameplayAbilitySet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<TSubclassOf<UGameplayEffect>> PassiveGameplayEffects;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UMIAAttributeSet* AttributeSet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 bAbilitiesInitialized;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UFootIKComponent* FootIKComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UMIAActionVoiceComponent* ActionVoiceComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIAAnimInstanceBase* RefAnimInstance;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 CharacterLevel;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    TSet<UMIAGameplayAbility*> CurrentAbilities;
    
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bIsDisabled;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bIsHided;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
    bool bDisableSoundNotify;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
    bool bDisableEffectNotify;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
    bool bDisableFacialNotify;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TWeakObjectPtr<AActor> LastDamageCauser;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float LookAtClampOutside;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float LookAtClampInside;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIACharacterStateDelegate OnStateStartDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIACharacterStateDelegate OnStateEndDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIACharacterTagNotifyBeginDelegate OnTagNotifyBeginDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIACharacterTagNotifyEndDelegate OnTagNotifyEndDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIACharacterTagNotifyTickDelegate OnTagNotifyTickDelegate;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bUseSignificance;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EMIASignificanceLevel DefaultSignificance;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float SignificanceDistance;
    
    AMIACharacterBase(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    bool TryActivateAbilityByTagWithArgument(FGameplayTag Tag, const FMIAExecAbilityArgument& args);
    
    UFUNCTION(BlueprintCallable)
    bool TryActivateAbilityByTag(FGameplayTag Tag);
    
    UFUNCTION(BlueprintCallable)
    void StartSpecificationMovementMode(TEnumAsByte<EMovementMode> Mode, EMIACustomMovementMode customMode, bool bCheatFlying);
    
    UFUNCTION(BlueprintCallable)
    void SetUseLookAt(bool bUseLookAt);
    
    UFUNCTION(BlueprintCallable)
    void SetTickInterval(float Interval);
    
    UFUNCTION(BlueprintCallable)
    void SetMaxAccel(bool bMaxAccel);
    
    UFUNCTION(BlueprintCallable)
    void SetLookAtTargetActor(AActor* Actor, bool bReset);
    
    UFUNCTION(BlueprintCallable)
    void SetLookAtClampForEyes(float Outside, float Inside);
    
    UFUNCTION(BlueprintCallable)
    virtual void SetHide(bool bHide);
    
    UFUNCTION(BlueprintCallable)
    virtual void SetHealth(float NewHealth);
    
    UFUNCTION(BlueprintCallable)
    void SetDisable(bool bDisable);
    
    UFUNCTION(BlueprintCallable)
    void SetCheatFlying(bool bCheatFlying);
    
    UFUNCTION(BlueprintCallable)
    bool SetCharacterLevel(int32 NewLevel);
    
    UFUNCTION(BlueprintCallable)
    void SetAnimInstanceClass(UClass* NewClass);
    
    UFUNCTION(BlueprintCallable)
    void ResetLookAtClampForEyes();
    
    UFUNCTION(BlueprintCallable)
    void ResetGameplayTag();
    
    UFUNCTION(BlueprintCallable)
    void RemoveGameplayTags(const FGameplayTagContainer& TagContainer);
    
    UFUNCTION(BlueprintCallable)
    void RemoveGameplayTag(FGameplayTag Tag);
    
    UFUNCTION(BlueprintCallable)
    void ReleaseTrap(ETrapType TrapType);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void OnReleaseTrap(ETrapType TrapType);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnMoveSpeedChanged(float deltaValue, const FGameplayTagContainer& EventTags);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnHiddenInGame(bool bNewHidden);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnHealthChanged(float deltaValue, const FGameplayTagContainer& EventTags);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnDamaged(float damageAmount, const FHitResult& HitInfo, const FGameplayTagContainer& damageTags, AMIACharacterBase* instigatorCharacter, AActor* DamageCauser);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool OnBindByTrap(ETrapType TrapType, float& BindTime);
    
    UFUNCTION(BlueprintCallable)
    void OnAbilityEnded(UGameplayAbility* Ability);
    
    UFUNCTION(BlueprintCallable)
    void OnAbilityActivated(UGameplayAbility* Ability);
    
    UFUNCTION(BlueprintCallable)
    void Knockback(const FVector KnockbackDir, float LaunchVelocity);
    
    UFUNCTION(BlueprintCallable)
    void JackUpLocations(TArray<FVector>& Locations, float jackUpHeight);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsTrapTarget(ETrapType TrapType) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsCheatFlying() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool HasGameplayTag(const FGameplayTag& Tag) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool HasAnyMatchingGameplayTags(const FGameplayTagContainer& TagContainer) const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent, BlueprintPure)
    FVector GetUnderLocation() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FVector GetShotTargetClosestLocation(const AActor* Shooter, const bool bWeak) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FVector GetRootMotionVelocity() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    void GetOwnedGameplayTags(FGameplayTagContainer& TagContainer) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetMoveSpeed() const;
    
    UFUNCTION(BlueprintCallable)
    float GetMovementSpeedScale();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    TEnumAsByte<EMovementMode> GetMovementMode() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    virtual float GetMaxHealth() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FVector GetJackUpLocation(const FVector& Location, float jackUpHeight) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    virtual bool GetIsDead() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    virtual float GetHealth() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    void GetChargeTargetLocations(TArray<FVector>& Locations, const bool bWeak) const;
    
    UFUNCTION(BlueprintCallable)
    FVector GetChargeTargetClosestLocation(const ACharacter* Character, TEnumAsByte<ECollisionChannel> TraceChannel, const bool bWeak);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetCharacterLevel() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    AMIACharacterBase* GetCDO();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetBindTimeByTrap(ETrapType TrapType) const;
    
    UFUNCTION(BlueprintCallable)
    AActor* FindIdealNearestTarget(const TArray<AActor*>& InActors, const float FOVDegree, const float BonusDist);
    
    UFUNCTION(BlueprintCallable)
    void EndSpecificationMovementMode(TEnumAsByte<EMovementMode> forceMode);
    
    UFUNCTION(BlueprintCallable)
    void EnableFootIK(bool bEnable);
    
    UFUNCTION(BlueprintCallable)
    void EnableCollisionForWorldCollision(bool bEnable);
    
    UFUNCTION(BlueprintCallable, BlueprintPure=false)
    void DumpGameplayTags(bool bIsDisplay) const;
    
    UFUNCTION(BlueprintCallable)
    void DisableFootIK(bool bDisable);
    
    UFUNCTION(BlueprintCallable)
    void DisableCollisionForWorldCollision(bool bDisable);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool CanActivateAbilityByTag(FGameplayTag Tag) const;
    
    UFUNCTION(BlueprintCallable)
    void Call_OnStateStart(FGameplayTagContainer inTags, FGameplayTagContainer addedTags);
    
    UFUNCTION(BlueprintCallable)
    void Call_OnStateEnd(FGameplayTagContainer inTags, FGameplayTagContainer removedTags);
    
    UFUNCTION(BlueprintCallable)
    void BranchHasAnyMatchingGameplayTags(EMIAErrorCodeEnum& OutPin, const FGameplayTagContainer TagContainer);
    
    UFUNCTION(BlueprintCallable)
    bool BindByTrap(ETrapType TrapType, float& BindTime);
    
    UFUNCTION(BlueprintCallable)
    void AddGameplayTags(const FGameplayTagContainer& TagContainer);
    
    UFUNCTION(BlueprintCallable)
    void AddGameplayTag(FGameplayTag Tag);
    

    UFUNCTION(BlueprintCallable)
    bool HasMatchingGameplayTag(FGameplayTag TagToCheck) const override;
    
    UFUNCTION(BlueprintCallable)
    bool HasAllMatchingGameplayTags(const FGameplayTagContainer& TagContainer) const override;

private:
    // The native character keeps its own tags in addition to the ability system's tags.
    FGameplayTagContainer CharacterTags;
    float SavedTickInterval = 0.f;

public:
    virtual void SetActorHiddenInGame(bool bNewHidden) override;

private:
    friend class AMIAGameModeBase;
};

