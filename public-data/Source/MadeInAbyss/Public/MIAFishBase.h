#pragma once
#include "CoreMinimal.h"
// Vector is supplied by CoreMinimal.h
#include "GameFramework/Character.h"
#include "Templates/SubclassOf.h"
#include "MIAFishBase.generated.h"

class AActor;
class AMIAFishBase;
class AMIAFishControllerBase;
class UAnimMontage;
class UAnimSequence;
class UAnimationAsset;
class UBehaviorTree;
class UBlackboardData;
class UBlendSpaceBase;
class UMIAFishAnimBase;
class USceneComponent;

UCLASS(Blueprintable)
class MADEINABYSS_API AMIAFishBase : public ACharacter {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UBehaviorTree* BTAsset;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UBlackboardData* BBAsset;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UBlendSpaceBase* IdleSwimAsset;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* MontageSprint;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimSequence* AnimPeck;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimSequence* AnimEat;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimSequence* AnimTumble;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimationAsset* AnimFishedUp;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 FishID;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bEating;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bCaught;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIAFishAnimBase* RefAnim;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float DefaultSwimSpeed;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bOverwriteSpeed;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float ApproachRate;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float ApproachSpeedScale;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    AMIAFishControllerBase* AIController;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    USceneComponent* HookPoint;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FName HookPointSocketName;
    
    AMIAFishBase(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    static int32 SubclassToFishID(const TSubclassOf<AMIAFishBase> SubClass);
    
    UFUNCTION(BlueprintCallable)
    void StartedEat();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void SetTargetPoint(AActor* TargetPoint);
    
    UFUNCTION(BlueprintCallable)
    void SetApproachSpeed();
    
    UFUNCTION(BlueprintCallable)
    void RotateToFishhook(const FVector Fishhook, const float Interp);
    
    UFUNCTION(BlueprintCallable)
    void OverwriteAnimSpeed(const float Speed);
    
    UFUNCTION(BlueprintCallable)
    void MoveToFishhook(const FVector Fishhook);
    
    UFUNCTION(BlueprintCallable)
    void MoveStopAndReset();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetBitingTime() const;
    
    UFUNCTION(BlueprintCallable)
    void FishhookThrown(const bool InFlag, const FVector InPoint);

private:
    bool bHookActive = false;
    bool bStartedEating = false;
    FVector HookTarget = FVector::ZeroVector;
    TWeakObjectPtr<AActor> SwimTarget;
};

