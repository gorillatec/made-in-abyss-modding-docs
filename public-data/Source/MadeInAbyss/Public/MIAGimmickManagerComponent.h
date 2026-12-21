#pragma once
#include "CoreMinimal.h"
// Transform is supplied by CoreMinimal.h
// Vector is supplied by CoreMinimal.h
#include "Components/ActorComponent.h"
#include "MIAGimmickManagerComponent.generated.h"

class AMIAGimmickBase;

UCLASS(Blueprintable, ClassGroup=Custom, meta=(BlueprintSpawnableComponent))
class MADEINABYSS_API UMIAGimmickManagerComponent : public UActorComponent {
    GENERATED_BODY()
public:
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<AMIAGimmickBase*> Gimmicks;
    
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, EditFixedSize, meta=(AllowPrivateAccess=true))
    TArray<int32> SignificanceBucketSize;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float SignificanceDistance;
    
    UMIAGimmickManagerComponent(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    void UpdateSignificance(const TArray<FTransform>& Viewpoints);
    
    UFUNCTION(BlueprintCallable)
    void UnregisterGimmick(AMIAGimmickBase* Gimmick);
    
    UFUNCTION(BlueprintCallable)
    void RegisterGimmick(AMIAGimmickBase* Gimmick);
    
    UFUNCTION(BlueprintCallable)
    void OnLevelSetup(const int32 MapId);
    
    UFUNCTION(BlueprintCallable)
    void InitializeMiningPoints();
    
    UFUNCTION(BlueprintCallable)
    void InitializeCollectingPoints();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FVector GetNorthVector(const FVector& TargetLocation, const FVector& DefaultNorthVector) const;
    
};

