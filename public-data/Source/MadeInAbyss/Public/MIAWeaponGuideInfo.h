#pragma once
#include "CoreMinimal.h"
#include "Engine/DataTable.h"
#include "EItemKind.h"
#include "MIAWeaponGuideInfo.generated.h"

USTRUCT(BlueprintType)
struct MADEINABYSS_API FMIAWeaponGuideInfo : public FTableRowBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EItemKind itemKind;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 ItemId;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bAttention;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<int32> BtnIds;
    
    FMIAWeaponGuideInfo();
};

