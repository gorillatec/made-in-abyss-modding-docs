#pragma once
#include "CoreMinimal.h"
#include "Animation/AnimNotifies/AnimNotify.h"
#include "GameplayTagContainer.h"
#include "KaginematsuMeasureDistDelegateDelegate.h"
#include "MIAGimmickHelperComponent.h"
#include "MIAKaginematsuHelperComponent.generated.h"

class AActor;
class UAnimMontage;
class UArrowComponent;
class UMIACableComponent;
class UPrimitiveComponent;
class USkeletalMeshComponent;
class UStaticMeshComponent;

UCLASS(Blueprintable, ClassGroup=Custom, meta=(BlueprintSpawnableComponent))
class MADEINABYSS_API UMIAKaginematsuHelperComponent : public UMIAGimmickHelperComponent {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FText HelpText_Set;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FText HelpText_ClimbDown;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FText HelpText_ClimbUp;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FText HelpText_Remove;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FText HelpText_Catch;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bIgnoreBottomApproach;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FKaginematsuMeasureDistDelegate MeasureGroundDistanceCompletedDelegate;
    
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
    UMIACableComponent* RefDummyRope;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
    UMIACableComponent* RefSetOnDummyRope;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
    USkeletalMeshComponent* RefSetOnRopeMesh;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
    UStaticMeshComponent* RefHookRopeMesh;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
    UArrowComponent* RefHookPointArrow;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    TArray<FName> SocketNames;
    
public:
    UMIAKaginematsuHelperComponent(const FObjectInitializer& ObjectInitializer);

protected:
    UFUNCTION(BlueprintCallable)
    void OnStateEndOfPlayer(FGameplayTagContainer Tags, FGameplayTagContainer removedTags);
    
    // The stock UE4.25 payload is not a Blueprint type; preserve reflection only.
    UFUNCTION()
    void OnSetOnEnd(FName NotifyName, const FBranchingPointNotifyPayload& BranchingPointNotifyPayload);
    
public:
    UFUNCTION(BlueprintCallable)
    bool CheckEnteredTop(AActor* OtherActor, UPrimitiveComponent* OtherComp);
    
    UFUNCTION(BlueprintCallable)
    bool CheckEnteredCollisionForCatch(AActor* OtherActor, UPrimitiveComponent* OtherComp);
    
    UFUNCTION(BlueprintCallable)
    bool CheckEnteredBottom(AActor* OtherActor, UPrimitiveComponent* OtherComp);
    
    UFUNCTION(BlueprintCallable)
    void BP_ShowDummyRope(UAnimMontage* MontageToPlay, bool bNewSetup);
    
    UFUNCTION(BlueprintCallable)
    void BP_RequestMeasureGroundDistance(UArrowComponent* ropeTopArrow, float groundCheckDist);
    
    UFUNCTION(BlueprintCallable)
    void BP_OnReachedTop(AActor* OtherActor, UPrimitiveComponent* OtherComp);
    
    UFUNCTION(BlueprintCallable)
    void BP_OnReachedBottom(AActor* OtherActor, UPrimitiveComponent* OtherComp);
    
    UFUNCTION(BlueprintCallable)
    void BP_OnLeftTop(AActor* OtherActor, UPrimitiveComponent* OtherComp);
    
    UFUNCTION(BlueprintCallable)
    void BP_OnLeftBottom(AActor* OtherActor, UPrimitiveComponent* OtherComp);
    
    UFUNCTION(BlueprintCallable)
    void BP_InitDummyRope(UMIACableComponent* dummyRope, UMIACableComponent* setOnDummyRope, USkeletalMeshComponent* setOnRopeMesh, UStaticMeshComponent* hookRopeMesh, UArrowComponent* hookPointArrow, float ropeLength);
    
    UFUNCTION(BlueprintCallable)
    void BP_HideDummyRope();

private:
    uint32 RopeTickReasons = 0;
    bool CheckRopeEntry(AActor* ActorForCheck, uint8 HelpSlot);
    virtual void RecheckGimmickSlot(uint8 Slot, AActor* ActorForCheck, UPrimitiveComponent* ComponentForCheck) override {
        if (Slot == 0) CheckEnteredTop(ActorForCheck, ComponentForCheck);
        else if (Slot == 1) CheckEnteredBottom(ActorForCheck, ComponentForCheck);
        else if (Slot == 2) CheckEnteredCollisionForCatch(ActorForCheck, ComponentForCheck);
    }
};

