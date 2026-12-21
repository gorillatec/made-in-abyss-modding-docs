#pragma once
#include "CoreMinimal.h"
#include "UObject/Interface.h"
#include "GameplayTagContainer.h"
#include "GameplayTagContainer.h"
#include "MIATriggerVolumeInterface.generated.h"

UINTERFACE(Blueprintable, MinimalAPI)
class UMIATriggerVolumeInterface : public UInterface {
    GENERATED_BODY()
};

class IMIATriggerVolumeInterface : public IInterface {
    GENERATED_BODY()
public:
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void OnTriggerVolumeEndOverlap(FGameplayTag IDTag, FGameplayTagContainer LabelTags, float FloatValue);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void OnTriggerVolumeBeginOverlap(FGameplayTag IDTag, FGameplayTagContainer LabelTags, float FloatValue);
    
};

