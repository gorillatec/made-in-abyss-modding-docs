#pragma once
#include "CoreMinimal.h"
#include "UObject/Interface.h"
// Vector is supplied by CoreMinimal.h
#include "GameplayTagContainer.h"
#include "MIAMoveNotifyInterface.generated.h"

UINTERFACE(Blueprintable, MinimalAPI)
class UMIAMoveNotifyInterface : public UInterface {
    GENERATED_BODY()
};

class IMIAMoveNotifyInterface : public IInterface {
    GENERATED_BODY()
public:
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void MoveNotifyEnd(const FGameplayTag& IDTag);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void MoveNotifyBegin(const FGameplayTag& IDTag, float TotalDuration);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    FVector GetMoveNotifyTarget() const;
    
};

