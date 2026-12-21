#pragma once
#include "CoreMinimal.h"
// Rotator is supplied by CoreMinimal.h
// Vector is supplied by CoreMinimal.h
#include "GameFramework/Actor.h"
#include "Engine/EngineTypes.h"
#include "MIAParticleSystemActor.generated.h"

class UParticleSystem;
class UParticleSystemComponent;
class USceneComponent;

UCLASS(Blueprintable)
class MADEINABYSS_API AMIAParticleSystemActor : public AActor {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    USceneComponent* SceneComp;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UParticleSystem* ParticleTemplate;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    TArray<UParticleSystemComponent*> SpawnedParticles;
    
    AMIAParticleSystemActor(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    UParticleSystemComponent* SpawnParticleAttached(UParticleSystem* inParticleTemplate, USceneComponent* AttachToComponent, FName AttachPointName, TEnumAsByte<EAttachLocation::Type> LocationType, FVector Location, FRotator Rotation, FVector Scale);
    
    UFUNCTION(BlueprintCallable)
    void SetParticleAlpha(FName ParamName, float Alpha);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsFaded() const;
    
    UFUNCTION(BlueprintCallable)
    void FadeOut(FName ParamName, float FadeTime, bool inbFadeOutAutoDestroy);
    
    UFUNCTION(BlueprintCallable)
    void FadeIn(FName ParamName, float FadeTime);

private:
    FTimerHandle ParticleFade;
};

