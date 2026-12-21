#pragma once
#include "CoreMinimal.h"
#include "ECUHChoiceType.h"
#include "EItemKind.h"
#include "EKeyIconKind.h"
#include "EMsgWinMode.h"
#include "EShopActionKind.h"
#include "EShopKind.h"
#include "EYesNoWinCursor.h"
#include "MIACheckClosedMenuDelegateDelegate.h"
#include "PauseUserWidget.h"
#include "Templates/SubclassOf.h"
#include "MIAEventWidget.generated.h"

UCLASS(Blueprintable, EditInlineNew)
class MADEINABYSS_API UMIAEventWidget : public UPauseUserWidget {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintAssignable, BlueprintCallable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIACheckClosedMenuDelegate OnCheckClosedMenu;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<UPauseUserWidget> BacklogWidget;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EMsgWinMode HelpMode;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bIsHelpBusy;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bPlayHelpOut;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EMsgWinMode BeltMode;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bIsBeltBusy;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bPlayBeltOut;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EKeyIconKind KeyIcon;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EShopKind CallKind;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EShopActionKind CallAction;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bIsBought;
    
    UMIAEventWidget();

    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void YesNoWindow(const FText& InMessage, const bool bCancel, const bool bShowBG, const EYesNoWinCursor InCursor);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void SkipMessageFade();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool ShowPushIcon(const bool bFlag);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool SetWidgetPause(const bool bFlag);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void SetShopAction(const EShopActionKind Action);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void SetSelectFocus(const int32 Index);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool SetKeyIcon(const EKeyIconKind Kind);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void SetCUHChoice(const ECUHChoiceType Type);
    
    UFUNCTION(BlueprintCallable)
    void SetBacklog(const int32 VoiceId, const FText Name, const FText Message);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent, BlueprintPure)
    int32 SelectPresentId();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void SelectPresent(const bool bIsAbyss, const EItemKind itemKind, const bool bSubtraction, const int32 InWork, const bool bCancel);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void QuestWindow(const int32 ID, const bool bLiquidate, const bool bAbyss, const bool bSubtraction, const bool bAutoProgress);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OpenSelect(const TArray<FText>& InTexts, const int32 Index);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OpenMessage(const FText& InName, const FText& InMessage, const int32 InOption);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void LineMessage(const FText& InMessage);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsShopBought() const;
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool IsSelectBusy();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent, BlueprintPure)
    bool IsScreenBusy();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool IsMessageBusy();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsHelpBusy() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsBeltBusy() const;
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void InitShop(const EShopKind Kind);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void InitCaveUnionHeadquarters();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void HideMessageWindow();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent, BlueprintPure)
    bool GetYesNoResult();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    EKeyIconKind GetKeyIcon() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetBacklogNum() const;
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool EventHelpOut();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool EventHelpIn();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool EventBeltOut();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool EventBeltIn();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void EndShop();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool EndedFacilityInit();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void EndCaveUnionHeadquarters();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void DecidedShopTrade(const EShopActionKind InAction, const int32 ItemId);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void DecidedOrderQuest(const bool IsOrder);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void CloseSelect();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void CloseMessage();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void ClosedShopWidget();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void ClosedMakingWidget(const bool bCancel);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void ClosedCUHWidget();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void ClearMessage(const bool bIsName);
    
    UFUNCTION(BlueprintCallable)
    void ClearBacklog();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void CharacterMaking();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool CanSetPushIcon() const;
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void CallBacklog();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void AnimeSelectDecide(const int32 Index);
    
};

