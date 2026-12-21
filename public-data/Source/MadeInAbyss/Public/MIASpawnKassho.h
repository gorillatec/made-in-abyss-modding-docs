#pragma once
#include "CoreMinimal.h"
// Vector is supplied by CoreMinimal.h
#include "Engine/EngineTypes.h"
#include "GameplayTagContainer.h"
#include "MIASpawnSimple.h"
#include "MIASpawnKassho.generated.h"

class AActor;
class UPrimitiveComponent;
class USphereComponent;
class UStaticMeshComponent;

UCLASS(Blueprintable)
class MADEINABYSS_API AMIASpawnKassho : public AMIASpawnSimple {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bRidingOnCap;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bIsBreaked;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bIsSpawned;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float MaxLife;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Life;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    USphereComponent* OverlapCollision;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UStaticMeshComponent* BulletCheckCollision;
    
    AMIASpawnKassho(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    void SpawnKassho();
    
protected:
    UFUNCTION(BlueprintCallable)
    void RemovePlayerDelegates();
    
public:
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnUpdateVisual();
    
    UFUNCTION(BlueprintCallable)
    void OnStateStart(FGameplayTagContainer inTags, FGameplayTagContainer inAddedTags);
    
    UFUNCTION(BlueprintCallable)
    void OnStateEnd(FGameplayTagContainer inTags, FGameplayTagContainer inRemovedTags);
    
private:
    UFUNCTION(BlueprintCallable)
    void OnEndPlayerOverlap(UPrimitiveComponent* OverlappedComponent, AActor* OtherActor, UPrimitiveComponent* OtherComp, int32 OtherBodyIndex);
    
public:
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnDamaged();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnCoverBraek();
    
private:
    UFUNCTION(BlueprintCallable)
    void OnBulletHit(UPrimitiveComponent* HitComp, AActor* OtherActor, UPrimitiveComponent* OtherComp, FVector NormalImpulse, const FHitResult& Hit);
    
    UFUNCTION(BlueprintCallable)
    void OnBeginPlayerOverlap(UPrimitiveComponent* OverlappedComponent, AActor* OtherActor, UPrimitiveComponent* OtherComp, int32 OtherBodyIndex, bool bFromSweep, const FHitResult& SweepResult);
    
public:
    UFUNCTION(BlueprintCallable)
    void OnAttacked();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetLifeRate();
    
    UFUNCTION(BlueprintCallable)
    void CalcDamage(float damageAmount);
    
protected:
    UFUNCTION(BlueprintCallable)
    void AddPlayerDelegates();
    
};

