#pragma once
#include "CoreMinimal.h"
// Vector is supplied by CoreMinimal.h
#include "Components/ActorComponent.h"
#include "Engine/EngineTypes.h"
#include "MIAWallCrawlerComponent.generated.h"

class AActor;
class AMIAEnemyBase;
class AMIAWallTerritory;
class UCharacterMovementComponent;
class UPrimitiveComponent;

UCLASS(Blueprintable, ClassGroup=Custom, meta=(BlueprintSpawnableComponent))
class MADEINABYSS_API UMIAWallCrawlerComponent : public UActorComponent {
    GENERATED_BODY()
public:
protected:
    UPROPERTY(BlueprintReadWrite, DuplicateTransient, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    AMIAEnemyBase* CharacterOwner;
    
    UPROPERTY(BlueprintReadWrite, DuplicateTransient, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
    UCharacterMovementComponent* OwnerMovementComponent;
    
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    AMIAWallTerritory* WallTerritory;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bLookDown;
    
    UMIAWallCrawlerComponent(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    void WalkWallTo(float deltaTime, FVector Destination, FVector AimLocation, float MaxTurnSpeed);
    
    UFUNCTION(BlueprintCallable)
    bool PushToWall(float deltaTime, bool bForceUpdate);
    
private:
    UFUNCTION(BlueprintCallable)
    void OnOverlapEnd(UPrimitiveComponent* OverlappedComponent, AActor* OtherActor, UPrimitiveComponent* OtherComp, int32 OtherBodyIndex);
    
    UFUNCTION(BlueprintCallable)
    void OnOverlapBegin(UPrimitiveComponent* OverlappedComponent, AActor* OtherActor, UPrimitiveComponent* OtherComp, int32 OtherBodyIndex, bool bFromSweep, const FHitResult& SweepResult);
    
public:
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsInWallTerritory() const;

private:
    bool bInsideWallTerritory = false;
};

