#pragma once
#include "CoreMinimal.h"
#include "ConvertKeyboardWidget.h"
#include "EButtonIconId.h"
#include "EButtonTextureKind.h"
#include "IconMessageInfomation.h"
#include "HelpBaseWidget.generated.h"

class UWidget;

UCLASS(Blueprintable, EditInlineNew)
class MADEINABYSS_API UHelpBaseWidget : public UConvertKeyboardWidget {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bMainScreen;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EButtonTextureKind TextureKind;
    
    UHelpBaseWidget();

    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool SetTextureKind(const EButtonTextureKind InKind);
    
    UFUNCTION(BlueprintCallable)
    TArray<FIconMessageInfomation> InterpretHelpIconMessage(const FString& Message);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void ClearHelp();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool AddIconMessageHelp(const FString& Message, const float SpaceX, const int32 OffBit);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void AddHelpText(const FText& HelpText);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void AddHelpSpacer(const float SpaceX);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool AddHelpContent(const UWidget* Widget);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool AddHelpButtonInteger(const int32 IconId, const bool bNotConv);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void AddHelpButton(const EButtonIconId ButtonIconId, const bool bNotConv);
    
};

