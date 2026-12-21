#pragma once
#include "CoreMinimal.h"
#include "Components/ActorComponent.h"
#include "GameplayTagContainer.h"
#include "EStateQueueResult.h"
#include "StateQueueManagerComponentBase.generated.h"

class UStateBase;
class UStateQueueComponentBase;

UCLASS(Blueprintable, ClassGroup=Custom, meta=(BlueprintSpawnableComponent))
class MADEINABYSS_API UStateQueueManagerComponentBase : public UActorComponent {
    GENERATED_BODY()
public:
    UStateQueueManagerComponentBase(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    bool SendEvent(FGameplayTag EventTag);
    
    UFUNCTION(BlueprintCallable)
    void RunSlots(TArray<int32> Slots);
    
    UFUNCTION(BlueprintCallable)
    void RunAll();
    
    UFUNCTION(BlueprintCallable)
    void Run(int32 Slot);
    
    UFUNCTION(BlueprintCallable)
    int32 RegisterStateQueue(UStateQueueComponentBase* StateQueue);
    
    UFUNCTION(BlueprintCallable)
    void PushState(UStateBase* State, int32 Slot);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsIdleSlots(TArray<int32> Slots) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsIdleAll() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsIdle(int32 Slot) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    UStateQueueComponentBase* GetStateQueue(int32 Slot) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    EStateQueueResult GetResultSlots(TArray<int32> Slots) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    EStateQueueResult GetResultAll() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    EStateQueueResult GetResult(int32 Slot) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FString GetDebugString() const;
    
};

