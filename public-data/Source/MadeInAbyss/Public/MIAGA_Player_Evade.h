#pragma once
#include "CoreMinimal.h"
#include "MIAGA_PlayerBase.h"
#include "MIAMoveNotifyInterface.h"
#include "MIAGA_Player_Evade.generated.h"

class UAnimMontage;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGA_Player_Evade : public UMIAGA_PlayerBase, public IMIAMoveNotifyInterface {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* EvadeMontage;
    
    UMIAGA_Player_Evade();

    UFUNCTION(BlueprintCallable)
    void SelectMontage();
    
private:
    UFUNCTION(BlueprintCallable)
    void OnPlayMontageCompleted();
    

    // Fix for true pure virtual functions not being implemented
};

