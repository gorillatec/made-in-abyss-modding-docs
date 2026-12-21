#pragma once
#include "CoreMinimal.h"
#include "MIAGA_Player_AimBase.h"
#include "MIAGA_Player_BowAimBase.generated.h"

class UAnimMontage;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGA_Player_BowAimBase : public UMIAGA_Player_AimBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* FireMontage;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* ReloadMontage;
    
    UMIAGA_Player_BowAimBase();

private:
    UFUNCTION(BlueprintCallable)
    void OnTick(float deltaTime);
    
    UFUNCTION(BlueprintCallable)
    void OnPlayReloadMontageCompleted();
    
    UFUNCTION(BlueprintCallable)
    void OnPlayFireMontageCompleted();
    
};

