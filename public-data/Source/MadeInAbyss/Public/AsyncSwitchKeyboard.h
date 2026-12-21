#pragma once
#include "CoreMinimal.h"
#include "Kismet/BlueprintAsyncActionBase.h"
#include "AsyncSwitchKeyboardDelegateDelegate.h"
#include "AsyncSwitchKeyboard.generated.h"

class UAsyncSwitchKeyboard;
class UObject;

UCLASS(Blueprintable)
class MADEINABYSS_API UAsyncSwitchKeyboard : public UBlueprintAsyncActionBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FAsyncSwitchKeyboardDelegate Completed;
    
    UAsyncSwitchKeyboard();

    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
    static UAsyncSwitchKeyboard* AsyncSwitchKeyboard(UObject* WorldContextObject, const uint8 InKeyboardType, const FText& InText);

public:
    virtual void Activate() override;

private:
    FText InitialText;
    uint8 KeyboardType = 0;
};

