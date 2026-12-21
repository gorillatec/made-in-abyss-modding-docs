#pragma once
#include "CoreMinimal.h"
#include "EWhistleRank.h"
#include "MIACharacterAppearance.h"
#include "MIAEquipCostume.h"
#include "PauseUserWidget.h"
#include "MIACaptureCharaWidget.generated.h"

class AMIACaptureCharacter;

UCLASS(Blueprintable, EditInlineNew)
class MADEINABYSS_API UMIACaptureCharaWidget : public UPauseUserWidget {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    AMIACaptureCharacter* CaptureCharacter;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 ArrangementIndex;
    
    UMIACaptureCharaWidget();

    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool SetGenericCharaCapture(const FMIACharacterAppearance InAppearance, const FMIAEquipCostume InCostume, const TArray<int32>& InParts, const bool bIsPlayer, const bool bIsLoad, const EWhistleRank InWhistleRank, const bool bInSecondWhistle, const bool bInRoomWear);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetRuckId(const FMIAEquipCostume InCostume) const;
    
};

