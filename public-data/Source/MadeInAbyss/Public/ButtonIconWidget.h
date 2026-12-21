#pragma once
#include "CoreMinimal.h"
// Vector2D is supplied by CoreMinimal.h
#include "EButtonIconId.h"
#include "EButtonTextureKind.h"
#include "IconBaseWidget.h"
#include "ButtonIconWidget.generated.h"

UCLASS(Blueprintable, EditInlineNew)
class MADEINABYSS_API UButtonIconWidget : public UIconBaseWidget {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EButtonIconId ButtonIconId;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 SprtIconId;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bIsDecideRR;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bPlatformPC;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EButtonTextureKind TextureKind;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FVector2D ImageSize;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bMainScreen;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bNotConvert;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bFixedButton;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bQTEButton;
    
    UButtonIconWidget();

    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool SetTextureKind(const EButtonTextureKind InKind);
    
    UFUNCTION(BlueprintCallable)
    void SetPlatformPC();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool SetPadButtonIconWithConvFlag(const EButtonIconId IconId, const bool bNotConv);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool SetPadButtonIcon(const EButtonIconId IconId);
    
    UFUNCTION(BlueprintCallable)
    void SetDecidedRR();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool SetButtonIconSize(const float InScale);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    float GetButtonIconWidth(const EButtonIconId IconId);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool DirectIconId(const int32 ID);
    
    UFUNCTION(BlueprintCallable)
    int32 ConvertSpriteIdFromButtonId(const EButtonIconId ButtonId, const bool bNotConv);
    
    UFUNCTION(BlueprintCallable)
    int32 ConvertCommonButtonId(const EButtonIconId ButtonId);
    
};

