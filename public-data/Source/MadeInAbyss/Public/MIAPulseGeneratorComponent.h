#pragma once
#include "CoreMinimal.h"
#include "Components/ActorComponent.h"
#include "MIAGeneratorSetting.h"
#include "MIAPulseGeneratorComponent.generated.h"

UCLASS(Blueprintable, ClassGroup=Custom, meta=(BlueprintSpawnableComponent))
class MADEINABYSS_API UMIAPulseGeneratorComponent : public UActorComponent {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAGeneratorSetting> Generators;
    
    UMIAPulseGeneratorComponent(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetMixAmplitude(const int32 Index1, const int32 Index2);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetAmplitude(const int32 Index);
    
};

