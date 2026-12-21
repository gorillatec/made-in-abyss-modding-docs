#pragma once
#include "CoreMinimal.h"
#include "UObject/Interface.h"
// Rotator is supplied by CoreMinimal.h
// Vector is supplied by CoreMinimal.h
#include "GameplayTagContainer.h"
#include "EMIASeekerLayeredBlendType.h"
#include "MIAAnimSeekerInterface.generated.h"

class UBlendSpace;

UINTERFACE(Blueprintable, MinimalAPI)
class UMIAAnimSeekerInterface : public UInterface {
    GENERATED_BODY()
};

class IMIAAnimSeekerInterface : public IInterface {
    GENERATED_BODY()
public:
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void StopNormalIdleWalkRunInterp();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void StopLayeredBlendMontage(EMIASeekerLayeredBlendType BlendType);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void SetSlidingRoll(float Roll);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void SetRopeAirRatio(float Ratio);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void SetAimVectorAndRotator(const FVector& aimVec, const FRotator& aimRot);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void SetAimOffset(UBlendSpace* BlendSpace);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    float GetAimingOffsetYaw(const FGameplayTag& ItemTag) const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void EnableLayer(EMIASeekerLayeredBlendType BlendType, bool bEnable);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void DisableLayer(EMIASeekerLayeredBlendType BlendType, bool bDisable);
    
};

