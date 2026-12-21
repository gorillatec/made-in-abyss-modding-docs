#pragma once
#include "CoreMinimal.h"
#include "EMIAKaginematsuArrowType.h"
#include "EMIAPlayerRopeMontageType.h"
#include "MIAGA_PlayerBase.h"
#include "Templates/SubclassOf.h"
#include "MIAGA_Player_RopeClimbActionBase.generated.h"

class AActor;
class UAnimMontage;
class UGameplayAbility;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGA_Player_RopeClimbActionBase : public UMIAGA_PlayerBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bUseAnimPlayRate;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bNeedMoveTo;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bMoveToRotationOnly;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bAllowAlmostArrived;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EMIAKaginematsuArrowType ApproachLocArrowType;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EMIAPlayerRopeMontageType RopeMontageType;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<UGameplayAbility> NextGAClass;
    
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    AActor* RefGimmick;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    UAnimMontage* PlayMontage;
    
public:
    UMIAGA_Player_RopeClimbActionBase();

private:
    UFUNCTION(BlueprintCallable)
    void OnPlayMontageFailed();
    
    UFUNCTION(BlueprintCallable)
    void OnPlayMontageCompleted();
    
    UFUNCTION(BlueprintCallable)
    void OnMoveToFinished();
    
    UFUNCTION(BlueprintCallable)
    void OnMoveToFailed();
    
    UFUNCTION(BlueprintCallable)
    void OnMoveToAlmostArrived();
    
};

