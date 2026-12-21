#pragma once
#include "CoreMinimal.h"
#include "PauseUserWidget.h"
#include "MIASkillLinkWidget.generated.h"

UCLASS(Blueprintable, EditInlineNew)
class MADEINABYSS_API UMIASkillLinkWidget : public UPauseUserWidget {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 TopSkillId;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 BtmSkillId;
    
    UMIASkillLinkWidget();

    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool SetTopLink(const bool bFlag);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool SetBottomLink(const bool bFlag);
    
};

