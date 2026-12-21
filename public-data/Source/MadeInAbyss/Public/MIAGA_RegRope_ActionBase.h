#pragma once
#include "CoreMinimal.h"
#include "Navigation/PathFollowingComponent.h"
#include "EMIAKaginematsuArrowType.h"
#include "MIAGA_AISupporterBase.h"
#include "MIAGA_RegRope_ActionBase.generated.h"

class AActor;
class AMIAPlayerBase;
class UAnimMontage;
class UArrowComponent;
class UGameplayTask;
class UMIARegRopeHelperComponent;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGA_RegRope_ActionBase : public UMIAGA_AISupporterBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* Montage1;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* Montage2;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bNeedMoveTo;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bAutoStartPhase;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EMIAKaginematsuArrowType ApproachLocArrowType;
    
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    AActor* RefGimmick;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
    UMIARegRopeHelperComponent* RefHelper;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    AMIAPlayerBase* RefPlayer;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
    UArrowComponent* RefApproachLocArrow;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    UAnimMontage* PlayingMontage;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    TArray<UAnimMontage*> PlayMontageQueue;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    UGameplayTask* CurrentPlayMontageTask;
    
public:
    UMIAGA_RegRope_ActionBase();

protected:
    UFUNCTION(BlueprintCallable)
    void PhasePlayMontage_OnFailed();
    
    UFUNCTION(BlueprintCallable)
    void PhasePlayMontage_OnCompleted();
    
    UFUNCTION(BlueprintCallable)
    void PhasePlayMontage_OnAllCompleted();
    
    UFUNCTION(BlueprintCallable)
    void PhaseMoveTo_OnFinished();
    
    UFUNCTION(BlueprintCallable)
    void PhaseMoveTo_OnFailed();
    
    UFUNCTION(BlueprintCallable)
    void PhaseMoveTo_OnAlmostArrived();
    
    UFUNCTION(BlueprintCallable)
    void PhaseAIMoveTo_OnSuccessed(TEnumAsByte<EPathFollowingResult::Type> MovementResult);
    
    UFUNCTION(BlueprintCallable)
    void PhaseAIMoveTo_OnFailed(TEnumAsByte<EPathFollowingResult::Type> MovementResult);
    
private:
    UFUNCTION(BlueprintCallable)
    void CharaFadeIn_OnFinished();
    
};

