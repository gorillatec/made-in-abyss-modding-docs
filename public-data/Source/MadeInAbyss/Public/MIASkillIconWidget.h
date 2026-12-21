#pragma once
#include "CoreMinimal.h"
#include "EDPadAssign.h"
#include "ESkillPlateState.h"
#include "PauseUserWidget.h"
#include "MIASkillIconWidget.generated.h"

UCLASS(Blueprintable, EditInlineNew)
class MADEINABYSS_API UMIASkillIconWidget : public UPauseUserWidget {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 skillId;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 LeftId;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 RightId;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 UpId;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 DownId;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 RepeatedlyStop;
    
    UMIASkillIconWidget();

    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool SetPlateState(const ESkillPlateState State);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool SetPlateFocus(const bool bFlag);
    
    UFUNCTION(BlueprintCallable)
    int32 CursorControl(const EDPadAssign Assign, const bool bRepeat);
    
};

