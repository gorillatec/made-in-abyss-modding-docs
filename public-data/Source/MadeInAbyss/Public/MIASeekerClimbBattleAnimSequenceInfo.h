#pragma once
#include "CoreMinimal.h"
#include "MIASeekerClimbBattleAnimSequenceInfo.generated.h"

class UAnimSequence;

USTRUCT(BlueprintType)
struct FMIASeekerClimbBattleAnimSequenceInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimSequence* ClimbWall_Idle;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimSequence* Roping_Idle;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimSequence* RopingAir_Idle;
    
    MADEINABYSS_API FMIASeekerClimbBattleAnimSequenceInfo();
};

