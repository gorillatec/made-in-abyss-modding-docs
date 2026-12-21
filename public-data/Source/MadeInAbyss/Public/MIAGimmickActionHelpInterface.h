#pragma once
#include "CoreMinimal.h"
#include "UObject/Interface.h"
#include "EGimmickInput.h"
#include "MIAGimmickActionHelpInterface.generated.h"

UINTERFACE(Blueprintable, MinimalAPI)
class UMIAGimmickActionHelpInterface : public UInterface {
    GENERATED_BODY()
};

class MADEINABYSS_API IMIAGimmickActionHelpInterface : public IInterface {
    GENERATED_BODY()
public:
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void Show(EGimmickInput gimmickInput, const FText& HelpText);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool IsOpenedHelp();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool IsGrayoutHelp() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void Hide(bool bImmediately);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void GrayoutHelp(bool bFlag);
    
};

