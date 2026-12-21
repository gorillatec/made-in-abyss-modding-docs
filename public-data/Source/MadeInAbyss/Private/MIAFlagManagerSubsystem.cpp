#include "MIAFlagManagerSubsystem.h"
#include "MIAMonsterInfomation.h"
#include "MIADatabaseFunctionLibrary.h"
#include "MIAGameInstance.h"
#include "MIAPictureBookInfo.h"
#include "LibUtilities.h"
#include "MIAMapInfomation.h"
#include "MIAFishInfomation.h"

namespace { int32 EncounterIndex(int32 MonsterID); }
namespace MIABookFlags {
bool Read(const TArray<uint8>& Bytes, int32 Index) {
    return Index >= 0 && Bytes.IsValidIndex(Index / 8) && (Bytes[Index / 8] & (1u << (Index & 7)));
}

void Write(TArray<uint8>& Bytes, int32 Index, bool bSet) {
    if (Index < 0 || !Bytes.IsValidIndex(Index / 8)) return;
    const uint8 Mask = uint8(1u << (Index & 7));
    if (bSet) Bytes[Index / 8] |= Mask;
    else Bytes[Index / 8] &= ~Mask;
}

int32 FishIndex(int32 ID) {
    return ID / 10 % 100;
}

bool KnowsFloor(const FMIAMonsterCollectInfo& Record, int32 Floor) {
    if (Floor == 9) return (Record.Infomation & 1) != 0;
    return uint32(Floor) < 8 && (Record.HabitatFloor & (1u << Floor)) != 0;
}

void AddFloor(FMIAMonsterCollectInfo& Record, int32 Floor) {
    if (uint32(Floor) < 8) Record.HabitatFloor |= uint8(1u << Floor);
    Record.Infomation |= 5;
}

void AddHabitat(FMIAMonsterCollectInfo& Record, int32 Index) {
    Record.Habitat |= int32(1u << (Index & 31));
    Record.Infomation |= 6;
}

int32 RequiredFeatures(const FMIAPictureBookInfo& Book) {
    int32 Last = 0;
    for (int32 I = 0; I < Book.Features.Num(); ++I) {
        if (Book.Features[I].ReleaseVal == 0) Last = I;
    }
    return Last;
}

int32 Roll(int32 Count) {
    const float Unit = float(FMath::Rand()) * (1.f / RAND_MAX);
    return FMath::Min(Count - 1, FMath::TruncToInt(Unit * Count));
}

void Shuffle(TArray<int32>& Values) {
    for (int32 I = 0; I < Values.Num(); ++I) Values.Swap(I, I + Roll(Values.Num() - I));
}
}

UMIAFlagManagerSubsystem::UMIAFlagManagerSubsystem() {
    this->OrthPlaceReleaseFlag = 0;
    this->RisingLoadActivateFlag = 0;
    this->CaveUnionWhistle = 0;
    this->MiningRelicCounter = 0;
}

void UMIAFlagManagerSubsystem::UpdateNewDisplay(const EShopKind eKind) {
    const int32 Slot = int32(eKind);
    if (auto* Game = UMIAGameInstance::GetGameInstance()) {
        if (!ShopDisplayWhistles.IsValidIndex(Slot)) ShopDisplayWhistles.SetNumZeroed(Slot + 1);
        ShopDisplayWhistles[Slot] = uint8(Game->PlayerAttribute.Whistle);
    }
}

void UMIAFlagManagerSubsystem::UpdateCaveUnionRank() {
    if (auto* Game = UMIAGameInstance::GetGameInstance()) CaveUnionWhistle = FMath::Max(CaveUnionWhistle, uint8(Game->PlayerAttribute.Whistle));
}

void UMIAFlagManagerSubsystem::UnmarkPoint(const int32 MapId, const EMappingPointType PointType, const int32 PointIndex) {
    const int32 Map = FMath::Min(51, MapId);
    const int32 Slot = static_cast<int32>(PointType) - 1;
    if (!MappingInfos.IsValidIndex(Map) || !MappingInfos[Map].MarkingInfos.IsValidIndex(Slot)) return;
    auto& Points = MappingInfos[Map].MarkingInfos[Slot].Points;
    Points.RemoveAll([PointIndex](const FMIAMarkingPointInfo& Point) { return Point.PointIndex == PointIndex; });
}

void UMIAFlagManagerSubsystem::TriggerRisingLoad(const int32 Floor) {
    if (uint32(Floor) >= 32) return;
    RisingLoadActivateFlag |= int32(1u << Floor);
    ULibUtilities::UnlockAchievement(30);
    if ((RisingLoadActivateFlag & 0x3e) == 0x3e) ULibUtilities::UnlockAchievement(31);
}

void UMIAFlagManagerSubsystem::SyntheticFlagOn(const int32 ID) {
    MIABookFlags::Write(SyntheticItemFlags, UMIADatabaseFunctionLibrary::GetSynthesizeItemIndex(ID), true);
}

void UMIAFlagManagerSubsystem::StageFlagOn(const int32 ID) {
    MIABookFlags::Write(StageEnterFlags, ID, true);
    MIABookFlags::Write(StageCrossFlags, ID, true);
    const auto Map = UMIADatabaseFunctionLibrary::GetMIAMapInfomation(ID, 0);
    if (Map.ID) {
        EnteredFloors |= 1u << (Map.Floor & 31);
        if (Map.Floor >= 1 && Map.Floor <= 5) ULibUtilities::UnlockAchievement(Map.Floor + 11);
    }
    int32 Count = 0;
    for (int32 Stage = 1; Stage <= 50; ++Stage) if (IsEnteredStage(Stage)) ++Count;
    if (Count >= 40) ULibUtilities::UnlockAchievement(17);
}

void UMIAFlagManagerSubsystem::SetShopDisplayWhistle(const EShopKind eKind, const EWhistleRank Whistle, const bool bForce) {
    const int32 Index = int32(eKind);
    if (ShopDisplayWhistles.IsValidIndex(Index) && (bForce || uint8(Whistle) > ShopDisplayWhistles[Index])) {
        ShopDisplayWhistles[Index] = uint8(Whistle);
    }
}

void UMIAFlagManagerSubsystem::SetReleaseMonsterWeakness(const int32 ID, const int32 Index) {
    const int32 Slot = EncounterIndex(ID);
    if (MonsterCollectInfos.IsValidIndex(Slot)) MonsterCollectInfos[Slot].Weakness |= uint8(1u << (Index & 31));
}

void UMIAFlagManagerSubsystem::SetOrthPlaceRelease(const EOrthSelectPlace Place, const bool bFlag) {
    const uint32 Mask = 1u << (uint8(Place) & 31);
    if (bFlag) OrthPlaceReleaseFlag |= int32(Mask);
    else OrthPlaceReleaseFlag &= ~int32(Mask);
}

void UMIAFlagManagerSubsystem::SetOrthPlaceEventMark(const EOrthSelectPlace Place, const EMappingEventType Type) {
    if (OrthPlaceEventTypes.IsValidIndex(int32(Place))) OrthPlaceEventTypes[int32(Place)] = Type;
}

void UMIAFlagManagerSubsystem::SetMappingLink(const int32 MapId0, const int32 MapId1, const int32 MapPoint) {
    if (IsMappingLink(MapId0, MapId1, MapPoint)) return;
    // The search orders the IDs. The native constructor stores the caller's order.
    FMIAMappingLinkInfo Link;
    Link.MapId0 = MapId0;
    Link.MapId1 = MapId1;
    Link.MapPoint = MapPoint;
    MappingLinkInfos.Add(Link);
}


namespace {
int32 EncounterIndex(int32 MonsterID) {
    const UDataTable* Table = LoadObject<UDataTable>(nullptr,
        TEXT("/Game/MadeInAbyss/Core/Database/DT_MonsterInfomation.DT_MonsterInfomation"));
    const FName Key(*FString::Printf(TEXT("Mons_%04d"), MonsterID));
    const auto* Row = Table ? Table->FindRow<FMIAMonsterInfomation>(Key, TEXT("Encounter"), false) : nullptr;
    return Row ? Row->CollectIndex : INDEX_NONE;
}
}

void UMIAFlagManagerSubsystem::SetEncounteMonster(const int32 ID) {
    const int32 Index = EncounterIndex(ID);
    if (MonsterCollectInfos.IsValidIndex(Index)) MonsterCollectInfos[Index].Encounter = true;
}

void UMIAFlagManagerSubsystem::SetCaveUnionWhistle(const EWhistleRank Whistle, const bool bForce) {
    if (bForce || uint8(Whistle) > CaveUnionWhistle) CaveUnionWhistle = uint8(Whistle);
}

void UMIAFlagManagerSubsystem::ReturnOrth() {
    for (auto& Bits : StageCrossFlags) Bits = 0;
    MappingStampInfo.StampInfos.Init(FMIAMarkingStampInfo(), 99);
}

void UMIAFlagManagerSubsystem::ReleaseRecipe(const int32 ID) {
    MIABookFlags::Write(RecipeReleaseFlags, UMIADatabaseFunctionLibrary::GetCookingRecipeIndex(ID), true);
}

void UMIAFlagManagerSubsystem::ReleaseProtistAllInfo(const int32 ID) {
    if (ID > 1999) {
        const int32 Bit = ID / 10 % 100;
        if (Bit/8 >= FishReleaseFlags.Num()) FishReleaseFlags.SetNumZeroed(Bit/8+1);
        FishReleaseFlags[Bit/8] |= 1 << (Bit & 7);
        return;
    }
    const auto Info = UMIADatabaseFunctionLibrary::GetMIAMonsterInfomation(ID);
    if (!Info.ID || Info.CollectIndex < 0 || Info.CollectIndex > 65535) return;
    if (!MonsterCollectInfos.IsValidIndex(Info.CollectIndex)) MonsterCollectInfos.SetNum(Info.CollectIndex+1);
    auto& State = MonsterCollectInfos[Info.CollectIndex];
    State.Encounter = true;
    State.Infomation = State.HabitatFloor = State.Weakness = State.FeatureStep = 255;
    State.Habitat = -1;
}

void UMIAFlagManagerSubsystem::ReleaseFish(const int32 ID) {
    for (int32 Alias : UMIADatabaseFunctionLibrary::GetSameFishList(ID)) {
        MIABookFlags::Write(FishReleaseFlags, MIABookFlags::FishIndex(Alias), true);
    }
}

void UMIAFlagManagerSubsystem::ReleasedAllPictureBook() {
    for (int32 ID : UMIADatabaseFunctionLibrary::GetPictureBookList(EPBCategory::PBC_Enemy)) {
        if (ID >= 2000) ReleaseFish(ID);
        else CollectMonsterInfo(ID);
    }
    for (int32 ID : UMIADatabaseFunctionLibrary::GetPictureBookList(EPBCategory::PBC_Character)) {
        const int32 Slot = UMIADatabaseFunctionLibrary::GetCharacterIndex(ID);
        if (!CharaReleaseInfos.IsValidIndex(Slot)) continue;
        const auto Book = UMIADatabaseFunctionLibrary::GetMIAPictureBookInfo(ID);
        for (int32 I = 0; I < Book.Features.Num(); ++I) CharaReleaseInfos[Slot] |= uint8(1u << (I & 31));
    }
    for (bool bRelic : {true, false}) {
        for (int32 ID : UMIADatabaseFunctionLibrary::GetPictureBookItemList(bRelic)) {
            if (UMIADatabaseFunctionLibrary::GetMIAItemInfomation(ID).ID) ObtainItemFlagOn(ID);
        }
    }
}

void UMIAFlagManagerSubsystem::ReleaseCollectMonsterInfo(const int32 ID, const ECollectInfoKind Kind, const int32 Work, const bool bSkillPoint) {
    const auto Info = UMIADatabaseFunctionLibrary::GetMIAMonsterInfomation(ID);
    if (!Info.ID || !MonsterCollectInfos.IsValidIndex(Info.CollectIndex)) return;
    auto& Record = MonsterCollectInfos[Info.CollectIndex];
    if (Kind == ECollectInfoKind::CIK_Floor) {
        MIABookFlags::AddFloor(Record, FMath::Clamp(Work, 1, 5));
        return;
    }
    Record.Infomation |= uint8(1u << (uint8(Kind) & 31)) | 4;
    if (Kind == ECollectInfoKind::CIK_Habitat) {
        for (int32 I = 0; I < Info.Habitat.Num(); ++I) {
            if (Info.Habitat[I] == Work) MIABookFlags::AddHabitat(Record, I);
        }
    } else if (Kind == ECollectInfoKind::CIK_Feature) {
        ++Record.FeatureStep;
    }
}

void UMIAFlagManagerSubsystem::ReleaseCharacter(const int32 ID, const int32 Features) {
    const int32 Index = UMIADatabaseFunctionLibrary::GetCharacterIndex(ID);
    if (!CharaReleaseInfos.IsValidIndex(Index)) return;
    const auto Book = UMIADatabaseFunctionLibrary::GetMIAPictureBookInfo(ID);
    if (!Book.ID) return;
    auto& Bits = CharaReleaseInfos[Index];
    if (!Bits) {
        for (int32 I = 0; I < Book.Features.Num(); ++I) {
            if (!Book.Features[I].ReleaseVal) Bits |= uint8(1u << (I & 31));
        }
    }
    if (Book.Features.IsValidIndex(Features)) Bits |= uint8(1u << (Features & 31));
}

void UMIAFlagManagerSubsystem::ObtainItemFlagOn(const int32 ID) {
    const int32 Index = UMIADatabaseFunctionLibrary::GetItemIndex(ID);
    if (Index >= 0 && ItemObtainFlags.IsValidIndex(Index / 8)) ItemObtainFlags[Index / 8] |= 1u << (Index & 7);
}

void UMIAFlagManagerSubsystem::NewSynthesizedItemFlagOff(const int32 ID) {
    MIABookFlags::Write(SyntheticItemNewFlags, UMIADatabaseFunctionLibrary::GetSynthesizeItemIndex(ID), false);
}

void UMIAFlagManagerSubsystem::NewRecipeFlagOff(const int32 ID) {
    const int32 Index = UMIADatabaseFunctionLibrary::GetCookingRecipeIndex(ID);
    if (Index >= 0 && RecipeNewFlags.IsValidIndex(Index / 8)) RecipeNewFlags[Index / 8] &= ~(1u << (Index & 7));
}

void UMIAFlagManagerSubsystem::NewQuestFlagOff(const int32 ID) {
    const int32 Index = ID;
    if (Index >= 0 && QuestNewFlags.IsValidIndex(Index / 8)) QuestNewFlags[Index / 8] &= ~(1u << (Index & 7));
}

void UMIAFlagManagerSubsystem::NewPictureBookFlagOff(const EPBCategory Category, const int32 ID) {
    if (Category == EPBCategory::PBC_Enemy) {
        if (ID >= 2000) { MIABookFlags::Write(PBFishNewFlags, MIABookFlags::FishIndex(ID), false); }
        else { MIABookFlags::Write(PBMonsterNewFlags, EncounterIndex(ID), false); }
    } else if (Category == EPBCategory::PBC_Character) {
        MIABookFlags::Write(PBCharaNewFlags, UMIADatabaseFunctionLibrary::GetCharacterIndex(ID), false);
    } else {
        MIABookFlags::Write(PBItemNewFlags, UMIADatabaseFunctionLibrary::GetItemIndex(ID), false);
    }
}

void UMIAFlagManagerSubsystem::NewItemFlagOff(const int32 ID) {
    const int32 Index = UMIADatabaseFunctionLibrary::GetItemIndex(ID);
    if (Index >= 0 && ItemNewFlags.IsValidIndex(Index / 8)) ItemNewFlags[Index / 8] &= ~(1u << (Index & 7));
}

void UMIAFlagManagerSubsystem::MarkPoint(const int32 MapId, const EMappingPointType PointType, const int32 PointIndex, const FVector& Location, const bool bUndiscovered, const int32 GoToMapId, const int32 GoToMapPoint, int32& RemoveIndex, FMIAMarkingPointInfo& PointInfo, bool& bNew) {
    const int32 Map = FMath::Min(51, MapId);
    const int32 Slot = static_cast<int32>(PointType) - 1;
    if (Slot >= 4 || !MappingInfos.IsValidIndex(Map) || !MappingInfos[Map].MarkingInfos.IsValidIndex(Slot)) return;
    auto& Marking = MappingInfos[Map].MarkingInfos[Slot];
    RemoveIndex = INDEX_NONE;
    for (auto& Existing : Marking.Points) {
        if (Existing.PointIndex != PointIndex) continue;
        if (Existing.bUndiscovered) Existing.bUndiscovered = bUndiscovered;
        PointInfo = Existing;
        bNew = false;
        return;
    }
    FMIAMarkingPointInfo Entry;
    Entry.MappingPointType = Marking.MappingPointType;
    Entry.PointIndex = PointIndex;
    Entry.Location = Location;
    Entry.bUndiscovered = bUndiscovered;
    Entry.GoToMapId = GoToMapId;
    Entry.GoToMapPoint = GoToMapPoint;
    Marking.Points.Add(Entry);
    PointInfo = Entry;
    bNew = true;
}

bool UMIAFlagManagerSubsystem::IsTriggeredRisingLoad(const int32 Floor) const {
    return uint32(Floor) < 32 && (uint32(RisingLoadActivateFlag) & (1u << Floor)) != 0;
}

bool UMIAFlagManagerSubsystem::IsSynthesizedItem(const int32 ID) const {
    return MIABookFlags::Read(SyntheticItemFlags, UMIADatabaseFunctionLibrary::GetSynthesizeItemIndex(ID));
}

bool UMIAFlagManagerSubsystem::IsReleasedRecipe(const int32 ID) const {
    return MIABookFlags::Read(RecipeReleaseFlags, UMIADatabaseFunctionLibrary::GetCookingRecipeIndex(ID));
}

bool UMIAFlagManagerSubsystem::IsReleasedProtistInfo(const int32 ID) const {
    if (ID > 1999) {
        const int32 Bit = ID / 10 % 100;
        return FishReleaseFlags.IsValidIndex(Bit/8) && (FishReleaseFlags[Bit/8] & (1 << (Bit & 7))) != 0;
    }
    const auto Info = UMIADatabaseFunctionLibrary::GetMIAMonsterInfomation(ID);
    return Info.ID && MonsterCollectInfos.IsValidIndex(Info.CollectIndex) && MonsterCollectInfos[Info.CollectIndex].Encounter;
}

bool UMIAFlagManagerSubsystem::IsReleasedPictureBook(const EPBCategory Category, const int32 ID) const {
    if (Category == EPBCategory::PBC_Enemy) return ID >= 2000 ? IsReleasedFish(ID) : IsReleasedCollectMonsterInfo(ID);
    if (Category == EPBCategory::PBC_Character) return IsReleasedCharacter(ID);
    return IsObtainedItem(ID);
}

bool UMIAFlagManagerSubsystem::IsReleasedOrthPlace(const EOrthSelectPlace Place) const {
    return (static_cast<uint32>(OrthPlaceReleaseFlag) & (1u << (static_cast<uint8>(Place) & 31))) != 0;
}

bool UMIAFlagManagerSubsystem::IsReleasedMonsterWeakness(const int32 ID, const int32 Index) const {
    return (GetMonsterCollectInfo(ID).Weakness & (1u << (Index & 31))) != 0;
}

bool UMIAFlagManagerSubsystem::IsReleasedFish(const int32 ID) const {
    for (int32 Alias : UMIADatabaseFunctionLibrary::GetSameFishList(ID)) {
        if (MIABookFlags::Read(FishReleaseFlags, MIABookFlags::FishIndex(Alias))) return true;
    }
    return false;
}

bool UMIAFlagManagerSubsystem::IsReleasedCollectMonsterKind(const int32 ID, const ECollectInfoKind Kind) const {
    return (GetMonsterCollectInfo(ID).Infomation & (1u << (uint8(Kind) & 31))) != 0;
}

bool UMIAFlagManagerSubsystem::IsReleasedCollectMonsterInfo(const int32 ID) const {
    const auto Related = UMIADatabaseFunctionLibrary::GetSameMonsterList(ID);
    if (!Related.Num()) return GetMonsterCollectInfo(ID).Infomation != 0;
    for (int32 Alias : Related) if (!GetMonsterCollectInfo(Alias).Infomation) return false;
    return true;
}

bool UMIAFlagManagerSubsystem::IsReleasedCharacter(const int32 ID) const {
    return GetReleasedCharacterInfo(ID) != 0;
}

bool UMIAFlagManagerSubsystem::IsReleasedAllFeatures(const int32 ID) const {
    const auto Record = GetMonsterCollectInfo(ID);
    if (!(Record.Infomation & 8)) return false;
    const auto Book = UMIADatabaseFunctionLibrary::GetMIAPictureBookInfo(ID);
    return Book.ID && Record.FeatureStep >= Book.Features.Num();
}

bool UMIAFlagManagerSubsystem::IsObtainedItem(const int32 ID) const {
    const int32 Index = UMIADatabaseFunctionLibrary::GetItemIndex(ID);
    return Index >= 0 && ItemObtainFlags.IsValidIndex(Index / 8) && (ItemObtainFlags[Index / 8] & (1u << (Index & 7))) != 0;
}

bool UMIAFlagManagerSubsystem::IsNewedSynthesizedItem(const int32 ID) const {
    return MIABookFlags::Read(SyntheticItemNewFlags, UMIADatabaseFunctionLibrary::GetSynthesizeItemIndex(ID));
}

bool UMIAFlagManagerSubsystem::IsNewedRecipe(const int32 ID) const {
    const int32 Index = UMIADatabaseFunctionLibrary::GetCookingRecipeIndex(ID);
    return Index >= 0 && RecipeNewFlags.IsValidIndex(Index / 8) && (RecipeNewFlags[Index / 8] & (1u << (Index & 7))) != 0;
}

bool UMIAFlagManagerSubsystem::IsNewedQuest(const int32 ID) const {
    return MIABookFlags::Read(QuestNewFlags, ID);
}

bool UMIAFlagManagerSubsystem::IsNewedPictureBook(const EPBCategory Category, const int32 ID) const {
    if (Category == EPBCategory::PBC_Enemy) {
        if (ID >= 2000) { return MIABookFlags::Read(PBFishNewFlags, MIABookFlags::FishIndex(ID)); }
        else { return MIABookFlags::Read(PBMonsterNewFlags, EncounterIndex(ID)); }
    } else if (Category == EPBCategory::PBC_Character) {
        return MIABookFlags::Read(PBCharaNewFlags, UMIADatabaseFunctionLibrary::GetCharacterIndex(ID));
    } else {
        return MIABookFlags::Read(PBItemNewFlags, UMIADatabaseFunctionLibrary::GetItemIndex(ID));
    }
}

bool UMIAFlagManagerSubsystem::IsNewedPBCategory(const EPBCategory Category) const {
    auto Any = [](const TArray<uint8>& Bits){ return Bits.ContainsByPredicate([](uint8 Value){ return Value != 0; }); };
    if (Category == EPBCategory::PBC_Enemy) return Any(PBMonsterNewFlags) || Any(PBFishNewFlags);
    if (Category == EPBCategory::PBC_Character) return Any(PBCharaNewFlags);
    for (const auto& Row : UMIADatabaseFunctionLibrary::ReadRows<FMIAItemInfomation>(TEXT("ItemInfomation"))) {
        if (!Row.bPictureBook || Row.Index < 0 || !PBItemNewFlags.IsValidIndex(Row.Index/8)) continue;
        if ((Category == EPBCategory::PBC_Relics) != (Row.Kind == EItemKind::IK_Relic || Row.Kind2 == EItemKind::IK_Relic)) continue;
        if (PBItemNewFlags[Row.Index / 8] & (1 << (Row.Index & 7))) return true;
    }
    return false;
}

bool UMIAFlagManagerSubsystem::IsNewedPBAll() const {
    for (uint8 I = 0; I < uint8(EPBCategory::Num); ++I) if (IsNewedPBCategory(EPBCategory(I))) return true;
    return false;
}

bool UMIAFlagManagerSubsystem::IsNewedItem(const int32 ID) const {
    const int32 Index = UMIADatabaseFunctionLibrary::GetItemIndex(ID);
    return Index >= 0 && ItemNewFlags.IsValidIndex(Index / 8) && (ItemNewFlags[Index / 8] & (1u << (Index & 7))) != 0;
}

bool UMIAFlagManagerSubsystem::IsNewDisplayPlace(const EOrthSelectPlace Place) const {
    const auto* Game = UMIAGameInstance::GetGameInstance();
    if (!Game) return false;
    const int32 Rank = int32(Game->PlayerAttribute.Whistle);
    if (int32(Place) == 1) return Rank > CaveUnionWhistle;
    int32 Slot = int32(Place) == 2 ? 0 : int32(Place) == 4 ? 1 : int32(Place) == 5 ? 2 : INDEX_NONE;
    return Slot != INDEX_NONE && Rank > 1 && (!ShopDisplayWhistles.IsValidIndex(Slot) || Rank > ShopDisplayWhistles[Slot]);
}

bool UMIAFlagManagerSubsystem::IsMarkedPoint(const int32 MapId, const EMappingPointType PointType, const int32 PointIndex, int32& MarkingIndex, FVector& Location) const {
    const int32 Map = FMath::Min(51, MapId);
    const int32 Slot = static_cast<int32>(PointType) - 1;
    if (!MappingInfos.IsValidIndex(Map) || !MappingInfos[Map].MarkingInfos.IsValidIndex(Slot)) return false;
    const auto& Points = MappingInfos[Map].MarkingInfos[Slot].Points;
    for (int32 I = 0; I < Points.Num(); ++I) {
        if (Points[I].PointIndex != PointIndex) continue;
        MarkingIndex = Points.Num() < 2 ? I : I + 1;
        Location = Points[I].Location;
        return true;
    }
    return false;
}

bool UMIAFlagManagerSubsystem::IsMappingLink(const int32 MapId0, const int32 MapId1, const int32 MapPoint) const {
    const int32 From = FMath::Min(MapId0, MapId1);
    const int32 To = FMath::Max(MapId0, MapId1);
    for (const auto& Link : MappingLinkInfos) {
        if (Link.MapId0 == From && Link.MapId1 == To && Link.MapPoint == MapPoint) return true;
    }
    return false;
}

bool UMIAFlagManagerSubsystem::IsEnteredStage(const int32 ID) const {
    const int32 Index = ID;
    return Index >= 0 && StageEnterFlags.IsValidIndex(Index / 8) && (StageEnterFlags[Index / 8] & (1u << (Index & 7))) != 0;
}

bool UMIAFlagManagerSubsystem::IsEnteredFloor(const int32 Floor) const {
    return uint32(Floor) < 32 && (EnteredFloors & (1u << Floor)) != 0;
}

bool UMIAFlagManagerSubsystem::IsEncountedMonster(const int32 ID) const {
    const int32 Index = EncounterIndex(ID);
    return MonsterCollectInfos.IsValidIndex(Index) && MonsterCollectInfos[Index].Encounter;
}

bool UMIAFlagManagerSubsystem::IsCrossedStage(const int32 ID) const {
    return MIABookFlags::Read(StageCrossFlags, ID);
}

bool UMIAFlagManagerSubsystem::IsCompletedAllMonster() const {
    for (int32 ID : UMIADatabaseFunctionLibrary::GetPictureBookList(EPBCategory::PBC_Enemy)) {
        if (!HasCompleteRecord(ID)) return false;
    }
    return true;
}

bool UMIAFlagManagerSubsystem::IsClearedQuest(const int32 ID) const {
    const int32 Index = ID;
    return Index >= 0 && QuestClearFlags.IsValidIndex(Index / 8) && (QuestClearFlags[Index / 8] & (1u << (Index & 7))) != 0;
}

void UMIAFlagManagerSubsystem::InitOrthPlaceEventMark() {
    for (auto& Mark : OrthPlaceEventTypes) Mark = EMappingEventType(0);
}

void UMIAFlagManagerSubsystem::InitFlagManager() {
    ItemObtainFlags.Init(0, 64);
    ItemNewFlags.Init(255, 64);
    EnteredFloors = 0;
    StageEnterFlags.Init(0, 13);
    StageCrossFlags.Init(0, 13);
    SyntheticItemFlags.Init(0, 24);
    SyntheticItemNewFlags.Init(255, 24);
    QuestClearFlags.Init(0, 56);
    QuestNewFlags.Init(255, 56);
    RecipeReleaseFlags.Init(0, 16);
    RecipeNewFlags.Init(255, 16);
    OrthPlaceReleaseFlag = 255;
    MonsterCollectInfos.Init(FMIAMonsterCollectInfo(), 88);
    FMIAMappingInfo Map;
    Map.MarkingInfos.SetNum(6);
    for (int32 I = 0; I < Map.MarkingInfos.Num(); ++I) Map.MarkingInfos[I].MappingPointType = EMappingPointType(I + 1);
    MappingInfos.Init(Map, 52);
    MappingLinkInfos.Empty();
    EventMarkingInfos.Empty();
    MappingStampInfo.StampInfos.Init(FMIAMarkingStampInfo(), 99);
    FishReleaseFlags.Init(0, 4);
    CharaReleaseInfos.Init(0, 128);
    RisingLoadActivateFlag = 0;
    ShopDisplayWhistles.Init(0, 3);
    CaveUnionWhistle = 0;
    PBFishNewFlags.Init(255, 4);
    PBMonsterNewFlags.Init(255, 16);
    PBCharaNewFlags.Init(255, 16);
    PBItemNewFlags.Init(255, 64);
    MiningRelicCounter = 0;
    OrthPlaceEventTypes.Init(EMappingEventType(0), 7);
}

EWhistleRank UMIAFlagManagerSubsystem::GetShopDisplayWhistle(const EShopKind eKind) const {
    return ShopDisplayWhistles.IsValidIndex(int32(eKind)) ? EWhistleRank(ShopDisplayWhistles[int32(eKind)]) : EWhistleRank::WR_None;
}

int32 UMIAFlagManagerSubsystem::GetReleasedCharacterInfo(const int32 ID) const {
    const int32 Index = UMIADatabaseFunctionLibrary::GetCharacterIndex(ID);
    return CharaReleaseInfos.IsValidIndex(Index) ? CharaReleaseInfos[Index] : 0;
}

EMappingEventType UMIAFlagManagerSubsystem::GetOrthPlaceEventMark(const EOrthSelectPlace Place) const {
    const int32 Index = static_cast<int32>(Place);
    return OrthPlaceEventTypes.IsValidIndex(Index) ? OrthPlaceEventTypes[Index] : EMappingEventType(0);
}

FMIAMonsterCollectInfo UMIAFlagManagerSubsystem::GetMonsterCollectInfo(const int32 ID) const {
    const int32 Slot = EncounterIndex(ID);
    return MonsterCollectInfos.IsValidIndex(Slot) ? MonsterCollectInfos[Slot] : FMIAMonsterCollectInfo();
}

void UMIAFlagManagerSubsystem::GetMapMenuFastTravelDestination(TArray<int32>& FloorList, TArray<int32>& MapIdList) const {
    MapIdList = GetAbyssGateDestination();
    FloorList.Reset();
    for (int32 Id : MapIdList) FloorList.Add(UMIADatabaseFunctionLibrary::GetMIAMapInfomation(Id,0).Floor);
}

TArray<int32> UMIAFlagManagerSubsystem::GetAbyssGateDestination() const {
    TArray<int32> Maps;
    const auto* Game = UMIAGameInstance::GetGameInstance();
    const int32 Rank = Game ? int32(Game->PlayerAttribute.Whistle) : 0;
    int32 Layer = 0;
    for (int32 Entry : {1,10,21,30,39}) {
        if (Layer == 0 || (Rank >= Layer + 2 && IsEnteredStage(Entry))) Maps.Add(Entry);
        ++Layer;
    }
    return Maps;
}

void UMIAFlagManagerSubsystem::ExplorerLatterRandomRelease(int32& ID, bool& bUnopened) {
    ID = INDEX_NONE;
    bUnopened = false;
    TArray<int32> Candidates;
    for (int32 Entry : UMIADatabaseFunctionLibrary::GetPictureBookList(EPBCategory::PBC_Enemy)) {
        if (!HasCompleteRecord(Entry)) Candidates.Add(Entry);
    }
    if (!Candidates.Num()) return;
    ID = Candidates[MIABookFlags::Roll(Candidates.Num())];
    if (ID >= 2000) {
        ReleaseFish(ID);
        bUnopened = true;
        return;
    }
    const auto Info = UMIADatabaseFunctionLibrary::GetMIAMonsterInfomation(ID);
    if (!Info.ID || !MonsterCollectInfos.IsValidIndex(Info.CollectIndex)) return;
    auto& Record = MonsterCollectInfos[Info.CollectIndex];
    const bool bFirst = Record.Infomation == 0;
    TArray<int32> Order = {0, 1, 2, 3};
    MIABookFlags::Shuffle(Order);
    for (int32 Kind : Order) {
        if (Kind == 0) {
            TArray<int32> Floors = Info.HabitatFloor;
            MIABookFlags::Shuffle(Floors);
            for (int32 Floor : Floors) {
                if (MIABookFlags::KnowsFloor(Record, Floor)) continue;
                MIABookFlags::AddFloor(Record, Floor);
                bUnopened = bFirst;
                return;
            }
        } else if (Kind == 1) {
            TArray<int32> Places = Info.Habitat;
            MIABookFlags::Shuffle(Places);
            for (int32 Place : Places) {
                const int32 I = Info.Habitat.Find(Place);
                if (I < 0 || (uint32(Record.Habitat) & (1u << (I & 31)))) continue;
                MIABookFlags::AddHabitat(Record, I);
                bUnopened = bFirst;
                return;
            }
        } else if (Kind == 3 && !IsReleasedAllFeatures(ID)) {
            const auto Book = UMIADatabaseFunctionLibrary::GetMIAPictureBookInfo(ID);
            if (!Book.ID || Record.FeatureStep >= MIABookFlags::RequiredFeatures(Book)) continue;
            ReleaseCollectMonsterInfo(ID, ECollectInfoKind::CIK_Feature, 0, false);
            bUnopened = bFirst;
            return;
        }
    }
}

bool UMIAFlagManagerSubsystem::CollectMonsterInfo(const int32 ID) {
    TArray<int32> Related = UMIADatabaseFunctionLibrary::GetSameMonsterList(ID);
    if (!Related.Num()) Related.Add(ID);
    bool bOpened = false;
    for (int32 Alias : Related) {
        const auto Info = UMIADatabaseFunctionLibrary::GetMIAMonsterInfomation(Alias);
        if (!Info.ID || !MonsterCollectInfos.IsValidIndex(Info.CollectIndex)) continue;
        auto& Record = MonsterCollectInfos[Info.CollectIndex];
        if (Record.Infomation) continue;
        bOpened = true;
        if (HasCompleteRecord(Alias)) continue;
        for (int32 Floor : Info.HabitatFloor) {
            if (!MIABookFlags::KnowsFloor(Record, Floor)) MIABookFlags::AddFloor(Record, Floor);
        }
        for (int32 I = 0; I < Info.Habitat.Num(); ++I) MIABookFlags::AddHabitat(Record, I);
        Record.Infomation |= 4;
        const auto Book = UMIADatabaseFunctionLibrary::GetMIAPictureBookInfo(Alias);
        if (Book.ID) Record.FeatureStep = uint8(Book.Features.Num());
    }
    return bOpened;
}

void UMIAFlagManagerSubsystem::ClearQuestFlagOn(const int32 ID) {
    MIABookFlags::Write(QuestClearFlags, ID, true);
}

void UMIAFlagManagerSubsystem::CaughtFish(const int32 ID) {
    ReleaseFish(ID);
}

void UMIAFlagManagerSubsystem::AddMiningRelicCount(const TArray<FMIAItem>& Items) {
    if (MiningRelicCounter == INDEX_NONE) return;
    for (const auto& Item : Items) if (UMIADatabaseFunctionLibrary::IsRelicItem(Item.ID)) MiningRelicCounter += Item.Num;
}

bool UMIAFlagManagerSubsystem::HasCompleteRecord(int32 ID) const {
    if (ID >= 2000) return IsReleasedFish(ID);
    const auto Info = UMIADatabaseFunctionLibrary::GetMIAMonsterInfomation(ID);
    if (!Info.ID || !MonsterCollectInfos.IsValidIndex(Info.CollectIndex)) return false;
    const auto& Record = MonsterCollectInfos[Info.CollectIndex];
    if ((Record.Infomation & 15) != 15) return false;
    for (int32 Floor : Info.HabitatFloor) if (!MIABookFlags::KnowsFloor(Record, Floor)) return false;
    // Both loops in the completion check call the floor-bit helper, including the habitat ordinal loop.
    for (int32 I = 0; I < Info.Habitat.Num(); ++I) if (!MIABookFlags::KnowsFloor(Record, I)) return false;
    const auto Book = UMIADatabaseFunctionLibrary::GetMIAPictureBookInfo(ID);
    return !Book.ID || Record.FeatureStep >= MIABookFlags::RequiredFeatures(Book);
}
