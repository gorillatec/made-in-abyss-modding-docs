#include "MIAGimmickHelperComponent.h"
#include "MIAPlayerBase.h"
#include "MIAGimmickBase.h"
#include "Components/PrimitiveComponent.h"
#include "MIAGimmickActionHelpInterface.h"
#include "MIAWidgetComponent.h"
#include "MIAGimmickInteractionComponent.h"
#include "MIAKaginematsuHelperComponent.h"
#include "MIAChangeMapHelperComponent.h"
#include "MIASeekerBase.h"
#include "Kismet/GameplayStatics.h"
#include "Components/CapsuleComponent.h"

UMIAGimmickHelperComponent::UMIAGimmickHelperComponent(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->RefChara = NULL;
    this->bDisableActionHelpCheck = false;
}

void UMIAGimmickHelperComponent::OnStateStart(FGameplayTagContainer inTags, FGameplayTagContainer inAddedTags) {
    RefreshGimmickHelp();
}

void UMIAGimmickHelperComponent::OnStateEnd(FGameplayTagContainer inTags, FGameplayTagContainer inRemovedTags) {
    RefreshGimmickHelp();
}

void UMIAGimmickHelperComponent::OnClosedOptionMenu() {
    RefreshGimmickHelp();
}

void UMIAGimmickHelperComponent::BP_SetActionHelp(EMIAGimmickActionHelpType helpType, UPrimitiveComponent* actionHelp, FVector2D renderOffset, bool bAttachPlayer, float attachPlayerOffsetHeight) {
    const int32 Slot = int32(helpType);
    if (Slot < 0 || Slot >= 9) return;
    HelpAnchor[Slot] = actionHelp;
    HelpHeight[Slot] = attachPlayerOffsetHeight;
    bHelpOnPlayer[Slot] = bAttachPlayer;
    if (!renderOffset.IsZero()) {
        if (auto* Widget = Cast<UMIAWidgetComponent>(actionHelp)) Widget->SetRenderOffset(renderOffset,true);
    }
}

void UMIAGimmickHelperComponent::BP_OnPlayerStateStart(const FGameplayTag& Tag) {
    PlayerStates.AddTag(Tag);
    for (int32 Slot=0; Slot<9; ++Slot) {
        auto* Anchor = HelpAnchor[Slot].Get();
        if (!Anchor || !Anchor->GetClass()->ImplementsInterface(UMIAGimmickActionHelpInterface::StaticClass())) continue;
        if (!IMIAGimmickActionHelpInterface::Execute_IsOpenedHelp(Anchor)) continue;
        IMIAGimmickActionHelpInterface::Execute_Hide(Anchor,false);
        if (bHelpOnPlayer[Slot]) Anchor->DetachFromComponent(FDetachmentTransformRules::KeepWorldTransform);
    }
}

void UMIAGimmickHelperComponent::BP_OnPlayerStateEnd(const FGameplayTag& Tag, bool bInterrupted) {
    if (bInterrupted || !Tag.IsValid() || !PlayerStates.HasTagExact(Tag)) return;
    PlayerStates.RemoveTag(Tag);
    auto* Player = Cast<AMIAPlayerBase>(RefChara);
    auto* Gimmick = Cast<AMIAGimmickBase>(GetOwner());
    auto* Interaction = Player ? Player->FindComponentByClass<UMIAGimmickInteractionComponent>() : nullptr;
    if (!Interaction || !Gimmick) return;
    for (uint8 Slot = 0; Slot < 3; ++Slot) {
        const auto* Contact = ContactActors.Find(Slot);
        if (Contact && Contact->Get() == Player) {
            RefChara = nullptr;
            Interaction->AddGimmick(Gimmick,true);
            Player->BP_ShowActionHelp();
            break;
        }
    }
}

bool UMIAGimmickHelperComponent::BP_OnLeftCollision(AActor* OtherActor, UPrimitiveComponent* OtherComp, uint8 SlotNo) {
    const auto* Entry = ContactActors.Find(SlotNo);
    if (!Entry || Entry->Get() != OtherActor) return false;
    ContactActors.Remove(SlotNo);
    if (!ContactActors.Num()) RefChara = nullptr;
    return true;
}

bool UMIAGimmickHelperComponent::BP_OnEnteredCollision(AActor* OtherActor, UPrimitiveComponent* OtherComp, uint8 SlotNo) {
    auto* Player = Cast<AMIAPlayerBase>(OtherActor);
    if (!Player || !OtherComp) return false;
    RefChara = Player;
    ContactActors.Add(SlotNo, OtherActor);
    return true;
}

bool UMIAGimmickHelperComponent::BP_IsInteractableNow(AActor* Actor, EGimmickInput inInput) {
    const auto* Object = Cast<AMIAGimmickBase>(GetOwner());
    return Actor && Object && !bRoutingAction && Object->IsInteractable(inInput);
}

bool UMIAGimmickHelperComponent::BP_Interact(AActor* Actor, EGimmickInput gimmickInput) {
    if (!BP_IsInteractableNow(Actor, gimmickInput)) return false;
    TGuardValue<bool> Guard(bRoutingAction,true);
    return CastChecked<AMIAGimmickBase>(GetOwner())->Interact(Actor,gimmickInput);
}

UPrimitiveComponent* UMIAGimmickHelperComponent::GetHelpAnchor(uint8 Slot) const {
    auto* Anchor = Slot < 9 ? HelpAnchor[Slot].Get() : nullptr;
    return Anchor && Anchor->GetClass()->ImplementsInterface(UMIAGimmickActionHelpInterface::StaticClass()) ? Anchor : nullptr;
}

void UMIAGimmickHelperComponent::HideGimmickHelp(bool bImmediately) {
    for (uint8 Slot = 0; Slot < 9; ++Slot) {
        auto* Anchor = GetHelpAnchor(Slot);
        if (!Anchor || !IMIAGimmickActionHelpInterface::Execute_IsOpenedHelp(Anchor)) continue;
        IMIAGimmickActionHelpInterface::Execute_Hide(Anchor, bImmediately);
        if (bHelpOnPlayer[Slot]) Anchor->DetachFromComponent(FDetachmentTransformRules::KeepWorldTransform);
    }
}

bool UMIAGimmickHelperComponent::IsGimmickHelpGrayed(uint8 Slot) const {
    auto* Anchor = GetHelpAnchor(Slot);
    return Anchor && IMIAGimmickActionHelpInterface::Execute_IsGrayoutHelp(Anchor);
}

void UMIAGimmickHelperComponent::GrayGimmickHelp(uint8 Slot, bool bFlag) {
    if (auto* Anchor = GetHelpAnchor(Slot)) IMIAGimmickActionHelpInterface::Execute_GrayoutHelp(Anchor, bFlag);
}

bool UMIAGimmickHelperComponent::IsGimmickHelpBusy(AMIASeekerBase* Seeker) const {
    if (!Seeker) return false;
    FGameplayTagContainer Owned;
    Seeker->GetOwnedGameplayTags(Owned);
    FGameplayTagContainer Ignored;
    auto Ignore = [&Ignored](const TCHAR* Name) {
        const auto Tag = FGameplayTag::RequestGameplayTag(FName(Name), false);
        if (Tag.IsValid()) Ignored.AddTag(Tag);
    };
    Ignore(TEXT("Flag.Seeker.Staggering"));
    Ignore(TEXT("Flag.Seeker.LookingDown"));
    Ignore(TEXT("State.AbyssCursing"));
    Ignore(TEXT("State.Falling"));
    Ignore(TEXT("State.Jumping.Start"));
    const bool bChangeMap = IsA(UMIAChangeMapHelperComponent::StaticClass());
    if (bChangeMap) Ignore(TEXT("State.Climbing"));
    if (bChangeMap || IsA(UMIAKaginematsuHelperComponent::StaticClass())) {
        Ignore(TEXT("DetrimentalEffect.Player.Injured.Arm"));
        Ignore(TEXT("DetrimentalEffect.Player.Injured.Leg"));
    }
    Owned.RemoveTags(Ignored);
    for (const TCHAR* Name : {TEXT("Action"), TEXT("State"), TEXT("DetrimentalEffect.Player.Injured.Arm"),
        TEXT("DetrimentalEffect.Player.Injured.Leg"), TEXT("Flag.IsInSequencer"), TEXT("Flag.Player.OverWeight")}) {
        if (Owned.HasTag(FGameplayTag::RequestGameplayTag(FName(Name), false))) return true;
    }
    return false;
}

void UMIAGimmickHelperComponent::ShowGimmickHelp(uint8 Slot, EGimmickInput Input, const FText& Message, bool bEnabled, AActor* InActor) {
    auto* Anchor = GetHelpAnchor(Slot);
    if (!Anchor) return;
    auto* Seeker = Cast<AMIASeekerBase>(InActor ? InActor : RefChara);
    if (Seeker && Seeker->GetIsDead()) return;
    if (Seeker && IsA(UMIAKaginematsuHelperComponent::StaticClass())) {
        for (const TCHAR* Name : {TEXT("State.Roping"), TEXT("State.RegRope"), TEXT("Action.Rope.Set"),
            TEXT("Action.Rope.Remove.Below"), TEXT("Action.Rope.Remove.Top"), TEXT("Action.Rope.Mantling.BottomDown"),
            TEXT("Action.Rope.Mantling.BottomUp"), TEXT("Action.Rope.Mantling.TopDown"), TEXT("Action.Rope.Mantling.TopUp"),
            TEXT("Action.Haken.Set"), TEXT("State.Climbing"), TEXT("Action.Climb")}) {
            if (Seeker->HasGameplayTag(FGameplayTag::RequestGameplayTag(FName(Name), false))) return;
        }
    }
    if (!IMIAGimmickActionHelpInterface::Execute_IsOpenedHelp(Anchor)) {
        IMIAGimmickActionHelpInterface::Execute_Show(Anchor, Input, Message);
        if (bHelpOnPlayer[Slot] && Seeker && Seeker->GetRootComponent() && Seeker->GetCapsuleComponent()) {
            Anchor->SetRelativeLocation(FVector(0.f, 0.f, HelpHeight[Slot] - Seeker->GetCapsuleComponent()->GetUnscaledCapsuleHalfHeight()));
            Anchor->AttachToComponent(Seeker->GetRootComponent(), FAttachmentTransformRules::KeepRelativeTransform);
        }
    }
    const bool bGray = !bEnabled || IsGimmickHelpBusy(Seeker);
    if (IsGimmickHelpGrayed(Slot) != bGray) GrayGimmickHelp(Slot, bGray);
}

void UMIAGimmickHelperComponent::RefreshGimmickHelp() {
    auto* World = GetWorld();
    auto* Player = World ? Cast<AMIAPlayerBase>(UGameplayStatics::GetPlayerPawn(World, 0)) : nullptr;
    if (!Player) return;
    HideGimmickHelp(Player->HasGameplayTag(FGameplayTag::RequestGameplayTag(TEXT("Action.Use.BulletinShip"), false)));
    if (bDisableActionHelpCheck || IsGimmickHelpBusy(Player) || !ContactActors.Num()) return;
    auto* Interaction = Player->GetGimmickInteractionComponent();
    auto* Collision = Interaction ? Cast<UPrimitiveComponent>(Interaction->GetInteractionCollision()) : nullptr;
    if (!Collision) return;
    for (uint8 Slot = 0; Slot < 3; ++Slot) {
        const auto* Contact = ContactActors.Find(Slot);
        if (Contact && Contact->Get() == Player) RecheckGimmickSlot(Slot, Player, Collision);
    }
}
