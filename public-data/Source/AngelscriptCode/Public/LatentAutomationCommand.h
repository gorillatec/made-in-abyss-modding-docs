#pragma once
#include "CoreMinimal.h"
#include "UObject/Object.h"
#include "LatentAutomationCommand.generated.h"

class UWorld;

UCLASS(Blueprintable)
class ULatentAutomationCommand : public UObject {
    GENERATED_BODY()
public:
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UWorld* World;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bAllowTimeout;
    
public:
    ULatentAutomationCommand();

    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool Update();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    FString Describe() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void Before();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void After();
    
};

