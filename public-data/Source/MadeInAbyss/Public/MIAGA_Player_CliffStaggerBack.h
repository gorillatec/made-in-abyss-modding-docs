#pragma once
#include "CoreMinimal.h"
#include "MIAGA_PlayerBase.h"
#include "MIAGA_Player_CliffStaggerBack.generated.h"

class UAnimMontage;
class UMIACliffStaggerBackComponent;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGA_Player_CliffStaggerBack : public UMIAGA_PlayerBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UMIACliffStaggerBackComponent* RefCliffStaggerBackComponent;
    
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* PlayMontage;
    
public:
    UMIAGA_Player_CliffStaggerBack();

private:
    UFUNCTION(BlueprintCallable)
    void OnTick(float deltaTime);
    
    UFUNCTION(BlueprintCallable)
    void OnPlayMontageCompleted();
    
};

