#pragma once
#include "CoreMinimal.h"
// Vector2D is supplied by CoreMinimal.h
#include "Components/ActorComponent.h"
#include "GameplayTagContainer.h"
#include "GameplayTagContainer.h"
#include "EGimmickInput.h"
#include "EMIAGimmickActionHelpType.h"
#include "MIAGimmickHelperComponent.generated.h"

class AActor;
class ACharacter;
class UPrimitiveComponent;

UCLASS(Blueprintable, ClassGroup=Custom, meta=(BlueprintSpawnableComponent))
class MADEINABYSS_API UMIAGimmickHelperComponent : public UActorComponent {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    ACharacter* RefChara;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bDisableActionHelpCheck;
    
    UMIAGimmickHelperComponent(const FObjectInitializer& ObjectInitializer);

protected:
    UFUNCTION(BlueprintCallable)
    void OnStateStart(FGameplayTagContainer inTags, FGameplayTagContainer inAddedTags);
    
    UFUNCTION(BlueprintCallable)
    void OnStateEnd(FGameplayTagContainer inTags, FGameplayTagContainer inRemovedTags);
    
    UFUNCTION(BlueprintCallable)
    void OnClosedOptionMenu();
    
public:
    UFUNCTION(BlueprintCallable)
    void BP_SetActionHelp(EMIAGimmickActionHelpType helpType, UPrimitiveComponent* actionHelp, FVector2D renderOffset, bool bAttachPlayer, float attachPlayerOffsetHeight);
    
    UFUNCTION(BlueprintCallable)
    void BP_OnPlayerStateStart(const FGameplayTag& Tag);
    
    UFUNCTION(BlueprintCallable)
    void BP_OnPlayerStateEnd(const FGameplayTag& Tag, bool bInterrupted);
    
    UFUNCTION(BlueprintCallable)
    bool BP_OnLeftCollision(AActor* OtherActor, UPrimitiveComponent* OtherComp, uint8 SlotNo);
    
    UFUNCTION(BlueprintCallable)
    bool BP_OnEnteredCollision(AActor* OtherActor, UPrimitiveComponent* OtherComp, uint8 SlotNo);
    
    UFUNCTION(BlueprintCallable)
    bool BP_IsInteractableNow(AActor* Actor, EGimmickInput inInput);
    
    UFUNCTION(BlueprintCallable)
    bool BP_Interact(AActor* Actor, EGimmickInput gimmickInput);

private:
    TMap<uint8, TWeakObjectPtr<AActor>> ContactActors;
    TWeakObjectPtr<UPrimitiveComponent> HelpAnchor[9];
    float HelpHeight[9] = {};
    bool bHelpOnPlayer[9] = {};
    bool bRoutingAction = false;
    FGameplayTagContainer PlayerStates;

private:
    void RefreshGimmickHelp();
    bool IsGimmickHelpBusy(class AMIASeekerBase* Seeker) const;
    UPrimitiveComponent* GetHelpAnchor(uint8 Slot) const;

public:
    virtual void RecheckGimmickSlot(uint8 Slot, AActor* ActorForCheck, UPrimitiveComponent* ComponentForCheck) {}
    void ShowGimmickHelp(uint8 Slot, EGimmickInput Input, const FText& Message, bool bEnabled, AActor* InActor = nullptr);
    void HideGimmickHelp(bool bImmediately);
    bool IsGimmickHelpGrayed(uint8 Slot) const;
    void GrayGimmickHelp(uint8 Slot, bool bFlag);
};

