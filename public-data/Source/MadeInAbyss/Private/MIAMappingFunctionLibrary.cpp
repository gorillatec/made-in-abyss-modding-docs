#include "MIAMappingFunctionLibrary.h"
#include "MIAGimmickBase.h"
#include "MIAGameInstance.h"
#include "MIAFlagManagerSubsystem.h"
#include "MIAEventMarkingPointInfo.h"
#include "MIAMarkingPointInfo.h"
#include "Kismet/GameplayStatics.h"
#include "Engine/Engine.h"
#include "Engine/World.h"

UMIAMappingFunctionLibrary::UMIAMappingFunctionLibrary() {
}

void UMIAMappingFunctionLibrary::RemoveStamp(const int32 Index) {
    auto* Flags = MapFlags();
    if (Flags && Flags->MappingStampInfo.StampInfos.IsValidIndex(Index)) Flags->MappingStampInfo.StampInfos[Index] = FMIAMarkingStampInfo();
}

void UMIAMappingFunctionLibrary::RemoveEventMarkingPoint(const int32 EventId, const int32 SubIndex) {
    if (auto* Flags = MapFlags()) {
        Flags->EventMarkingInfos.RemoveAll([EventId, SubIndex](const FMIAEventMarkingPointInfo& Entry) {
            return Entry.EventId == EventId && Entry.SubIndex == SubIndex;
        });
    }
}

void UMIAMappingFunctionLibrary::MarkAllGimmicksForDebug(const UObject* WorldContextObject) {
    auto* World = GEngine ? GEngine->GetWorldFromContextObject(WorldContextObject, EGetWorldErrorMode::ReturnNull) : nullptr;
    auto* Game = UMIAGameInstance::GetGameInstance();
    auto* Flags = Game ? Game->GetFlagManager() : nullptr;
    if (!World || !Flags) return;
    TArray<AActor*> Found;
    UGameplayStatics::GetAllActorsWithTag(World, TEXT("Gimmick"), Found);
    const int32 Area = Game->PlayMapNo;
    for (auto* Actor : Found) {
        const auto* Point = Cast<AMIAGimmickBase>(Actor);
        if (!Point) continue;
        const auto Type = Point->MappingPointType;
        if (Type != EMappingPointType::MPT_MapChange && Type != EMappingPointType::MPT_MapEntrance) continue;
        int32 Index = INDEX_NONE;
        FVector Existing;
        if (Flags->IsMarkedPoint(Area, Type, Point->GimmickIndex, Index, Existing)) continue;
        FMIAMarkingPointInfo Added;
        bool bNew = false;
        Flags->MarkPoint(Area, Type, Point->GimmickIndex, Point->GetActorLocation(), false, 0, 0, Index, Added, bNew);
    }
}

void UMIAMappingFunctionLibrary::IsVisibleMarkingPoint(const UObject* WorldContextObject, const FMIAMarkingPointInfo& MarkingPoint, bool& bVisible) {
    bVisible = true;
}

void UMIAMappingFunctionLibrary::IsMarkedPoint2(const UObject* WorldContextObject, const FMIAMarkingPointInfo& MarkingPoint, bool& bVisible, int32& IconId, FVector& Location) {
    EMappingPointType Type;
    GetMarkingPointType(MarkingPoint,Type);
    Location = IsValid(MarkingPoint.Gimmick) ? MarkingPoint.Gimmick->GetActorLocation() : MarkingPoint.Location;
    IconId = Type == EMappingPointType::MPT_Stamp ? int32(MarkingPoint.StampType) : int32(Type);
    bVisible = Type != EMappingPointType::MPT_None && !MarkingPoint.bUndiscovered;
}

bool UMIAMappingFunctionLibrary::IsEventMarkingPoint(const int32 EventId, const int32 SubIndex) {
    const auto* Flags = MapFlags();
    return Flags && Flags->EventMarkingInfos.ContainsByPredicate([EventId, SubIndex](const FMIAEventMarkingPointInfo& Entry) {
        return Entry.EventId == EventId && Entry.SubIndex == SubIndex;
    });
}

void UMIAMappingFunctionLibrary::GetStampNum(bool& bAddable, int32& Num, int32& Max) {
    Num = Max = 0;
    if (auto* Flags = MapFlags()) {
        const auto& Stamps = Flags->MappingStampInfo.StampInfos;
        Max = Stamps.Num();
        for (const auto& Stamp : Stamps) if (Stamp.StampType != EMappingStampType::MST_None) ++Num;
    }
    bAddable = Num < Max;
}

void UMIAMappingFunctionLibrary::GetMarkingPointType(const FMIAMarkingPointInfo& MarkingPoint, EMappingPointType& PointType) {
    PointType = IsValid(MarkingPoint.Gimmick) ? MarkingPoint.Gimmick->GetMappingPointType() : MarkingPoint.MappingPointType;
}

void UMIAMappingFunctionLibrary::GetMarkingPointsForMiniMap(const UObject* WorldContextObject, const int32 MapId, const bool bEdge, TArray<FMIAMarkingPointInfo>& MarkingPoints) {
    GetMarkingPoints(WorldContextObject, MapId, bEdge, MarkingPoints);
}

void UMIAMappingFunctionLibrary::GetMarkingPointsForDetailMap(const UObject* WorldContextObject, const int32 MapId, TArray<FMIAMarkingPointInfo>& MarkingPoints) {
    GetMarkingPoints(WorldContextObject, MapId, true, MarkingPoints);
}

void UMIAMappingFunctionLibrary::GetMarkingPoints(const UObject* WorldContextObject, const int32 MapId, const bool bUndiscoveredMapChange, TArray<FMIAMarkingPointInfo>& MarkingPoints) {
    MarkingPoints.Reset();
    auto* Flags = MapFlags();
    if (!Flags) return;
    const int32 Slot = FMath::Min(51, MapId);
    if (Flags->MappingInfos.IsValidIndex(Slot)) {
        for (const auto& Group : Flags->MappingInfos[Slot].MarkingInfos) {
            for (const auto& Point : Group.Points) {
                if (bUndiscoveredMapChange || !Point.bUndiscovered || Point.MappingPointType != EMappingPointType::MPT_MapChange) MarkingPoints.Add(Point);
            }
        }
    }
    const auto& Stamps = Flags->MappingStampInfo.StampInfos;
    for (int32 I = 0; I < Stamps.Num(); ++I) {
        const auto& Stamp = Stamps[I];
        if (Stamp.MapId != MapId || Stamp.StampType == EMappingStampType::MST_None) continue;
        FMIAMarkingPointInfo Point;
        Point.MappingPointType = EMappingPointType::MPT_Stamp;
        Point.PointIndex = I;
        Point.StampType = Stamp.StampType;
        Point.Location = Stamp.Location;
        MarkingPoints.Add(Point);
    }
}

void UMIAMappingFunctionLibrary::AddStamp(int32& Index, const int32 MapId, const FVector& Location, const EMappingStampType StampType) {
    Index = INDEX_NONE;
    auto* Flags = MapFlags();
    if (!Flags) return;
    auto& Stamps = Flags->MappingStampInfo.StampInfos;
    for (int32 I = 0; I < Stamps.Num(); ++I) {
        if (Stamps[I].StampType != EMappingStampType::MST_None) continue;
        Stamps[I].Location = Location;
        Stamps[I].MapId = MapId;
        Stamps[I].StampType = StampType;
        Index = I;
        return;
    }
}

void UMIAMappingFunctionLibrary::AddEventMarkingPoint(const EMappingEventType EventType, const int32 EventId, const int32 SubIndex, const int32 MapId, const FVector Location, const bool bShowLocation, const int32 QuestId) {
    auto* Flags = MapFlags();
    if (!Flags) return;
    for (const auto& Existing : Flags->EventMarkingInfos) {
        if (Existing.EventId == EventId && Existing.SubIndex == SubIndex) return;
    }
    FMIAEventMarkingPointInfo Entry;
    Entry.EventType = EventType;
    Entry.EventId = EventId;
    Entry.SubIndex = SubIndex;
    Entry.MapId = MapId;
    Entry.Location = Location;
    Entry.bShowLocation = bShowLocation;
    Entry.QuestId = QuestId;
    Flags->EventMarkingInfos.Add(Entry);
}

UMIAFlagManagerSubsystem* UMIAMappingFunctionLibrary::MapFlags() {
    auto* Game = UMIAGameInstance::GetGameInstance();
    return Game ? Game->GetFlagManager() : nullptr;
}
