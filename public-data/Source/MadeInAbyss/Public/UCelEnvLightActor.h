#pragma once
#include "CoreMinimal.h"
// LinearColor is supplied by CoreMinimal.h
#include "GameFramework/Actor.h"
#include "UCelEnvLightActor.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API AUCelEnvLightActor : public AActor {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
    FLinearColor EnvCol;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
    float Radius;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
    float Intensity;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
    bool Visiblity;
    
    AUCelEnvLightActor(const FObjectInitializer& ObjectInitializer);

};

