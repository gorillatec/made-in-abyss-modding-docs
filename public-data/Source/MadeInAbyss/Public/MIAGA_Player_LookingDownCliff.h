#pragma once
#include "CoreMinimal.h"
#include "MIAGA_PlayerBase.h"
#include "MIAGA_Player_LookingDownCliff.generated.h"

class UMIACliffStaggerBackComponent;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGA_Player_LookingDownCliff : public UMIAGA_PlayerBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UMIACliffStaggerBackComponent* RefCliffStaggerBackComponent;
    
    UMIAGA_Player_LookingDownCliff();

private:
    UFUNCTION(BlueprintCallable)
    void OnTick(float deltaTime);
    
};

