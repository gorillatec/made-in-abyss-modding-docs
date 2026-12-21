#pragma once
#include "CoreMinimal.h"
#include "BehaviorTree/BTService.h"
#include "BehaviorTree/BehaviorTreeTypes.h"
#include "MIADecoratorRangeRelativeInfo.h"
#include "MIABTS_FindMultiRangeRelative.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIABTS_FindMultiRangeRelative : public UBTService {
    GENERATED_BODY()
public:
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bPlayerOnly;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIADecoratorRangeRelativeInfo> RangeInfos;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FBlackboardKeySelector Observed;
    
public:
    UMIABTS_FindMultiRangeRelative();

};

