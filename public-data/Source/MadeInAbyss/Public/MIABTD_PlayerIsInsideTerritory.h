#pragma once
#include "CoreMinimal.h"
#include "BehaviorTree/BTDecorator.h"
#include "MIABTD_PlayerIsInsideTerritory.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIABTD_PlayerIsInsideTerritory : public UBTDecorator {
    GENERATED_BODY()
public:
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bPlayerOnly;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float RadiusOffset;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bSkipSneakingCheck;
    
public:
    UMIABTD_PlayerIsInsideTerritory();

};

