#pragma once
#include "CoreMinimal.h"
#include "MIAGA_Player_UseItemBase.h"
#include "MIAGA_Player_UseBandage.generated.h"

class AMIAHoldingItem_BandageBase;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGA_Player_UseBandage : public UMIAGA_Player_UseItemBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    AMIAHoldingItem_BandageBase* RefBandage;
    
    UMIAGA_Player_UseBandage();

};

