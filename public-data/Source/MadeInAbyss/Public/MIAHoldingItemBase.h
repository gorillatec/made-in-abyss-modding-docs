#pragma once
#include "CoreMinimal.h"
// Rotator is supplied by CoreMinimal.h
// Vector is supplied by CoreMinimal.h
#include "GameFramework/Actor.h"
#include "GameplayTagContainer.h"
#include "MIAEventInterface.h"
#include "MIAGameplayTagsNotify.h"
#include "MIAHoldingItemBase.generated.h"

class AMIAGimmickBase;
class AMIAProjectileBase;
class UArrowComponent;
class UAudioComponent;
class USkeletalMeshComponent;
class USoundCue;
class UStaticMeshComponent;
class UUCelCharaComponent;

UCLASS(Blueprintable)
class MADEINABYSS_API AMIAHoldingItemBase : public AActor, public IMIAEventInterface, public IMIAGameplayTagsNotify {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UArrowComponent* ArrowComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    USkeletalMeshComponent* SkeletalMeshComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UStaticMeshComponent* StaticMeshComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UUCelCharaComponent* UCelCharaComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Capacity;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float MaxCapacity;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bInvalid;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bHide;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    USoundCue* SoundAsset;
    
    AMIAHoldingItemBase(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    void SetGenericPurposeInteger(int32 idx, int32 Val);
    
    UFUNCTION(BlueprintCallable)
    void SetCapacity(float inCapacity);
    
    UFUNCTION(BlueprintCallable)
    int32 Reload();
    
    UFUNCTION(BlueprintCallable)
    UAudioComponent* PlaySe(int32 ID, FVector Location);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsLoadedBullet() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsEmpty() const;
    
    UFUNCTION(BlueprintCallable)
    void Invalidate(bool flg);
    
    UFUNCTION(BlueprintCallable)
    void Hide(bool flg);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetMaxCapacity() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FGameplayTag GetItemTag() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetItemId() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetGenericPurposeInteger(int32 idx) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetCapacity() const;
    
    UFUNCTION(BlueprintCallable)
    void ConsumeBullet();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool CanReload() const;
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnThrew(AMIAProjectileBase* threwActor);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnSpawned();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnSequenceStart();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnSequenceEnd();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnPreAttach(const FName InSocketName, const FVector inOffsetLoc, const FRotator inOffsetRot, FName& outSocketName, FVector& outOffsetLoc, FRotator& outOffsetRot);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnGot(AMIAGimmickBase* gotGimmick);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnDetached();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnAttached();
    

    // Fix for true pure virtual functions not being implemented

public:
    void SetItemContext(int32 ID, FGameplayTag Tag) { HeldItemId = ID; HeldItemTag = Tag; }

private:
    int32 HeldItemId = 0;
    FGameplayTag HeldItemTag;
    int32 GenericValues[4] = {};
};

