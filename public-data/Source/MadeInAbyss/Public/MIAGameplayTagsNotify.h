#pragma once
#include "CoreMinimal.h"
#include "UObject/Interface.h"
#include "GameplayTagContainer.h"
#include "MIAGameplayTagsNotify.generated.h"

UINTERFACE(Blueprintable, MinimalAPI)
class UMIAGameplayTagsNotify : public UInterface {
    GENERATED_BODY()
};

class IMIAGameplayTagsNotify : public IInterface {
    GENERATED_BODY()
public:
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void GameplayTagsNotifyTick(const FGameplayTagContainer& Tags, float FrameDeltaTime);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void GameplayTagsNotifyEnd(const FGameplayTagContainer& Tags);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void GameplayTagsNotifyBegin(const FGameplayTagContainer& Tags, float TotalDuration);
    
};

