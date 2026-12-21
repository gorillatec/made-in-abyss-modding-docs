#pragma once
#include "CoreMinimal.h"
#include "Components/ActorComponent.h"
#include "GameplayTagContainer.h"
#include "MIAFacialPresetData.h"
#include "MIAGameplayTagsNotify.h"
#include "MIAFacialManagerComponent.generated.h"

class UMIAFacialInstance;
class UMIAFacialPresetDataSet;

UCLASS(Blueprintable, ClassGroup=Custom, meta=(BlueprintSpawnableComponent))
class MADEINABYSS_API UMIAFacialManagerComponent : public UActorComponent, public IMIAGameplayTagsNotify {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIAFacialPresetDataSet* FacialPresetDataSet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<FGameplayTag, FMIAFacialPresetData> OverridePresets;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Interp, meta=(AllowPrivateAccess=true))
    FString PresetTagStringForCinema;
    
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<UMIAFacialInstance*> ActiveInstances;
    
public:
    UMIAFacialManagerComponent(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    void StopPresetForCinema();
    
    UFUNCTION(BlueprintCallable)
    void StopPreset(const FGameplayTag presetTag);
    
    UFUNCTION(BlueprintCallable)
    void PlayPresetForCinema();
    
    UFUNCTION(BlueprintCallable)
    void DebugPrint();
    
    UFUNCTION(BlueprintCallable)
    void BP_PlayPreset(const FGameplayTag presetTag);
    

    // Fix for true pure virtual functions not being implemented

private:
    TMap<FGameplayTag, FTimerHandle> PreviewPresets;
    FGameplayTag CinemaTag;
    USkeletalMeshComponent* FaceMesh() const;
};

