#pragma once
#include "CoreMinimal.h"
#include "UObject/Interface.h"
#include "GameplayTagContainer.h"
#include "MIAGimmickHelperInterface.generated.h"

class AActor;
class UPrimitiveComponent;

UINTERFACE(Blueprintable, MinimalAPI)
class UMIAGimmickHelperInterface : public UInterface {
    GENERATED_BODY()
};

class IMIAGimmickHelperInterface : public IInterface {
    GENERATED_BODY()
public:
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void OnStateStart(const FGameplayTag& Tag);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void OnStateEnd(const FGameplayTag& Tag, bool bInterrupted);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool IsOverlapGimmickAndPlayer(AActor* OtherActor, UPrimitiveComponent* OtherComp) const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool CanInteraction() const;
    
};

