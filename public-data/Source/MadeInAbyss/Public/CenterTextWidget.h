#pragma once
#include "CoreMinimal.h"
#include "Styling/SlateColor.h"
#include "Fonts/SlateFontInfo.h"
#include "CenteringWidget.h"
#include "CenterTextWidget.generated.h"

UCLASS(Blueprintable, EditInlineNew)
class MADEINABYSS_API UCenterTextWidget : public UCenteringWidget {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FSlateFontInfo FontInfo;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FSlateColor TextColor;
    
    UCenterTextWidget();

    UFUNCTION(BlueprintCallable)
    void ReflectFont();
    
    UFUNCTION(BlueprintCallable)
    void DrawMessage(const FText Message);
    
    UFUNCTION(BlueprintCallable)
    void ClearText();
    
};

