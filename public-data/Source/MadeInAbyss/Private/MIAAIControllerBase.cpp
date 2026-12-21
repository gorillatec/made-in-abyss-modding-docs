#include "MIAAIControllerBase.h"
#include "BehaviorTree/BehaviorTreeComponent.h"
#include "BehaviorTree/BlackboardComponent.h"
#include "GameFramework/Pawn.h"
#include "Engine/World.h"
#include "NavigationSystem.h"
#include "NavigationPath.h"
#include "MIAAICharacterBase.h"
#include "MIAEnemyAIController.h"
#include "MIAAnimAIBase.h"
#include "GameFramework/CharacterMovementComponent.h"
#include "BehaviorTree/Blackboard/BlackboardKeyType_Vector.h"

AMIAAIControllerBase::AMIAAIControllerBase(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->BlackboardComponent = CreateDefaultSubobject<UBlackboardComponent>(TEXT("BlackboardComponent"));
    this->BehaviorTreeComponent = CreateDefaultSubobject<UBehaviorTreeComponent>(TEXT("BehaviorComponent"));
    this->OwnerPawn = NULL;
}

void AMIAAIControllerBase::SetTickInterval(float Interval) {
}

bool AMIAAIControllerBase::NavSmoothMove() {
    auto* Agent = GetPawn();
    if (!Agent || !GetWorld()) return false;
    if (!Route.Num() || (RepathPeriod > 0.f && GetWorld()->GetTimeSeconds() >= NextRoute)) if (!NavFindPath()) return false;
    while (Route.IsValidIndex(RouteStep) && FVector::Dist2D(Agent->GetActorLocation(), Route[RouteStep]) <= FMath::Max(1.f,PathTolerance)) ++RouteStep;
    if (!Route.IsValidIndex(RouteStep)) return true;
    auto Direction = (Route[RouteStep] - Agent->GetActorLocation()).GetSafeNormal2D();
    Agent->AddMovementInput(Direction, PathSpeed);
    SetControlRotation(FMath::RInterpTo(GetControlRotation(), Direction.Rotation(), GetWorld()->GetDeltaSeconds(), PathTurn));
    return false;
}

void AMIAAIControllerBase::NavSetup(const FBlackboardKeySelector& TargetKey, float AcceptableRadius, float RerootInterval, float SpeedScale, float RotateInterpSpeed, float OrbitRadius) {
    PathKey = TargetKey;
    PathTolerance = AcceptableRadius;
    RepathPeriod = RerootInterval;
    PathSpeed = SpeedScale;
    PathTurn = RotateInterpSpeed;
    PathOrbit = OrbitRadius;
    Route.Reset();
    RouteStep = 0;
    NextRoute = 0.f;
}

bool AMIAAIControllerBase::NavIsGoal() {
    if (!OwnerPawn) return true;
    if (Route.Num() > 1 && FVector::Dist2D(Route.Last(), OwnerPawn->GetActorLocation()) > PathTolerance) return false;
    if (OwnerPawn->RefAnimAI) OwnerPawn->RefAnimAI->SetWalkAim(0.f, false);
    return true;
}

bool AMIAAIControllerBase::NavFindPath() {
    Route.Reset();
    RouteStep = 0;
    auto* Agent = GetPawn();
    if (!Agent || !GetWorld()) return false;
    const FNavLocation Start(Agent->GetActorLocation());
    FVector Goal = GetBlackboardValueAsVectorEx(PathKey);
    Goal += (Start.Location - Goal).GetSafeNormal2D() * PathOrbit;
    auto* Path = UNavigationSystemV1::FindPathToLocationSynchronously(this, Start.Location, Goal, Agent);
    if (!Path || !Path->IsValid()) return false;
    Route = Path->PathPoints;
    NextRoute = GetWorld()->GetTimeSeconds() + RepathPeriod;
    return Route.Num() > 0;
}

bool AMIAAIControllerBase::FlyMoveTo(const FVector& TargetLoc, const float GoalRadius, const bool bMove2D) {
    auto* Agent = GetPawn();
    if (!Agent) return false;
    FVector Delta = TargetLoc - Agent->GetActorLocation();
    if (bMove2D) Delta.Z = 0.f;
    if (Delta.Size() <= GoalRadius) return true;
    Agent->AddMovementInput(Delta.GetSafeNormal());
    return false;
}

bool AMIAAIControllerBase::FindEvacuationLocation(const FBlackboardKeySelector& Observed, const FBlackboardKeySelector& CenterKey, const float Length) {
    if (!GetPawn() || !GetBlackboardComponent()) return false;
    const FVector Here = GetPawn()->GetActorLocation();
    const FVector Away = (Here - GetBlackboardValueAsVectorEx(CenterKey)).GetSafeNormal2D();
    auto* Nav = FNavigationSystem::GetCurrent<UNavigationSystemV1>(GetWorld());
    FNavLocation Goal;
    if (!Nav || !Nav->ProjectPointToNavigation(Here + Away * Length, Goal)) return false;
    SetBlackboardValueAsVector(Observed.SelectedKeyName, Goal.Location);
    return true;
}

bool AMIAAIControllerBase::FindConeLocation(const FBlackboardKeySelector& Observed, const float RadiusMin, const float RadiusMax, const float StartAngle, const float EndAngle) {
    if (!OwnerPawn || !BlackboardComponent) return false;
    const FVector Origin = OwnerPawn->GetUnderLocation();
    const float Angle = FMath::DegreesToRadians(OwnerPawn->GetActorRotation().Yaw + FMath::FRandRange(StartAngle, EndAngle));
    const float Radius = FMath::FRandRange(RadiusMin, RadiusMax);
    FVector Candidate = Origin + FVector(FMath::Cos(Angle), FMath::Sin(Angle), 0.f) * Radius;
    if (OwnerPawn->bIsEnemy) {
        const auto* EnemyAI = Cast<AMIAEnemyAIController>(this);
        if (!EnemyAI) return false;
        const FVector Center = EnemyAI->GetTerritoryLocation();
        if (FVector::Dist2D(Candidate, Center) >= EnemyAI->GetTerritoryRadius()) {
            Candidate = Origin + (Center - Origin).GetSafeNormal2D() * Radius;
        }
    }
    const auto Key = Observed.GetSelectedKeyID();
    const FVector Previous = BlackboardComponent->GetValue<UBlackboardKeyType_Vector>(Key);
    FVector Endpoint;
    if (!OwnerPawn->CheckNavMeshMove(Origin, Candidate, Endpoint, 20.f)) {
        if (CheckIsOnNavMesh(Origin, Endpoint) || !CheckIsOnNavMesh(Candidate, Endpoint)) return false;
    }
    if (Previous != Endpoint) BlackboardComponent->SetValue<UBlackboardKeyType_Vector>(Key, Endpoint);
    return true;
}

bool AMIAAIControllerBase::FindCircledLocation(const FBlackboardKeySelector& Observed, const FBlackboardKeySelector& CenterKey, const float RadiusMin, const float RadiusMax) {
    if (!OwnerPawn || !BlackboardComponent) return false;
    const FVector Center = GetBlackboardValueAsVectorEx(CenterKey);
    if (FMath::IsNaN(Center.X)) return false;
    const float Angle = FMath::FRandRange(-PI, PI);
    const float Radius = FMath::FRandRange(RadiusMin, RadiusMax);
    const FVector Candidate = Center + FVector(FMath::Cos(Angle), FMath::Sin(Angle), 0.f) * Radius;
    const auto Key = Observed.GetSelectedKeyID();
    const FVector Previous = BlackboardComponent->GetValue<UBlackboardKeyType_Vector>(Key);
    FVector Endpoint;
    if (!OwnerPawn->CheckNavMeshMove(Center, Candidate, Endpoint, 20.f)) return false;
    if (Previous != Endpoint) BlackboardComponent->SetValue<UBlackboardKeyType_Vector>(Key, Endpoint);
    return true;
}

void AMIAAIControllerBase::CircleMoveSetup(const float Radius, const float HeadAim, const float SpeedScale) {
    CircleRadius = Radius;
    CircleAim = HeadAim;
    CircleSpeed = SpeedScale;
    if (auto* Agent = GetPawn()) CircleCenter = Agent->GetActorLocation() - FRotator(0,HeadAim,0).Vector() * Radius;
}

FVector AMIAAIControllerBase::CircleMove(const float deltaTime) {
    CircleAim = FRotator::NormalizeAxis(CircleAim + deltaTime * CircleSpeed);
    const auto Point = CircleCenter + FRotator(0,CircleAim,0).Vector() * CircleRadius;
    if (auto* Agent = GetPawn()) Agent->AddMovementInput((Point - Agent->GetActorLocation()).GetSafeNormal(), CircleSpeed);
    return Point;
}

bool AMIAAIControllerBase::CheckIsOnNavMesh(FVector Location, FVector& NavLocation) {
    if (!OwnerPawn || !OwnerPawn->GetCharacterMovement()) return false;
    auto* Nav = FNavigationSystem::GetCurrent<UNavigationSystemV1>(GetWorld());
    FNavLocation Projected;
    const auto& Agent = OwnerPawn->GetCharacterMovement()->GetNavAgentPropertiesRef();
    if (!Nav || !Nav->ProjectPointToNavigation(Location, Projected, FVector::ZeroVector, &Agent)) return false;
    NavLocation = Projected.Location;
    return true;
}

bool AMIAAIControllerBase::CheckAvoidWall(const FBlackboardKeySelector& Observed, const float Radius) {
    if (!OwnerPawn || !GetWorld() || !BlackboardComponent) return false;
    const FVector Origin = OwnerPawn->GetActorLocation();
    const FVector Forward = OwnerPawn->GetActorForwardVector() * Radius;
    const float Angles[] = {0.f, 45.f, -45.f, 100.f, -100.f, 180.f};
    const FCollisionQueryParams Params(TEXT("AI:CheckAvoidWall"), false);
    for (const float Angle : Angles) {
        const FVector Goal = Origin + FRotator(0.f, Angle, 0.f).RotateVector(Forward);
        FHitResult Hit;
        if (!GetWorld()->LineTraceSingleByChannel(Hit, Origin, Goal, ECC_GameTraceChannel2, Params)) {
            if (Angle == 0.f) return false;
            BlackboardComponent->SetValue<UBlackboardKeyType_Vector>(Observed.GetSelectedKeyID(), Goal);
            return true;
        }
    }
    return false;
}


