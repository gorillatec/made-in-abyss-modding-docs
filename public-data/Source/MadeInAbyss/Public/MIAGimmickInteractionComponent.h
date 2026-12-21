#pragma once
#include "CoreMinimal.h"
#include "Components/ActorComponent.h"
#include "ButtonPartsInterface.h"
#include "EGimmickInput.h"
#include "MIAGimmickInteractionComponent.generated.h"

class AMIAGimmickBase;

UCLASS(Blueprintable, ClassGroup=Custom, meta=(BlueprintSpawnableComponent))
class MADEINABYSS_API UMIAGimmickInteractionComponent : public UActorComponent, public IButtonPartsInterface {
    GENERATED_BODY()
public:
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<AMIAGimmickBase*> InteractableGimmicks;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<AMIAGimmickBase*> AdditionalGimmicks;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    AMIAGimmickBase* CurrentGimmick;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UActorComponent* InteractionCollisionComponent;
    
public:
    UMIAGimmickInteractionComponent(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    void StopInteraction(bool& bBusy);
    
    UFUNCTION(BlueprintCallable)
    void SetInteractionCollision(UActorComponent* InteractionCollision);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsBusy() const;
    
    UFUNCTION(BlueprintCallable)
    void Interact(bool& bBusy, EGimmickInput gimmickInput);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    UActorComponent* GetInteractionCollision();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    AMIAGimmickBase* GetCurrentGimmick();
    
    UFUNCTION(BlueprintCallable)
    void CancelHold(bool& bBusy, EGimmickInput gimmickInput);
    
    UFUNCTION(BlueprintCallable)
    void AddGimmick(AMIAGimmickBase* Gimmick, bool bImmediate);
    

    // Fix for true pure virtual functions not being implemented

public:
    AMIAGimmickBase* PeekCurrentGimmick() const { return CurrentGimmick; }
    void AppendInitialGimmick(AMIAGimmickBase* Gimmick) { AdditionalGimmicks.Add(Gimmick); }
};

