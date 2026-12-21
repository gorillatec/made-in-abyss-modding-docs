#include "MIAGimmickFunctionLibrary.h"
#include "Kismet/GameplayStatics.h"
#include "MIAGimmickBase.h"
#include "MIAGimmickManagerComponent.h"
#include "MIAGimmickInteractionComponent.h"
#include "GameFramework/GameModeBase.h"
#include "GameFramework/Pawn.h"
#include "Components/PrimitiveComponent.h"
#include "PhysicsEngine/BodyInstance.h"
#include "MIADatabaseFunctionLibrary.h"
#include "MIAGameInstance.h"
#include "Engine/Engine.h"

UMIAGimmickFunctionLibrary::UMIAGimmickFunctionLibrary() {
}

void UMIAGimmickFunctionLibrary::SetGimmickLockRotation(UPrimitiveComponent* Component, bool bX, bool bY, bool bZ) {
    if (!Component) return;
    auto* Body = Component->GetBodyInstance();
    if (!Body) return;
    Body->bLockXRotation = bX;
    Body->bLockYRotation = bY;
    Body->bLockZRotation = bZ;
    Component->SetConstraintMode(EDOFMode::SixDOF);
}

void UMIAGimmickFunctionLibrary::SetGimmickLockPosition(UPrimitiveComponent* Component, bool bX, bool bY, bool bZ) {
    if (!Component) return;
    auto* Body = Component->GetBodyInstance();
    if (!Body) return;
    Body->bLockXTranslation = bX;
    Body->bLockYTranslation = bY;
    Body->bLockZTranslation = bZ;
    Component->SetConstraintMode(EDOFMode::SixDOF);
}

FVector UMIAGimmickFunctionLibrary::GetNorthVector(const UObject* WorldContextObject, FVector TargetLocation, FVector DefaultNorthVector) {
    auto* Game = UMIAGameInstance::GetGameInstance();
    if (!Game) return DefaultNorthVector;
    const auto Row = UMIADatabaseFunctionLibrary::GetMIAMapInfomation(Game->PlayMapNo,0);
    return Row.ID ? DefaultNorthVector.RotateAngleAxis(Row.NorthAngle, FVector::UpVector) : DefaultNorthVector;
}

void UMIAGimmickFunctionLibrary::GetGimmicksToMark(const UObject* WorldContextObject, TArray<AMIAGimmickBase*>& Gimmicks) {
    auto* World = GEngine ? GEngine->GetWorldFromContextObject(WorldContextObject, EGetWorldErrorMode::ReturnNull) : nullptr;
    if (!World) return;
    TArray<AActor*> Tagged;
    UGameplayStatics::GetAllActorsWithTag(World, TEXT("Gimmick"), Tagged);
    for (auto* Candidate : Tagged) {
        auto* Point = Cast<AMIAGimmickBase>(Candidate);
        if (Point && Point->MappingPointType != EMappingPointType::MPT_None && Point->bGimmickMarkable) {
            Gimmicks.AddUnique(Point);
        }
    }
}

void UMIAGimmickFunctionLibrary::GetGimmicksForHeightMap(const UObject* WorldContextObject, TArray<AMIAGimmickBase*>& Gimmicks) {
    GetGimmicksToMark(WorldContextObject, Gimmicks);
    const auto* Pawn = UGameplayStatics::GetPlayerPawn(WorldContextObject, 0);
    if (!Pawn) return;
    const FVector Origin = Pawn->GetActorLocation();
    Gimmicks.Sort([Origin](const AMIAGimmickBase& A, const AMIAGimmickBase& B) {
        return FVector::DistSquared2D(A.GetActorLocation(), Origin) > FVector::DistSquared2D(B.GetActorLocation(), Origin);
    });
}

void UMIAGimmickFunctionLibrary::GetGimmicksForDetailMap(const UObject* WorldContextObject, TArray<AMIAGimmickBase*>& Gimmicks) {
    GetGimmicksToMark(WorldContextObject, Gimmicks);
    Gimmicks.Sort([](const AMIAGimmickBase& A, const AMIAGimmickBase& B) {
        return A.GetActorLocation().Z < B.GetActorLocation().Z;
    });
}

void UMIAGimmickFunctionLibrary::AddGimmick(const UObject* WorldContextObject, AMIAGimmickBase* Gimmick, bool bImmediate) {
    if (!WorldContextObject || !Gimmick) {
        return;
    }
    if (APawn* Player = UGameplayStatics::GetPlayerPawn(WorldContextObject, 0)) {
        if (auto* Interaction = Player->FindComponentByClass<UMIAGimmickInteractionComponent>()) {
            Interaction->AddGimmick(Gimmick, bImmediate);
        }
    }
    if (AGameModeBase* GameMode = UGameplayStatics::GetGameMode(WorldContextObject)) {
        if (auto* Manager = GameMode->FindComponentByClass<UMIAGimmickManagerComponent>()) {
            Manager->RegisterGimmick(Gimmick);
        }
    }
}


