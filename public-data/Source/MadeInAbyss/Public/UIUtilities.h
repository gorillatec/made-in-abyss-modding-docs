#pragma once
#include "CoreMinimal.h"
// Vector2D is supplied by CoreMinimal.h
#include "Kismet/BlueprintFunctionLibrary.h"
#include "InputCoreTypes.h"
#include "Input/Events.h"
#include "Input/Events.h"
#include "Fonts/SlateFontInfo.h"
#include "EButtonAssign.h"
#include "EDAnalogAssign.h"
#include "EDPadAssign.h"
#include "WidgetKeyState.h"
#include "UIUtilities.generated.h"

class UListView;
class UUserWidget;

UCLASS(Blueprintable)
class MADEINABYSS_API UUIUtilities : public UBlueprintFunctionLibrary {
    GENERATED_BODY()
public:
    UUIUtilities();

    UFUNCTION(BlueprintCallable)
    static void SelectDPadAssignWithMask(const FKeyEvent KeyEvent, const int32 MaskFlag, EDPadAssign& DPadAssign);
    
    UFUNCTION(BlueprintCallable)
    static void SelectDPadAssignWithLStickFlag(const FKeyEvent KeyEvent, const int32 MaskFlag, const bool bLeftStick, EDPadAssign& DPadAssign);
    
    UFUNCTION(BlueprintCallable)
    static void SelectDPadAssign(const FKeyEvent KeyEvent, EDPadAssign& DPadAssign);
    
    UFUNCTION(BlueprintCallable)
    static void SelectDAnalogAssignWithMask(const FKeyEvent KeyEvent, const int32 MaskFlag, EDAnalogAssign& DAnalogAssign);
    
    UFUNCTION(BlueprintCallable)
    static void SelectDAnalogAssign(const FKeyEvent KeyEvent, EDAnalogAssign& DAnalogAssign);
    
    UFUNCTION(BlueprintCallable)
    static void SelectButtonAssignWithMask(const FKeyEvent KeyEvent, const int32 MaskFlag, EButtonAssign& ButtonAssign);
    
    UFUNCTION(BlueprintCallable)
    static void SelectButtonAssign(const FKeyEvent KeyEvent, EButtonAssign& ButtonAssign);
    
    UFUNCTION(BlueprintCallable)
    static void PressedButtonAssign(const FKeyEvent KeyEvent, const int32 MaskFlag, const TArray<FWidgetKeyState>& KeyStates, EButtonAssign& ButtonAssign);
    
    UFUNCTION(BlueprintCallable)
    static FVector2D MeasureString(const FString& Message, const FSlateFontInfo& Info);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static bool IsPressedKey(const FKeyEvent InKeyEvent, const FKey Key);
    
    UFUNCTION(BlueprintCallable)
    static bool IsFocusCausedByWindowActivate(const FFocusEvent Event);
    
    UFUNCTION(BlueprintCallable)
    static bool IsFocusCausedByOtherWidgetLostFocus(const FFocusEvent Event);
    
    UFUNCTION(BlueprintCallable)
    static bool IsFocusCausedByNavigation(const FFocusEvent Event);
    
    UFUNCTION(BlueprintCallable)
    static bool IsFocusCausedByMouse(const FFocusEvent Event);
    
    UFUNCTION(BlueprintCallable)
    static bool IsFocusCausedByDirect(const FFocusEvent Event);
    
    UFUNCTION(BlueprintCallable)
    static bool IsFocusCausedByClear(const FFocusEvent Event);
    
    UFUNCTION(BlueprintCallable)
    static TArray<UUserWidget*> GetSortedDisplayedListViewWidgets(UListView* ListView);
    
};

