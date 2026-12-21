#pragma once
#include "CoreMinimal.h"
// Vector is supplied by CoreMinimal.h
#include "Components/ActorComponent.h"
#include "MIABloodyExpressionMaterialFader.h"
#include "MIABloodyExpressionComponent.generated.h"

class UMaterialInstance;

UCLASS(Blueprintable, ClassGroup=Custom, meta=(BlueprintSpawnableComponent))
class MADEINABYSS_API UMIABloodyExpressionComponent : public UActorComponent {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float BloodDecalSpawnDelayRandomMin;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float BloodDecalSpawnDelayRandomMax;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FVector BloodDecalSize;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<UMaterialInstance*> BloodDecalMaterials;
    
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIABloodyExpressionMaterialFader> MaterialFaders;
    
public:
    UMIABloodyExpressionComponent(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    void StopBloodDecalSpawn();
    
    UFUNCTION(BlueprintCallable)
    void StartBloodDecalSpawn(bool bForceSpawn);
    
protected:
    UFUNCTION(BlueprintCallable)
    void OnModCharaCompleted();
    
public:
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsBleedingFromFace() const;
    
    UFUNCTION(BlueprintCallable)
    void BleedOnOff(bool bOnOff, bool bBleedingFromFace, bool bBleedingFromArm, bool bBleedingFromLeg, bool bBleedingFromBody, float FadeTime);
    
    UFUNCTION(BlueprintCallable)
    void BleedFromLeg(bool bOnOff, float FadeTime);
    
    UFUNCTION(BlueprintCallable)
    void BleedFromFace(bool bOnOff, float FadeTime);
    
    UFUNCTION(BlueprintCallable)
    void BleedFromBody(bool bOnOff, float FadeTime);
    
    UFUNCTION(BlueprintCallable)
    void BleedFromArm(bool bOnOff, float FadeTime);

private:
    int32 Wounds[4] = {};
    bool bForceBlood = false;
    FTimerHandle DecalHandle;
    FTimerHandle FadeHandles[4];
    void SpawnBlood();
    void SetBlood(int32 Region, bool bShow, float Seconds);
};

