#pragma once
#include "CoreMinimal.h"
#include "MIAGA_PlayerBase.h"
#include "MIAGA_Player_DetrimentalEffectBase.generated.h"

class UParticleSystem;
class UParticleSystemComponent;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGA_Player_DetrimentalEffectBase : public UMIAGA_PlayerBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UParticleSystem* ParticleTemplate;
    
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UParticleSystemComponent* SpawnedParticle;
    
public:
    UMIAGA_Player_DetrimentalEffectBase();

    UFUNCTION(BlueprintCallable)
    void SpawnParticle();
    
};

