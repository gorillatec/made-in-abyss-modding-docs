#pragma once
#include "CoreMinimal.h"
#include "ESkillPlateState.h"
#include "ESkillSubCategory.h"
#include "EndedScrollDelegateDelegate.h"
#include "FinishedAnimeInDelegateDelegate.h"
#include "PauseUserWidget.h"
#include "MIASkillPanelWidget.generated.h"

class UMIASkillIconWidget;
class UMIASkillTreeWidget;
class UPanelWidget;

UCLASS(Blueprintable, EditInlineNew)
class MADEINABYSS_API UMIASkillPanelWidget : public UPauseUserWidget {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FEndedScrollDelegate OnEndedScroll;
    
    UPROPERTY(BlueprintAssignable, BlueprintCallable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FFinishedAnimeInDelegate OnFinishedAnimeIn;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UPanelWidget* PanelRef;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float ScrollAmount;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    TMap<ESkillSubCategory, UMIASkillTreeWidget*> SkillTrees;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bReverse;
    
    UMIASkillPanelWidget();

    UFUNCTION(BlueprintCallable)
    bool SetSkillState(const int32 ID, const ESkillPlateState State);
    
    UFUNCTION(BlueprintCallable)
    bool SetPanelScroll(const int32 ID);
    
    UFUNCTION(BlueprintCallable)
    void SetEndScrollTime(const float Time);
    
    UFUNCTION(BlueprintCallable)
    UMIASkillIconWidget* GetSkillIconWidget(const int32 ID);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    void GetPanelInfo(float& Height, float& PageHeight) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetPagePosition() const;
    
    UFUNCTION(BlueprintCallable)
    bool CollectSkillTrees(const UPanelWidget* Panel);

private:
    float EndScrollTime = 0.f;
};

