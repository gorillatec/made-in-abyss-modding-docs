#pragma once
#include "CoreMinimal.h"
#include "Kismet/BlueprintFunctionLibrary.h"
#include "InputCoreTypes.h"
#include "EButtonIconId.h"
#include "EButtonTextureKind.h"
#include "EKeyStateAssign.h"
#include "EPictureTexKind.h"
#include "EPlatformTextureKind.h"
#include "MIAOption.h"
#include "WidgetKeyState.h"
#include "MIAUIFunctionLibrary.generated.h"

class UDataTable;
class UObject;
class UTexture2D;
class UUserWidget;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAUIFunctionLibrary : public UBlueprintFunctionLibrary {
    GENERATED_BODY()
public:
    UMIAUIFunctionLibrary();

    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContext"))
    static void ShowAllWidgets(const UObject* WorldContext, bool bShow);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
    static void SetHUDOffsetDepth(const UObject* WorldContextObject, const int32 InDepth);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static bool NotEqual_Option(const FMIAOption& A, const FMIAOption& B);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static bool IsKeyStateRepeated(const TArray<FWidgetKeyState>& KeyStates, const EKeyStateAssign Assign);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static bool IsKeyStateEnabled(const TArray<FWidgetKeyState>& KeyStates, const EKeyStateAssign Assign);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static bool IsDecideRR();
    
    UFUNCTION(BlueprintCallable)
    static FText GetUIHelpText(const int32 ID);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static TSoftObjectPtr<UTexture2D> GetTutorialPictureSoftObject(const int32 ID);
    
    UFUNCTION(BlueprintCallable)
    static FText GetSystemText(const FString& Key);
    
    UFUNCTION(BlueprintCallable)
    static FText GetSimpleTextTable(UDataTable* Table, const FString& Label);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static EPlatformTextureKind GetPlatformTextureKind();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static FString GetPictureTextureSoftPath(const EPictureTexKind Kind, const int32 ID);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static int32 GetPadIconId(const FKey InKey);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static float GetMouseRotateCoefficient();
    
    UFUNCTION(BlueprintCallable, BlueprintPure, meta=(WorldContext="WorldContextObject"))
    static float GetKeyStateDownTime(const UObject* WorldContextObject, const TArray<FWidgetKeyState>& KeyStates, const EKeyStateAssign Assign);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static int32 GetKeyConfigIconId(const EButtonIconId Button, const bool bMain, const bool bGamePad);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static int32 GetKeyboardIconId(const FKey InKey);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static FString GetItemTextureSoftPath(const int32 ID);
    
    UFUNCTION(BlueprintCallable)
    static TSoftClassPtr<UObject> GetEventPictureWidgetClass(const int32 ID);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static TSoftObjectPtr<UTexture2D> GetEventPictureSoftObject(const int32 ID);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static int32 GetCopyrightIndex();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static EButtonTextureKind GetButtonTextureKindFromGuide(const int32 Value);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static EButtonTextureKind GetButtonTextureKind();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static bool EqualEqual_Option(const FMIAOption& A, const FMIAOption& B);
    
    UFUNCTION(BlueprintCallable)
    static FString DeleteRubyString(const FString& Message);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static int32 ConvertQTEKeyboardId(const int32 ButtonId);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static int32 ConvDefaultKeyboardId(const int32 ButtonId, const bool bMain);
    
    UFUNCTION(BlueprintCallable)
    static void CalcDepthMeter(const float InDepth, float& Analog, int32& Remaining);
    
    UFUNCTION(BlueprintCallable)
    static void CalcDepthIcon(const int32 Value, const int32 Old, const bool bAddition, int32& ConvVal, int32& ConvOld, int32& Inheriting);
    
    UFUNCTION(BlueprintCallable)
    static bool AddToPlayerScreen(UUserWidget* Widget, int32 ZOrder);
    
};

