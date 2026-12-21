#pragma once
#include "CoreMinimal.h"
// Vector2D is supplied by CoreMinimal.h
#include "InputCoreTypes.h"
#include "Input/Events.h"
#include "Blueprint/UserWidget.h"
#include "EButtonAssign.h"
#include "EDPadAssign.h"
#include "WidgetKeyState.h"
#include "WidgetRegisterKey.h"
#include "PauseUserWidget.generated.h"

class UUMGSequencePlayer;

UCLASS(Blueprintable, EditInlineNew)
class MADEINABYSS_API UPauseUserWidget : public UUserWidget {
    GENERATED_BODY()
public:
    UPROPERTY(AdvancedDisplay, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bWidgetStartWithTickEnabled;
    
    UPROPERTY(AdvancedDisplay, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bTickEvenWhenPaused;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float TickDeltaTime;
    
    UPROPERTY(AdvancedDisplay, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    uint8 bWidgetKeyStateEnabled: 1;
    
    UPROPERTY(AdvancedDisplay, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bConvertSpecialButton;
    
    UPROPERTY(AdvancedDisplay, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    uint8 bWidgetAnalogEnabled: 1;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool IsReturnAnalogChanged;
    
    UPROPERTY(AdvancedDisplay, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float LeftDeadZone;
    
    UPROPERTY(AdvancedDisplay, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float RightDeadZone;
    
    UPROPERTY(AdvancedDisplay, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    uint8 bWidgetMouseEnabled: 1;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool IsReturnMouseChanged;
    
    UPROPERTY(AdvancedDisplay, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    uint8 bWidgetMouseWheelEnabled: 1;
    
    UPROPERTY(AdvancedDisplay, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    uint8 bInputMouseButtonEnabled: 1;
    
    UPROPERTY(AdvancedDisplay, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    uint8 bCallKeyDownByInputMouseButton: 1;
    
    UPROPERTY(AdvancedDisplay, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    uint8 bMouseDownButtonEnabled: 1;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FWidgetRegisterKey> RegisterKeyStates;
    
    UPauseUserWidget();

    UFUNCTION(BlueprintCallable)
    void WidgetSelectButtonAssignWithMask(const FKeyEvent InKeyEvent, const int32 MaskFlag, EButtonAssign& ButtonAssign);
    
    UFUNCTION(BlueprintCallable)
    void WidgetPressedButtonAssign(const FKeyEvent InKeyEvent, const int32 MaskFlag, const bool bForced, EButtonAssign& ButtonAssign);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void WidgetPadEnabled(const bool bInEnabled);
    
    UFUNCTION(BlueprintCallable)
    void SetWidgetStartWithTickEnabled(bool bInWidgetStartWithTickEnabled);
    
    UFUNCTION(BlueprintCallable)
    void SetWidgetRegisterKeyState(const FKeyEvent InKeyEvent, const bool IsUp);
    
    UFUNCTION(BlueprintCallable)
    void SetWidgetMouseEnabled(bool bFlag);
    
    UFUNCTION(BlueprintCallable)
    void SetWidgetAnalogEnabled(const bool bFlag);
    
    UFUNCTION(BlueprintCallable)
    void SetTickableWhenPaused(bool bTickableWhenPaused);
    
    UFUNCTION(BlueprintCallable)
    void SetRegisterKeyJudgeFlag(const int32 Index, const bool bFlag);
    
    UFUNCTION(BlueprintCallable)
    void RegisterLongPresseButton(const EButtonAssign Assign, const float Time);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool OnRightAnalogPlayerAxisChanged(const FVector2D Axis, const float InDeltaTime);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool OnRightAnalogAxisChanged(const FVector2D Axis, const float InDeltaTime);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool OnPressedMouseButton(const FKey& InKey);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool OnMouseWheelChanged(const float Delta, const float InDeltaTime);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool OnMousePlayerAxisChanged(const FVector2D Axis, const float InDeltaTime);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool OnMouseAxisChanged(const FVector2D Axis, const float InDeltaTime);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool OnLongPresseProcess(const float Rate);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool OnLeftAnalogPlayerAxisChanged(const FVector2D Axis, const float InDeltaTime);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool OnLeftAnalogAxisChanged(const FVector2D Axis, const float InDeltaTime);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool OnEndedLongPresse(const bool bSuccess, const EButtonAssign Assign);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsRegisterKeyButtonRepeated(const EButtonAssign Assign) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsRegisterKeyButtonEnabled(const EButtonAssign Assign) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsRegisterKey(const FKeyEvent InKeyEvent) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsLongPressingButton() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsDPadRepeated(const EDPadAssign Assign, const bool bForced);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsDPadEnabled(const EDPadAssign Assign, const bool bForced);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsButtonRepeated(const EButtonAssign Assign, const bool bForced);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsButtonEnabled(const EButtonAssign Assign, const bool bForced);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool GetWidgetStartWithTickEnabled() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool GetWidgetPadEnabled() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool GetWidgetKeyStateEnabled() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool GetTickableWhenPaused() const;
    
    UFUNCTION(BlueprintCallable)
    TArray<FWidgetKeyState> GetKeyStates();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetDPadRepeateCount(const EDPadAssign Assign, const bool bForced);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetCurrentAnimFrame(UUMGSequencePlayer* seqPlayer) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetButtonRepeateCount(const EButtonAssign Assign, const bool bForced);

private:
    bool bWidgetPadEnabled = true;

private:
    EButtonAssign LongPressButton = EButtonAssign::None;
    float LongPressTime = 0.f;
    bool bRegisterKeyPressed = false;
};

