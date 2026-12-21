#pragma once
#include "CoreMinimal.h"
#include "ESkillSubCategory.h"
#include "PauseUserWidget.h"
#include "MIASkillTreeWidget.generated.h"

class UMIASkillIconWidget;
class UMIASkillLinkWidget;
class UPanelWidget;

UCLASS(Blueprintable, EditInlineNew)
class MADEINABYSS_API UMIASkillTreeWidget : public UPauseUserWidget {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    ESkillSubCategory SubCategory;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    TMap<int32, UMIASkillIconWidget*> SkillIcons;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    TArray<UMIASkillLinkWidget*> SkillLinks;
    
    UMIASkillTreeWidget();

    UFUNCTION(BlueprintCallable)
    UMIASkillIconWidget* GetSkillIconWidget(const int32 ID);
    
    UFUNCTION(BlueprintCallable)
    bool CollectSkillIcons(const UPanelWidget* Panel);
    
};

