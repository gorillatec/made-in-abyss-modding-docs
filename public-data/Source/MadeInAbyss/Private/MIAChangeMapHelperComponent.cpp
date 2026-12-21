#include "MIAChangeMapHelperComponent.h"
#include "MIAPlayerBase.h"
#include "MIADatabaseFunctionLibrary.h"
#include "EGimmickInput.h"

UMIAChangeMapHelperComponent::UMIAChangeMapHelperComponent(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->GotoMapNo = 60;
    this->GoToMapPoint = 0;
    this->bUseMapName = true;
    this->NextMapNo = 60;
    this->NextMapPoint = 0;
    this->bIsDecided = false;
    this->bIsTravel = true;
}

void UMIAChangeMapHelperComponent::MoveDecided() {
    if (auto* Player = Cast<AMIAPlayerBase>(RefChara)) Player->TryActivateAbilityByTag(FGameplayTag::RequestGameplayTag(TEXT("State.Interacting.Gimmick"),false));
    NextMapNo = GotoMapNo;
    NextMapPoint = GoToMapPoint;
    bIsDecided = true;
}

bool UMIAChangeMapHelperComponent::CheckEnteredCollision(AActor* OtherActor, UPrimitiveComponent* OtherComp) {
    auto* Player = Cast<AMIAPlayerBase>(OtherActor);
    if (bIsDecided) {
        HideGimmickHelp(false);
        return false;
    }
    const FText Prompt = bUseMapName
        ? FText::Format(HelpText_NextMap, UMIADatabaseFunctionLibrary::GetMIAMapName(GotoMapNo, GoToMapPoint))
        : HelpText_MoveInMap;
    ShowGimmickHelp(0, EGimmickInput::AltAction, Prompt, true, Player);
    if (IsGimmickHelpGrayed(0) && Player && !Player->ASIsBusy(true, false)) GrayGimmickHelp(0, false);
    return true;
}


