#pragma once
#include "CoreMinimal.h"
#include "UObject/Interface.h"
// Rotator is supplied by CoreMinimal.h
// Vector is supplied by CoreMinimal.h
#include "MIAPlayParticleEffectInterface.generated.h"

class UAnimSequenceBase;
class UParticleSystem;
class USkeletalMeshComponent;

UINTERFACE(Blueprintable, MinimalAPI)
class UMIAPlayParticleEffectInterface : public UInterface {
    GENERATED_BODY()
};

class IMIAPlayParticleEffectInterface : public IInterface {
    GENERATED_BODY()
public:
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool OnPreSpawnParticle(USkeletalMeshComponent* MeshComp, UAnimSequenceBase* Animation, UParticleSystem* PSTemplate, const FVector& LocationOffset, const FRotator& RotationOffset, const FVector& Scale, const FName& SocketName, const FName& IDTag);
    
};

