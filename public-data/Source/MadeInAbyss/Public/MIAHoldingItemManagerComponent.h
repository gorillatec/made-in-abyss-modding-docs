#pragma once
#include "CoreMinimal.h"
// Rotator is supplied by CoreMinimal.h
// Vector is supplied by CoreMinimal.h
#include "Components/ActorComponent.h"
#include "GameplayTagContainer.h"
#include "EMIAHoldingItemMontageType.h"
#include "MIAGameplayTagsNotify.h"
#include "MIAHoldingItemManagerComponentDelegateDelegate.h"
#include "MIAHoldingItemManagerDetachDelegateDelegate.h"
#include "MIAPlayParticleEffectInterface.h"
#include "MIAHoldingItemManagerComponent.generated.h"

class AMIAHoldingItemBase;
class UAnimMontage;
class UMIAHoldingItemInfoSet;
class UMIAHoldingItemManagerComponent;
class UMIAHoldingItemMontageInfoSet;
class USkeletalMeshComponent;

UCLASS(Blueprintable, ClassGroup=Custom, meta=(BlueprintSpawnableComponent))
class MADEINABYSS_API UMIAHoldingItemManagerComponent : public UActorComponent, public IMIAGameplayTagsNotify, public IMIAPlayParticleEffectInterface {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIAHoldingItemInfoSet* InfoSet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIAHoldingItemMontageInfoSet* MontageInfoSet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<int32, AMIAHoldingItemBase*> SpawnedItems;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<int32, AMIAHoldingItemBase*> KeepEquippedItems;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    AMIAHoldingItemBase* CurrentHoldingItem;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    AMIAHoldingItemBase* CurrentHeadLightItem;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    AMIAHoldingItemBase* CurrentWhistleItem;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAHoldingItemManagerComponentDelegate OnAttachedDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAHoldingItemManagerDetachDelegate OnDetachedDelegate;
    
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSet<AMIAHoldingItemBase*> PassiveItems;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    USkeletalMeshComponent* TargetSkeletalMeshComp;
    
public:
    UMIAHoldingItemManagerComponent(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    void SetTargetSkeletalMeshComponent(USkeletalMeshComponent* MeshComp);
    
    UFUNCTION(BlueprintCallable)
    void SetOverrideAttachSocket(FName SocketName, FVector attachOffsetLoc, FRotator attachOffsetRot);
    
    UFUNCTION(BlueprintCallable)
    void SetHide(bool bHide);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    UAnimMontage* GetEquipMontage(int32 ItemId, bool bWantEuip, EMIAHoldingItemMontageType Type) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    AMIAHoldingItemBase* GetCurrentHeadLightItem() const;
    
    UFUNCTION(BlueprintCallable)
    void DisableItem(FGameplayTag ItemTag, bool bDisable);
    
    UFUNCTION(BlueprintCallable)
    void Copy(const UMIAHoldingItemManagerComponent* sourceComp, bool bCopyHeadLight);
    
    UFUNCTION(BlueprintCallable)
    void ChangeHoldingItem(int32 ItemId);
    

    // Fix for true pure virtual functions not being implemented

public:
    const FMIAHoldingItemInfo* GetEquippedRow() const { return EquippedRow.IsSet() ? &EquippedRow.GetValue() : nullptr; }

private:
    TOptional<FMIAHoldingItemInfo> EquippedRow;

private:
    FName OverrideAttachSocket;
    FVector OverrideAttachLocation = FVector::ZeroVector;
    FRotator OverrideAttachRotation = FRotator::ZeroRotator;
};

