#pragma once
#include "CoreMinimal.h"
// Vector2D is supplied by CoreMinimal.h
#include "GameFramework/PlayerController.h"
#include "ButtonPartsInterface.h"
#include "EKeyStateAssign.h"
#include "EMappingEventType.h"
#include "MIAEndedASEventDelegateDelegate.h"
#include "MIAOnPossessedDelegateDelegate.h"
#include "MIAOnUnPossessedDelegateDelegate.h"
#include "MIAPadInterface.h"
#include "MIAQuestMarkInterface.h"
#include "MIAPlayerController.generated.h"

class AActor;
class UMIAEventWidget;

UCLASS(Blueprintable)
class MADEINABYSS_API AMIAPlayerController : public APlayerController, public IMIAPadInterface, public IMIAQuestMarkInterface, public IButtonPartsInterface {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAEndedASEventDelegate OnEndedASEvent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UMIAEventWidget* EventPartsWidget;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 EventPartsWidgetZOrder;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bCanOpenMenu;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bCanOpenSystemMenu;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bMenuOpenBan;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bOpenedSystemMenu;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bIsEventPlay;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bDisableSkipConfirm;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bHUDControlFlag;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bShowedMenu;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAOnPossessedDelegate OnPossessedDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAOnUnPossessedDelegate OnUnPossessedDelegate;
    
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<AActor*, bool> BackupHideFlags;
    
public:
    AMIAPlayerController(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void UpdateMapMenuEventTypes(const TArray<EMappingEventType>& EventTypes);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void ShowHUD(const bool bIsAnime);
    
    UFUNCTION(BlueprintCallable)
    bool SetOpenedSystemMenu(const bool bFlag);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void SetOffsetDepth(const int32 InDepth);
    
    UFUNCTION(BlueprintCallable)
    bool SetMenuOpenBan(const bool bFlag);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool SetHUDControl(const bool bFlag);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool SetFastTravelDecParamater();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool SetEventWidgetPause(const bool bFlag);
    
    UFUNCTION(BlueprintCallable)
    void SetDisableSkipConfirm();
    
    UFUNCTION(BlueprintCallable)
    void ReleaseSupporterPanel(const int32 Index);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool ReCreateQuestMarkWidget(const int32 InZOrder);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool ReCreateEventWidget(const int32 InZOrder);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OpenSelectMapMenu(const TArray<FText>& InItems, const FText& InTitle, const TArray<EMappingEventType>& EventTypes, const TArray<int32>& InIds);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool OpenMapNamePlate(const int32 MapId);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OpenChgMapMenu(const TArray<FText>& InItems);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsRegdButtonReleased(const EKeyStateAssign Assign);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsRegdButtonPressed(const EKeyStateAssign Assign);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsRegdButtonEnabled(const EKeyStateAssign Assign);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent, BlueprintPure)
    bool IsOpenedMenu() const;
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent, BlueprintPure)
    bool IsInOrthMap();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent, BlueprintPure)
    bool IsDecParamaterBusy();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent, BlueprintPure)
    bool IsChgMapMenuBusy();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsButtonRepeated(const EKeyStateAssign Assign);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsButtonReleased(const EKeyStateAssign Assign);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsButtonPressed(const EKeyStateAssign Assign);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsButtonEnabled(const EKeyStateAssign Assign);
    
    UFUNCTION(BlueprintCallable)
    void HideInSequence(bool bHide);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void HideHUD(const bool bIsAnime);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FVector2D GetRightInputAxis();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetRegdButtonEnabledBit() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FVector2D GetLeftInputAxis();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetKeyStateDownTime(const EKeyStateAssign Assign);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent, BlueprintPure)
    int32 GetChgMapMenuResult();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetButtonEnabledBit() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent, BlueprintPure)
    bool CanOpenSystemMenu() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent, BlueprintPure)
    bool CanOpenMenu() const;
    

    // Fix for true pure virtual functions not being implemented

private:
    bool bHidingForSequence = false;

public:
    // Offline UI preview can supply a snapshot of the game's private key state.
    void SetWidgetInputState(uint32 Enabled, uint32 Pressed, uint32 Released, uint32 Repeated, const TArray<uint8>& DPadCounts);
    int32 GetWidgetRepeatCount(int32 Direction) const;

private:
    uint32 WidgetEnabled = 0;
    uint32 WidgetPressed = 0;
    uint32 WidgetReleased = 0;
    uint32 WidgetRepeated = 0;
    TArray<uint8> WidgetDPadCounts;

private:
    uint32 RegisteredEnabled = 0, RegisteredPressed = 0, RegisteredReleased = 0;
    FVector2D SampledLeftAxis = FVector2D::ZeroVector;
    FVector2D SampledRightAxis = FVector2D::ZeroVector;
    TArray<float> ButtonStartTimes;

public:
    float GetWidgetKeyStart(EKeyStateAssign Assign) const {
        const int32 Index = static_cast<uint8>(Assign);
        return Index < 16 && ButtonStartTimes.IsValidIndex(Index) ? ButtonStartTimes[Index] : 0.f;
    }
    // Supply the additional unreflected input sample in EKeyStateAssign order.
    void SetControllerSample(uint32 Enabled, uint32 Pressed, uint32 Released, FVector2D Left, FVector2D Right, const TArray<float>& StartTimes);
};

