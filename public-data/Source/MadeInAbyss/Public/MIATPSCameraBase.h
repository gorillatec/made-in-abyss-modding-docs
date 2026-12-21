#pragma once
#include "CoreMinimal.h"
#include "GameFramework/Actor.h"
#include "GameplayTagContainer.h"
#include "GameplayTagContainer.h"
#include "MIACameraParam.h"
#include "MIAPostprocessMaterialInfo.h"
#include "MIATPSCameraBase.generated.h"

class APawn;
class UArrowComponent;
class UCameraComponent;
class UMIACameraDelayParamSet;
class UMIASpringArmComponent;
class USplineComponent;

UCLASS(Blueprintable)
class MADEINABYSS_API AMIATPSCameraBase : public AActor {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UArrowComponent* ArrowComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UMIASpringArmComponent* SpringArmComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UCameraComponent* CameraComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    USplineComponent* SplineComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIACameraDelayParamSet* DelayParamSet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float ClimbingStartInterpTime;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TMap<FGameplayTag, FMIACameraParam> CameraParams;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIACameraParam FollowCameraParam;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAPostprocessMaterialInfo> PostprocessMaterialInfos;
    
    AMIATPSCameraBase(const FObjectInitializer& ObjectInitializer);

private:
    UFUNCTION(BlueprintCallable)
    void OnUnPossessed(APawn* possessedPawn);
    
public:
    UFUNCTION(BlueprintCallable)
    void OnStateStart(FGameplayTagContainer inTags, FGameplayTagContainer inAddedTags);
    
    UFUNCTION(BlueprintCallable)
    void OnStateLockOn_Start();
    
    UFUNCTION(BlueprintCallable)
    void OnStateLockOn_End();
    
    UFUNCTION(BlueprintCallable)
    void OnStateEnd(FGameplayTagContainer inTags, FGameplayTagContainer inRemovedTags);
    
    UFUNCTION(BlueprintCallable)
    void OnStateAimingOrThrowing_Start();
    
    UFUNCTION(BlueprintCallable)
    void OnStateAimingOrThrowing_End();
    
private:
    UFUNCTION(BlueprintCallable)
    void OnPossessed(APawn* newPawn);
    
public:
    UFUNCTION(BlueprintCallable)
    void OnPlayClimbMantleDownMontage();
    
    UFUNCTION(BlueprintCallable)
    void OnClimbingStart();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnStateThrowing_Start();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnStateThrowing_End();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnStateLockOnStart();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnStateLockOnEnd();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnStateAiming_Start();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnStateAiming_End();
    
};

