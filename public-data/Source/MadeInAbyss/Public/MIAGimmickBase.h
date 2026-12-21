#pragma once
#include "CoreMinimal.h"
// Rotator is supplied by CoreMinimal.h
// Vector is supplied by CoreMinimal.h
#include "GameFramework/Actor.h"
#include "GameplayTagContainer.h"
#include "GameplayTagAssetInterface.h"
#include "GameplayTagContainer.h"
#include "ButtonPartsInterface.h"
#include "EGimmickInput.h"
#include "EGimmickSignificanceLevel.h"
#include "EItemKind.h"
#include "EMappingPointType.h"
#include "MIAGimmickBase.generated.h"

class AMIAGimmickBase;
class UObject;

UCLASS(Blueprintable)
class MADEINABYSS_API AMIAGimmickBase : public AActor, public IGameplayTagAssetInterface, public IButtonPartsInterface {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 GimmickId;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bInteractable;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bUseActivate;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bUseAltAction;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bUseSpAction;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bAllowAutoDestroy;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bGimmickSerializable;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bGimmickMarkable;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EMappingPointType MappingPointType;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 GimmickIndex;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 LureItemID;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float InvitationTime;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FGameplayTagContainer IgnoreBusyCheckTags;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bUseSignificance;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EGimmickSignificanceLevel DefaultSignificance;
    
    AMIAGimmickBase(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void UpdateButtonHelp(bool bBusy, bool bHide);
    
    UFUNCTION(BlueprintCallable)
    void TurnActorToSelfWhileMoving(AActor* Actor, UObject* SelfObject, const FVector& MoveTo, float Time, float TurnRate);
    
    UFUNCTION(BlueprintCallable)
    void TurnActorToSelf(AActor* Actor, UObject* SelfObject, float Time, float TurnRate);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool Stop(AActor* Actor);
    
    UFUNCTION(BlueprintCallable)
    void SetHide(bool bHide);
    
    UFUNCTION(BlueprintCallable)
    void SetDisable(bool bDisable);
    
    UFUNCTION(BlueprintCallable)
    void SetBusy(bool bBusy);
    
    UFUNCTION(BlueprintCallable)
    void RemoveGameplayTags(const FGameplayTagContainer& TagContainer);
    
    UFUNCTION(BlueprintCallable)
    void RemoveGameplayTag(FGameplayTag Tag);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void OnTurnActor(AActor* Actor, const FRotator& FromRotation, const FRotator& ToRotation, float Time, float TurnRate);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void OnMoveActor(AActor* Actor, const FVector& FromLocation, const FVector& ToLocation, float Time);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnHiddenInGame(bool bNewHidden);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void OnChangeSignificance(EGimmickSignificanceLevel Significance);
    
    UFUNCTION(BlueprintCallable)
    void MoveActor(FVector& ToLocation, AActor* Actor, UObject* SelfObject, float Distance, float Time);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool IsInteractableNow(AActor* Actor, EGimmickInput gimmickInput);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent, BlueprintPure)
    bool IsInteractable(EGimmickInput gimmickInput) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsBusy() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool Interact(AActor* Actor, EGimmickInput gimmickInput);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void InitializeOnLoaded(const bool bLoaded);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    void HasRequiredItem(EItemKind RequiredKind, int32 RequiredId, int32 AlternateId, bool& bFound, int32& FoundId) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    void GetOwnedGameplayTags(FGameplayTagContainer& TagContainer) const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent, BlueprintPure)
    EMappingPointType GetMappingPointType() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    float GetGimmickParameter(int32 ParameterId) const;
    
    UFUNCTION(BlueprintCallable)
    void DisableInteraction();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool CheckAutoDestroy(const TArray<AMIAGimmickBase*>& Gimmicks, float deltaTime);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool CancelHold(AActor* Actor, EGimmickInput gimmickInput);
    
    UFUNCTION(BlueprintCallable)
    void AddGameplayTags(const FGameplayTagContainer& TagContainer);
    
    UFUNCTION(BlueprintCallable)
    void AddGameplayTag(FGameplayTag Tag);
    

    // Fix for true pure virtual functions not being implemented
    UFUNCTION(BlueprintCallable)
    bool HasMatchingGameplayTag(FGameplayTag TagToCheck) const override PURE_VIRTUAL(HasMatchingGameplayTag, return false;);
    
    UFUNCTION(BlueprintCallable)
    bool HasAnyMatchingGameplayTags(const FGameplayTagContainer& TagContainer) const override PURE_VIRTUAL(HasAnyMatchingGameplayTags, return false;);
    
    UFUNCTION(BlueprintCallable)
    bool HasAllMatchingGameplayTags(const FGameplayTagContainer& TagContainer) const override PURE_VIRTUAL(HasAllMatchingGameplayTags, return false;);

private:
    bool bGimmickBusy = false;
    FGameplayTagContainer GimmickTags;

private:
    bool bGimmickDisabled = false;
    bool bGimmickHidden = false;

public:
    FGameplayTagContainer& GetGimmickTags() { return GimmickTags; }
    const FGameplayTagContainer& GetGimmickTags() const { return GimmickTags; }
};

