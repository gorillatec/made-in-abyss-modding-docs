#pragma once
#include "CoreMinimal.h"
#include "Components/ActorComponent.h"
#include "StateInterface.h"
#include "StateQueueComponentBase.generated.h"

class UStateBase;
class UStateQueueManagerComponentBase;

UCLASS(Blueprintable, ClassGroup=Custom, meta=(BlueprintSpawnableComponent))
class MADEINABYSS_API UStateQueueComponentBase : public UActorComponent, public IStateInterface {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UStateBase* CurrentState;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 SlotId;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UStateQueueManagerComponentBase* RefManager;
    
    UStateQueueComponentBase(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    void SwitchState();
    
    UFUNCTION(BlueprintCallable)
    void StartQueue();
    
    UFUNCTION(BlueprintCallable)
    void PushState(UStateBase* State);
    
    UFUNCTION(BlueprintCallable)
    UStateBase* PopState();
    
    UFUNCTION(BlueprintCallable)
    bool IsIdle();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FString GetDebugString() const;
    

    // Fix for true pure virtual functions not being implemented
};

