#pragma once
#include "CoreMinimal.h"
#include "MIASpawnBase.h"
#include "MIASpawnFromTable.generated.h"

class UDataTable;

UCLASS(Blueprintable)
class MADEINABYSS_API AMIASpawnFromTable : public AMIASpawnBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UDataTable* DataTable;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 LoopPoint;
    
    AMIASpawnFromTable(const FObjectInitializer& ObjectInitializer);

};

