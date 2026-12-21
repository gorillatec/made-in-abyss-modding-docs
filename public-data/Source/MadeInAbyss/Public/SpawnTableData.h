#pragma once
#include "CoreMinimal.h"
#include "Engine/DataTable.h"
#include "SpawnTableData.generated.h"

USTRUCT(BlueprintType)
struct FSpawnTableData : public FTableRowBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<uint8> Nums;
    
    MADEINABYSS_API FSpawnTableData();
};

