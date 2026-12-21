#pragma once
#include "CoreMinimal.h"
#include "EMIAKaginematsuArrowType.h"
#include "MIAGA_PlayerBase.h"
#include "MIAGA_Player_RegRopeActionBase.generated.h"

class AActor;
class AMIAAISupporterBase;
class UAnimMontage;
class UArrowComponent;
class UGameplayTask;
class UMIARegRopeHelperComponent;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGA_Player_RegRopeActionBase : public UMIAGA_PlayerBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* Montage1;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* Montage2;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bNeedMoveTo;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EMIAKaginematsuArrowType ApproachLocArrowType;
    
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    AActor* RefGimmick;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
    UArrowComponent* RefApproachLocArrow;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    UAnimMontage* PlayingMontage;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    TArray<UAnimMontage*> PlayMontageQueue;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    UGameplayTask* CurrentPlayMontageTask;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    AMIAAISupporterBase* RefReg;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
    UMIARegRopeHelperComponent* RefRegRopeHelper;
    
public:
    UMIAGA_Player_RegRopeActionBase();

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
    
private:
    UFUNCTION(BlueprintCallable)
    void CharaFadeIn_OnFinished();
    
};

