#pragma once
#include "CoreMinimal.h"
#include "MIASeekerAimAnimSet.generated.h"

class UAnimSequence;
class UBlendSpace;

USTRUCT(BlueprintType)
struct FMIASeekerAimAnimSet {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UBlendSpace* BlendSpace;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimSequence* BaseAnim;
    
    MADEINABYSS_API FMIASeekerAimAnimSet();
};

