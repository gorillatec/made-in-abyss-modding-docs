#pragma once
#include "CoreMinimal.h"
#include "Engine/DataTable.h"
#include "MIAEventMessage.generated.h"

USTRUCT(BlueprintType)
struct MADEINABYSS_API FMIAEventMessage : public FTableRowBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 CharaID;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 Voice;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FText Message;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FText Talker;
    
    FMIAEventMessage();
};

