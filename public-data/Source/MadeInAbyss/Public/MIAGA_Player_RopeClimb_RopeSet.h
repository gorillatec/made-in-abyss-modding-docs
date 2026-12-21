#pragma once
#include "CoreMinimal.h"
#include "MIAGA_Player_RopeClimbActionBase.h"
#include "MIAGA_Player_RopeClimb_RopeSet.generated.h"

class UAnimMontage;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGA_Player_RopeClimb_RopeSet : public UMIAGA_Player_RopeClimbActionBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* FromHakenMontage;
    
    UMIAGA_Player_RopeClimb_RopeSet();

};

