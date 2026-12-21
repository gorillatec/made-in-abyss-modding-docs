#include "MIAAsyncLoadModularCharacter.h"
#include "MIAModularCharacterComponent.h"

UMIAAsyncLoadModularCharacter::UMIAAsyncLoadModularCharacter() {
}

UMIAAsyncLoadModularCharacter* UMIAAsyncLoadModularCharacter::AsyncChangeWhistle(UObject* WorldContextObject, UMIAModularCharacterComponent* modCharaComp, EWhistleRank whistleRank, bool bSecondWhistle) {
    auto* Task = NewObject<UMIAAsyncLoadModularCharacter>();
    TWeakObjectPtr<UMIAModularCharacterComponent> Target(modCharaComp);
    Task->ApplyParts = [Target, whistleRank, bSecondWhistle]() {
        if (Target.IsValid()) Target->BP_SyncChangeWhistle(whistleRank, bSecondWhistle);
    };
    if (WorldContextObject) Task->RegisterWithGameInstance(WorldContextObject);
    return Task;
}

UMIAAsyncLoadModularCharacter* UMIAAsyncLoadModularCharacter::AsyncChangePartsMesh(UObject* WorldContextObject, UMIAModularCharacterComponent* modCharaComp, const FMIACharacterAppearance Appearance, FMIAEquipCostume Costume, TArray<int32> miscAdditionalParts, bool inbNamed, bool inbRoomwear, EWhistleRank whistleRank, bool bSecondWhistle) {
    auto* Task = NewObject<UMIAAsyncLoadModularCharacter>();
    TWeakObjectPtr<UMIAModularCharacterComponent> Target(modCharaComp);
    Task->ApplyParts = [Target, Appearance, Costume, miscAdditionalParts, inbNamed, inbRoomwear, whistleRank, bSecondWhistle]() {
        if (Target.IsValid()) Target->BP_SyncChangePartsMesh(Appearance, Costume, miscAdditionalParts, inbNamed, inbRoomwear, whistleRank, bSecondWhistle);
    };
    if (WorldContextObject) Task->RegisterWithGameInstance(WorldContextObject);
    return Task;
}

UMIAAsyncLoadModularCharacter* UMIAAsyncLoadModularCharacter::AsyncChangeCostumeById(UObject* WorldContextObject, UMIAModularCharacterComponent* modCharaComp, const ECostumePart costumePart, int32 PartsId) {
    auto* Task = NewObject<UMIAAsyncLoadModularCharacter>();
    TWeakObjectPtr<UMIAModularCharacterComponent> Target(modCharaComp);
    Task->ApplyParts = [Target, costumePart, PartsId]() {
        if (Target.IsValid()) Target->BP_SyncChangeCostumeById(costumePart, PartsId);
    };
    if (WorldContextObject) Task->RegisterWithGameInstance(WorldContextObject);
    return Task;
}

void UMIAAsyncLoadModularCharacter::Activate() {
    if (ApplyParts) ApplyParts();
    ApplyParts = nullptr;
    Completed.Broadcast();
    SetReadyToDestroy();
}
