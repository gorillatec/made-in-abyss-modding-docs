#pragma once
#include "CoreMinimal.h"
#include "Engine/DataTable.h"
#include "MIASupporterComboSet.generated.h"

USTRUCT(BlueprintType)
struct MADEINABYSS_API FMIASupporterComboSet : public FTableRowBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 SetID;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float ChargeTime;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<uint8> MotionList;
    
    FMIASupporterComboSet();
};

