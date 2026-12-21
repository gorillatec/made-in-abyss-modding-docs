#include "MIAHoldingItemManagerComponent.h"
#include "MIAHoldingItemBase.h"
#include "MIAHoldingItemInfoSet.h"
#include "Engine/World.h"
#include "Components/SkeletalMeshComponent.h"
#include "GameFramework/Actor.h"
#include "MIAHoldingItemMontageInfoSet.h"

UMIAHoldingItemManagerComponent::UMIAHoldingItemManagerComponent(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->InfoSet = NULL;
    this->MontageInfoSet = NULL;
    this->CurrentHoldingItem = NULL;
    this->CurrentHeadLightItem = NULL;
    this->CurrentWhistleItem = NULL;
    this->TargetSkeletalMeshComp = NULL;
}

void UMIAHoldingItemManagerComponent::SetTargetSkeletalMeshComponent(USkeletalMeshComponent* MeshComp) {
    TargetSkeletalMeshComp = MeshComp;
}

void UMIAHoldingItemManagerComponent::SetOverrideAttachSocket(FName SocketName, FVector attachOffsetLoc, FRotator attachOffsetRot) {
    OverrideAttachLocation = attachOffsetLoc;
    OverrideAttachRotation = attachOffsetRot;
    OverrideAttachSocket = SocketName;
}

void UMIAHoldingItemManagerComponent::SetHide(bool bHide) {
}

UAnimMontage* UMIAHoldingItemManagerComponent::GetEquipMontage(int32 ItemId, bool bWantEuip, EMIAHoldingItemMontageType Type) const {
    if (!InfoSet || !MontageInfoSet) return nullptr;
    const auto* Item = InfoSet->Infos.FindByPredicate([ItemId](const FMIAHoldingItemInfo& Entry) {
        return Entry.ItemId == ItemId;
    });
    if (!Item) {
        const auto* Alias = InfoSet->SimilarInfos.FindByPredicate([ItemId](const FMIAHoldingItemSimilarInfo& Entry) {
            return Entry.ItemId == ItemId;
        });
        if (Alias) Item = InfoSet->Infos.FindByPredicate([Alias](const FMIAHoldingItemInfo& Entry) {
            return Entry.ItemId == Alias->SimilarItemId;
        });
    }
    if (!Item) return nullptr;
    FGameplayTag Key = Item->ItemTag;
    for (FGameplayTag Candidate = Key; Candidate.IsValid(); Candidate = Candidate.RequestDirectParent()) {
        if (const auto* Similar = MontageInfoSet->SimilarInfos.Find(Candidate)) {
            Key = Similar->SimilarTag;
            break;
        }
    }
    for (FGameplayTag Candidate = Key; Candidate.IsValid(); Candidate = Candidate.RequestDirectParent()) {
        const auto* Group = MontageInfoSet->Infos.Find(Candidate);
        if (!Group) continue;
        const FMIAHoldingItemMontageIndividualInfo* Choice = nullptr;
        switch (Type) {
        case EMIAHoldingItemMontageType::Normal: Choice = &Group->Normal; break;
        case EMIAHoldingItemMontageType::ClimbWall: Choice = &Group->ClimbWall; break;
        case EMIAHoldingItemMontageType::Rope: Choice = &Group->Rope; break;
        case EMIAHoldingItemMontageType::RopeAir: Choice = &Group->RopeAir; break;
        default: return nullptr;
        }
        return bWantEuip ? Choice->EquipMontage : Choice->UnequipMontage;
    }
    return nullptr;
}

AMIAHoldingItemBase* UMIAHoldingItemManagerComponent::GetCurrentHeadLightItem() const {
    return CurrentHeadLightItem;
}

void UMIAHoldingItemManagerComponent::DisableItem(FGameplayTag ItemTag, bool bDisable) {
}

void UMIAHoldingItemManagerComponent::Copy(const UMIAHoldingItemManagerComponent* sourceComp, bool bCopyHeadLight) {
    if (!sourceComp) return;
    const auto* SourceItem = sourceComp->CurrentHoldingItem;
    if (IsValid(SourceItem)) ChangeHoldingItem(SourceItem->GetItemId());
    // The retail manager copies its own hide flag regardless of bCopyHeadLight.
    const bool bHidden = IsValid(SourceItem) && SourceItem->IsHidden() &&
        !(sourceComp->EquippedRow.IsSet() && sourceComp->EquippedRow->bInitialHide);
    if (IsValid(CurrentHoldingItem) && !(EquippedRow.IsSet() && EquippedRow->bInitialHide)) {
        CurrentHoldingItem->SetActorHiddenInGame(bHidden);
    }
    if (IsValid(CurrentWhistleItem)) CurrentWhistleItem->SetActorHiddenInGame(bHidden);
    for (auto* Item : PassiveItems) if (IsValid(Item)) Item->SetActorHiddenInGame(bHidden);
    for (const auto& Entry : KeepEquippedItems) if (IsValid(Entry.Value)) Entry.Value->Hide(bHidden);
}

void UMIAHoldingItemManagerComponent::ChangeHoldingItem(int32 ItemId) {
    if (!InfoSet) return;
    const auto* Requested = InfoSet->Infos.FindByPredicate([ItemId](const FMIAHoldingItemInfo& Row) { return Row.ItemId == ItemId; });
    const auto* Alias = InfoSet->SimilarInfos.FindByPredicate([ItemId](const FMIAHoldingItemSimilarInfo& Row) { return Row.ItemId == ItemId; });
    if (!Requested && Alias) {
        Requested = InfoSet->Infos.FindByPredicate([Alias](const FMIAHoldingItemInfo& Row) { return Row.ItemId == Alias->SimilarItemId; });
    }
    if (!Requested && ItemId > 0) return;
    FMIAHoldingItemInfo Previous;
    if (EquippedRow.IsSet()) Previous = EquippedRow.GetValue();
    if (IsValid(CurrentHoldingItem)) CurrentHoldingItem->Hide(true);
    if (EquippedRow.IsSet()) OnDetachedDelegate.Broadcast(Previous);
    CurrentHoldingItem = nullptr;
    EquippedRow.Reset();
    if (!Requested) return;
    EquippedRow = *Requested;
    EquippedRow->ItemId = ItemId;
    auto* Item = SpawnedItems.FindRef(ItemId);
    if (!IsValid(Item)) Item = KeepEquippedItems.FindRef(ItemId);
    if (!IsValid(Item) && GetOwner() && GetWorld() && TargetSkeletalMeshComp) {
        UClass* ItemClass = Alias ? Alias->HoldingItemClass.Get() : nullptr;
        if (!ItemClass) ItemClass = Requested->HoldingItemClass.Get();
        if (ItemClass && ItemClass->IsChildOf(AMIAHoldingItemBase::StaticClass())) {
            FActorSpawnParameters Params;
            Params.Owner = GetOwner();
            Item = GetWorld()->SpawnActor<AMIAHoldingItemBase>(ItemClass, GetOwner()->GetActorTransform(), Params);
            if (Item) SpawnedItems.Add(ItemId, Item);
        }
    }
    if (IsValid(Item)) {
        CurrentHoldingItem = Item;
        Item->SetItemContext(ItemId, Requested->ItemTag);
        if (TargetSkeletalMeshComp) {
            Item->AttachToComponent(TargetSkeletalMeshComp, FAttachmentTransformRules::SnapToTargetNotIncludingScale, Requested->AttachSocketName);
            Item->SetActorRelativeLocation(Requested->AttachOffsetLocation);
            Item->SetActorRelativeRotation(Requested->AttachOffsetRotation);
        }
        Item->Hide(Requested->bInitialHide);
    }
    OnAttachedDelegate.Broadcast(EquippedRow.GetValue(), Previous);
}


