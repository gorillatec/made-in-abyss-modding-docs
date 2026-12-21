#pragma once
#include "CoreMinimal.h"
#include "Engine/DataTable.h"
#include "ESettingMotionKind.h"
#include "EUIWarningKind.h"
#include "MIASubGaugeSetting.generated.h"

USTRUCT(BlueprintType)
struct MADEINABYSS_API FMIASubGaugeSetting : public FTableRowBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Value;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float LifeDecrease;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    ESettingMotionKind Motion;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EUIWarningKind UIKind;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float AttackAdditionFactor;
    
    FMIASubGaugeSetting();
};

