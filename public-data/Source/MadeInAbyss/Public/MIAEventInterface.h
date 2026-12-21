#pragma once
#include "CoreMinimal.h"
#include "UObject/Interface.h"
#include "Abilities/GameplayAbilityTypes.h"
#include "GameplayTagContainer.h"
#include "MIAEventInterface.generated.h"

UINTERFACE(Blueprintable, MinimalAPI)
class UMIAEventInterface : public UInterface {
    GENERATED_BODY()
};

class IMIAEventInterface : public IInterface {
    GENERATED_BODY()
public:
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void SendEvent(FGameplayTag Tag, FGameplayEventData Payload);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void OnReceiveEvent(FGameplayTag Tag, FGameplayEventData Payload);
    
};

