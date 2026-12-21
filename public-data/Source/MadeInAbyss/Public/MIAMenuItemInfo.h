#pragma once
#include "CoreMinimal.h"
#include "EMenuItemInfoIcon.h"
#include "MIAMenuItemInfo.generated.h"

USTRUCT(BlueprintType)
struct MADEINABYSS_API FMIAMenuItemInfo {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 Index;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 ID;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 Num;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 Work;

    // Printed as ProgWork by LibDebug. Matches the native-only FMIAItem reservation.
    int32 EquipWork = 0;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EMenuItemInfoIcon Icon;
    
    FMIAMenuItemInfo();
};

