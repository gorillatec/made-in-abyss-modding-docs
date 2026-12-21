#pragma once
#include "CoreMinimal.h"
// Transform is supplied by CoreMinimal.h
#include "Components/ActorComponent.h"
#include "MIASignificanceManagerComponent.generated.h"

class AActor;

UCLASS(Blueprintable, ClassGroup=Custom, meta=(BlueprintSpawnableComponent))
class MADEINABYSS_API UMIASignificanceManagerComponent : public UActorComponent {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, EditFixedSize, meta=(AllowPrivateAccess=true))
    TArray<int32> SignificanceBucketSize;
    
    UMIASignificanceManagerComponent(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    void UpdateSignificance(const TArray<FTransform>& Viewpoints);
    
    UFUNCTION(BlueprintCallable)
    void UnregisterObject(AActor* Actor);
    
    UFUNCTION(BlueprintCallable)
    void RegisterObject(AActor* Actor);

private:
    TArray<TWeakObjectPtr<AActor>> Tracked;
};

