#include "MIAGimmickManagerComponent.h"
#include "MIAGimmickBase.h"
#include "Engine/World.h"
#include "Kismet/GameplayStatics.h"
#include "MIAGameInstance.h"
#include "MIAGimmickState.h"
#include "MIASingletonObject.h"
#include "MIAGimmickMagneticFieldInterface.h"

UMIAGimmickManagerComponent::UMIAGimmickManagerComponent(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->SignificanceBucketSize.AddDefaulted(4);
    this->SignificanceDistance = 5000.00f;
}

void UMIAGimmickManagerComponent::UpdateSignificance(const TArray<FTransform>& Viewpoints) {
    for (auto* Gimmick : Gimmicks) {
        if (!IsValid(Gimmick)) continue;
        float Nearest = MAX_flt;
        for (const auto& View : Viewpoints) Nearest = FMath::Min(Nearest, FVector::Dist(Gimmick->GetActorLocation(),View.GetLocation()));
        const int32 Tier = Nearest < SignificanceDistance ? 3 : Nearest < SignificanceDistance * 2 ? 2 : Nearest < SignificanceDistance * 3 ? 1 : 0;
        Gimmick->OnChangeSignificance(EGimmickSignificanceLevel(Tier));
    }
}

void UMIAGimmickManagerComponent::UnregisterGimmick(AMIAGimmickBase* Gimmick) {
    Gimmicks.RemoveSwap(Gimmick);
}

void UMIAGimmickManagerComponent::RegisterGimmick(AMIAGimmickBase* Gimmick) {
    if (IsValid(Gimmick) && Gimmick->bUseSignificance) {
        Gimmicks.AddUnique(Gimmick);
    }
}

void UMIAGimmickManagerComponent::OnLevelSetup(const int32 MapId) {
    if (auto* World = GetWorld()) {
        TArray<AActor*> Tagged;
        UGameplayStatics::GetAllActorsWithTag(World, TEXT("Gimmick"), Tagged);
        for (auto* Candidate : Tagged) {
            auto* Point = Cast<AMIAGimmickBase>(Candidate);
            if (Point && Point->bUseSignificance) Gimmicks.Add(Point);
        }
    }
    InitializeMiningPoints();
    InitializeCollectingPoints();
}

void UMIAGimmickManagerComponent::InitializeMiningPoints() {
    auto* Game = UMIAGameInstance::GetGameInstance();
    auto* State = Game ? Game->GimmickState : nullptr;
    auto* World = GetWorld();
    if (!State || !World) return;
    const auto* Singleton = UMIASingletonObject::GetInstance();
    const bool bUnlimited = Singleton && Singleton->DebugFlag.bMiningPointsUnlimited;
    TArray<AActor*> Tagged;
    UGameplayStatics::GetAllActorsWithTag(World, TEXT("Gimmick"), Tagged);
    using FPointScore = TPair<float, AMIAGimmickBase*>;
    TArray<FPointScore> Regular;
    TArray<FPointScore> Special;
    for (auto* Candidate : Tagged) {
        auto* Point = Cast<AMIAGimmickBase>(Candidate);
        if (!Point || Point->GimmickId != 5) continue;
        const int32 Index = FMath::TruncToInt(Point->GetGimmickParameter(0));
        const bool bSpecial = Point->GetGimmickParameter(3) > 0.f;
        int32 PickelCount = -2;
        int32 ItemId = 0;
        State->GetMiningPointStateCurrentMap(Index, PickelCount, ItemId);
        if (PickelCount == -1) Point->Destroy();
        if (PickelCount != -2) continue;
        const bool bEarly = Game->bIsHelloMode && Game->PlayEventNo <= 100240;
        if (Point->GetGimmickParameter(bEarly ? 1 : 2) <= 0.f) {
            Point->Destroy();
            continue;
        }
        const float Score = Point->GetGimmickParameter(4) > 0.f ? 1000.f : FMath::Rand() * (100.f / RAND_MAX);
        (bSpecial ? Special : Regular).Emplace(Score, Point);
    }
    auto Commit = [State](TArray<FPointScore>& Points, int32 KeepCount) {
        if (KeepCount < Points.Num()) {
            Points.Sort([](const FPointScore& A, const FPointScore& B) { return A.Key > B.Key; });
        }
        for (int32 Slot = 0; Slot < Points.Num(); ++Slot) {
            auto* Point = Points[Slot].Value;
            const int32 Index = FMath::TruncToInt(Point->GetGimmickParameter(0));
            const int32 Value = Slot < KeepCount ? 0 : -1;
            State->SetMiningPointStateCurrentMap(Index, Value, Value);
            if (Slot >= KeepCount) Point->Destroy();
        }
    };
    const bool bEarlyHello = Game->bIsHelloMode && Game->PlayEventNo <= 100240;
    Commit(Regular, bUnlimited ? MAX_int32 : bEarlyHello ? 5 : (Regular.Num() * 5 + 9) / 10);
    Commit(Special, Game->bIsHelloMode ? 0 : bUnlimited ? Special.Num() : FMath::RandHelper(Special.Num() + 1));
}

void UMIAGimmickManagerComponent::InitializeCollectingPoints() {
    auto* Game = UMIAGameInstance::GetGameInstance();
    auto* State = Game ? Game->GimmickState : nullptr;
    auto* World = GetWorld();
    if (!State || !World) return;
    const int32 Stage = Game->PlayMapNo;
    const auto* Singleton = UMIASingletonObject::GetInstance();
    const bool bUnlimited = Singleton && Singleton->DebugFlag.bMiningPointsUnlimited;
    TArray<AActor*> Tagged;
    UGameplayStatics::GetAllActorsWithTag(World, TEXT("Gimmick"), Tagged);
    using FPointScore = TPair<float, AMIAGimmickBase*>;
    TArray<FPointScore> Points;
    for (auto* Candidate : Tagged) {
        auto* Point = Cast<AMIAGimmickBase>(Candidate);
        if (!Point) continue;
        const int32 Id = Point->GimmickId;
        if (Id != 41 && Id != 43 && Id != 47 && (Id < 51 || Id > 60) && (Id < 66 || Id > 69)) continue;
        int32 Previous = -2;
        State->GetCollectingState(Stage, Point->GimmickIndex, Previous);
        if (Previous == -1) Point->Destroy();
        if (Previous != -2) continue;
        const float Score = Point->GetGimmickParameter(0) > 0.f ? 1000.f : FMath::Rand() * (100.f / RAND_MAX);
        Points.Emplace(Score, Point);
    }
    const int32 KeepCount = bUnlimited ? MAX_int32 : (Points.Num() * 5 + 9) / 10;
    if (KeepCount < Points.Num()) {
        Points.Sort([](const FPointScore& A, const FPointScore& B) { return A.Key > B.Key; });
    }
    for (int32 Slot = 0; Slot < Points.Num(); ++Slot) {
        auto* Point = Points[Slot].Value;
        State->SetCollectingState(Stage, Point->GimmickIndex, Slot < KeepCount ? 0 : -1);
        if (Slot >= KeepCount) Point->Destroy();
    }
}

FVector UMIAGimmickManagerComponent::GetNorthVector(const FVector& TargetLocation, const FVector& DefaultNorthVector) const {
    FVector Result = DefaultNorthVector;
    for (auto* Point : Gimmicks) {
        if (!IsValid(Point) || !Point->GetClass()->ImplementsInterface(UMIAGimmickMagneticFieldInterface::StaticClass())) continue;
        const FVector Delta = Point->GetActorLocation() - TargetLocation;
        const auto Field = IMIAGimmickMagneticFieldInterface::Execute_GetMagneticFieldTraits(Point);
        const float Distance = Delta.Size();
        const float Reduction = Distance * Field.Attenuation * Distance;
        const float ForceValue = Reduction > 1.f ? Field.Force / Reduction : Field.Force;
        Result += Delta.GetSafeNormal() * ForceValue;
    }
    return Result;
}


