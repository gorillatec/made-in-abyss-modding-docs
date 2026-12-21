#include "MIASetupItemManager.h"
#include "MIAGameInstance.h"
#include "MIAGimmickBase.h"

UMIASetupItemManager::UMIASetupItemManager() {
}

void UMIASetupItemManager::RemoveGimmickItem(AMIAGimmickBase* Gimmick) {
    GimmickItemInfos.Remove(Gimmick);
}

void UMIASetupItemManager::RegisterUsedImpressionBox(AActor* Actor) {
    if (IsValid(Actor)) UsedBoxPaths.Add(FName(*Actor->GetPathName()));
}

bool UMIASetupItemManager::IsUsedImpressionBox(AActor* Actor) const {
    return IsValid(Actor) && UsedBoxPaths.Contains(FName(*Actor->GetPathName()));
}

UMIASetupItemManager* UMIASetupItemManager::GetSetupItemManager() {
    auto* Game = UMIAGameInstance::GetGameInstance();
    return Game ? Game->SetupItemManager : nullptr;
}

void UMIASetupItemManager::AddGimmickItem(AMIAGimmickBase* Gimmick) {
    if (IsValid(Gimmick)) GimmickItemInfos.FindOrAdd(Gimmick);
}


