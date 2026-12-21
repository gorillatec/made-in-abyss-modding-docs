#pragma once
#include "CoreMinimal.h"
// Vector is supplied by CoreMinimal.h
#include "Engine/EngineTypes.h"
#include "MIAProjectileBase.h"
#include "MIAProjectileAoEBase.generated.h"

class AActor;
class UAudioComponent;
class UParticleSystem;
class UPrimitiveComponent;
class USoundCue;
class USphereComponent;

UCLASS(Blueprintable)
class MADEINABYSS_API AMIAProjectileAoEBase : public AMIAProjectileBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    USphereComponent* SphereComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UParticleSystem* particle;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float StartRadius;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float EndRadius;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float DurationTime;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    USoundCue* SoundAsset;
    
    AMIAProjectileAoEBase(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void SpawnParticle();
    
    UFUNCTION(BlueprintCallable)
    UAudioComponent* PlaySe(int32 SeId, FVector Location, bool bUseActorLocation);
    
private:
    UFUNCTION(BlueprintCallable)
    void OnComponentBeginOverlap(UPrimitiveComponent* OverlappedComponent, AActor* OtherActor, UPrimitiveComponent* OtherComp, int32 OtherBodyIndex, bool bFromSweep, const FHitResult& SweepResult);
    
public:
    UFUNCTION(BlueprintCallable)
    void Enabled(bool bEnable);
    
    UFUNCTION(BlueprintCallable)
    void Disabled(bool bDisable);
    
};

