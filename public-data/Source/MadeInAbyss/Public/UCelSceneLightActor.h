#pragma once
#include "CoreMinimal.h"
// LinearColor is supplied by CoreMinimal.h
// Rotator is supplied by CoreMinimal.h
#include "GameFramework/Actor.h"
#include "UCelSceneLightActor.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API AUCelSceneLightActor : public AActor {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
    FLinearColor SceneLightCol;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
    FRotator SceneLightDir;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Priority;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float ScalePer;
    
    AUCelSceneLightActor(const FObjectInitializer& ObjectInitializer);

};

