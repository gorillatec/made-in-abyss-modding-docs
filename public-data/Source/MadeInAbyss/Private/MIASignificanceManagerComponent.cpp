#include "MIASignificanceManagerComponent.h"
#include "GameFramework/Actor.h"

UMIASignificanceManagerComponent::UMIASignificanceManagerComponent(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->SignificanceBucketSize.AddDefaulted(4);
}

void UMIASignificanceManagerComponent::UpdateSignificance(const TArray<FTransform>& Viewpoints) {
    Tracked.RemoveAll([](const TWeakObjectPtr<AActor>& Actor){ return !Actor.IsValid(); });
    auto Distance = [&](const TWeakObjectPtr<AActor>& Actor) {
        float D = MAX_flt;
        for (const auto& View : Viewpoints) D = FMath::Min(D,FVector::DistSquared(Actor->GetActorLocation(),View.GetLocation()));
        return D;
    };
    Tracked.StableSort([&](const TWeakObjectPtr<AActor>& A,const TWeakObjectPtr<AActor>& B) { return Distance(A) < Distance(B); });
    int32 Index = 0;
    for (int32 Bucket=0; Bucket<SignificanceBucketSize.Num(); ++Bucket) {
        for (int32 I = 0; I < SignificanceBucketSize[Bucket] && Tracked.IsValidIndex(Index); ++I,++Index) {
            Tracked[Index]->SetActorTickInterval(Bucket / 30.f);
        }
    }
}

void UMIASignificanceManagerComponent::UnregisterObject(AActor* Actor) {
    Tracked.Remove(Actor);
}

void UMIASignificanceManagerComponent::RegisterObject(AActor* Actor) {
    if (Actor) Tracked.AddUnique(Actor);
}


