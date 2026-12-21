#pragma once
#include "CoreMinimal.h"
#include "MIAGA_PlayerBase.h"
#include "Templates/SubclassOf.h"
#include "MIAGA_Player_AbyssCursing.generated.h"

class AActor;
class UAnimMontage;
class UMIAAnimSeekerBase;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGA_Player_AbyssCursing : public UMIAGA_PlayerBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<AActor> ParticleSpawnerClass;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* PlayMontage;
    
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIAAnimSeekerBase* RefAnimInst;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    AActor* SpawnedParticleSpawner;
    
public:
    UMIAGA_Player_AbyssCursing();

private:
    UFUNCTION(BlueprintCallable)
    void OnTick(float deltaTime);
    
};

