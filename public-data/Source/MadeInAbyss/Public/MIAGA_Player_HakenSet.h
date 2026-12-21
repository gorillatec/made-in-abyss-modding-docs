#pragma once
#include "CoreMinimal.h"
#include "MIAGA_PlayerBase.h"
#include "MIAGA_Player_HakenSet.generated.h"

class AMIAGimmickBase;
class UAnimMontage;
class UArrowComponent;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGA_Player_HakenSet : public UMIAGA_PlayerBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    AMIAGimmickBase* RefGimmick;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* PlayMontage;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* NormalHakenSetMontage;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UArrowComponent* HakenSetLocArrow;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bInterrupted;
    
    UMIAGA_Player_HakenSet();

private:
    UFUNCTION(BlueprintCallable)
    void OnPlayMontageCompleted();
    
    UFUNCTION(BlueprintCallable)
    void OnMoveToFinished();
    
    UFUNCTION(BlueprintCallable)
    void OnMoveToFailed();
    
};

