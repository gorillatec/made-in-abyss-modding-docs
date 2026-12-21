#include "MIACaptureCharacter.h"
#include "MIABloodyExpressionComponent.h"
#include "MIAHoldingItemManagerComponent.h"
#include "MIAModularCharacterComponent.h"
#include "MIAAnimAIBase.h"
#include "MIAStatusFunctionLibrary.h"
#include "Components/SkeletalMeshComponent.h"
#include "Components/SceneCaptureComponent.h"
#include "MIAHoldingItemBase.h"

AMIACaptureCharacter::AMIACaptureCharacter(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->ModCharaComponent = CreateDefaultSubobject<UMIAModularCharacterComponent>(TEXT("ModularCharacterComponent"));
    this->HoldingItemManagerComponent = CreateDefaultSubobject<UMIAHoldingItemManagerComponent>(TEXT("HoldingItemManagerComponent"));
    this->BloodyExpressionComponent = CreateDefaultSubobject<UMIABloodyExpressionComponent>(TEXT("BloodyExpressionComponent"));
    this->bIsLoading = false;
    this->bFixed = false;
    this->bBleeding = false;
    this->GeneratedCharaId = 0;
    this->bGeneratedNamed = false;
    this->bGeneratedPlayer = false;
    this->GeneratedWhistleRank = EWhistleRank::WR_None;
    this->bGeneratedSecondWhistle = false;
    this->bGeneratedRoomWear = false;
    this->ReqCharaId = 0;
    this->bReqNamed = false;
    this->bReqPlayer = false;
    this->ReqWhistleRank = EWhistleRank::WR_None;
    this->bReqSecondWhistle = false;
    this->bReqRoomWear = false;
    this->SeekerIdleWalkRun = NULL;
    this->SeekerIdleWalkRun_Bkpk = NULL;
}


FMIAEquipCostume AMIACaptureCharacter::SetRuckId(const FMIAEquipCostume InCostume, const int32 RuckId) {
    auto Out = InCostume;
    if (Out.EquipmentParts.IsValidIndex(5)) Out.EquipmentParts[5] = RuckId;
    return Out;
}

void AMIACaptureCharacter::SetRequestToGeneratedInfo() {
    GeneratedCharaId = ReqCharaId;
    GeneratedAppearance = ReqAppearance;
    GeneratedCostume = ReqCostume;
    GeneratedAdditionalParts = ReqAdditionalParts;
    bGeneratedNamed = bReqNamed;
    bGeneratedPlayer = bReqPlayer;
    GeneratedWhistleRank = ReqWhistleRank;
    bGeneratedSecondWhistle = bReqSecondWhistle;
    bGeneratedRoomWear = bReqRoomWear;
}

void AMIACaptureCharacter::SetRequestInfo(const FMIACharacterAppearance InAppearance, const FMIAEquipCostume InCostume, const TArray<int32>& InParts, const bool bInNamed, const int32 InCharaId, const bool bInPlayer, const EWhistleRank InWhistleRank, const bool bInSecondWhistle, const bool bInRoomWear) {
    ReqCharaId = InCharaId;
    ReqAppearance = InAppearance;
    ReqCostume = InCostume;
    ReqAdditionalParts = InParts;
    bReqNamed = bInNamed;
    bReqPlayer = bInPlayer;
    ReqWhistleRank = InWhistleRank;
    bReqSecondWhistle = bInSecondWhistle;
    bReqRoomWear = bInRoomWear;
}

void AMIACaptureCharacter::SetIdleWalkRun(UBlendSpaceBase* Asset) {
    auto* Anim = GetMesh() ? Cast<UMIAAnimAIBase>(GetMesh()->GetAnimInstance()) : nullptr;
    if (Anim && Asset && Anim->IdleWalkRun != Asset) {
        Anim->IdleWalkRun = Asset;
        GetMesh()->InitAnim(true);
    }
}

void AMIACaptureCharacter::SetGeneratedInfo(const FMIACharacterAppearance InAppearance, const FMIAEquipCostume InCostume, const TArray<int32>& InParts, const bool bInNamed, const int32 InCharaId, const bool bInPlayer, const EWhistleRank InWhistleRank, const bool bInSecondWhistle, const bool bInRoomWear) {
    GeneratedCharaId = InCharaId;
    GeneratedAppearance = InAppearance;
    GeneratedCostume = InCostume;
    GeneratedAdditionalParts = InParts;
    bGeneratedNamed = bInNamed;
    bGeneratedPlayer = bInPlayer;
    GeneratedWhistleRank = InWhistleRank;
    bGeneratedSecondWhistle = bInSecondWhistle;
    bGeneratedRoomWear = bInRoomWear;
}

void AMIACaptureCharacter::SetFixedFlag(const bool bFlag) {
    bFixed = bFlag;
}

bool AMIACaptureCharacter::SetBleedingFlag(const bool bFlag) {
    bBleeding = bFlag;
    return true;
}

bool AMIACaptureCharacter::SetBleeding() {
    if (BloodyExpressionComponent) BloodyExpressionComponent->BleedOnOff(bBleeding, true,true,true,true,0.f);
    return true;
}




void AMIACaptureCharacter::OnDetachedHoldingItem(const FMIAHoldingItemInfo& detachedItemInfo) {
    const FGameplayTag HeadLightTag = FGameplayTag::RequestGameplayTag(TEXT("Item.Accessory.HeadLight"), false);
    if (!HeadLightTag.IsValid() || !detachedItemInfo.ItemTag.MatchesTag(HeadLightTag) || !HoldingItemManagerComponent) return;
    auto* Light = HoldingItemManagerComponent->GetCurrentHeadLightItem();
    if (!Light) return;
    if (auto* Capture = FindComponentByClass<USceneCaptureComponent>()) Capture->ShowOnlyActors.RemoveSingleSwap(Light);
}

void AMIACaptureCharacter::OnCompletedModularCharacter() {
    if (!HoldingItemManagerComponent || !HoldingItemManagerComponent->CurrentWhistleItem) return;
    if (auto* Capture = FindComponentByClass<USceneCaptureComponent>()) {
        Capture->ShowOnlyActors.AddUnique(HoldingItemManagerComponent->CurrentWhistleItem);
    }
}

void AMIACaptureCharacter::OnAttachedHoldingItem(const FMIAHoldingItemInfo& currentItemInfo, const FMIAHoldingItemInfo& prevItemInfo) {
    const FGameplayTag HeadLightTag = FGameplayTag::RequestGameplayTag(TEXT("Item.Accessory.HeadLight"), false);
    if (!HeadLightTag.IsValid() || !currentItemInfo.ItemTag.MatchesTag(HeadLightTag) || !HoldingItemManagerComponent) return;
    auto* Light = HoldingItemManagerComponent->GetCurrentHeadLightItem();
    if (!Light) return;
    if (auto* Capture = FindComponentByClass<USceneCaptureComponent>()) Capture->ShowOnlyActors.AddUnique(Light);
}


bool AMIACaptureCharacter::IsSameRequest() const {
    return GeneratedCharaId == ReqCharaId && GeneratedAdditionalParts == ReqAdditionalParts &&
        !UMIAStatusFunctionLibrary::NotEqual_CharacterAppearance(GeneratedAppearance, ReqAppearance) &&
        !UMIAStatusFunctionLibrary::NotEqual_EquipCostume(GeneratedCostume, ReqCostume) &&
        bGeneratedPlayer == bReqPlayer && bGeneratedNamed == bReqNamed &&
        GeneratedWhistleRank == ReqWhistleRank && bGeneratedRoomWear == bReqRoomWear &&
        bGeneratedSecondWhistle == bReqSecondWhistle;
}





