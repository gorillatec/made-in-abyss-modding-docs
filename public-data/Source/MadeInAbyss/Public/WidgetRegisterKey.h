#pragma once
#include "CoreMinimal.h"
#include "InputCoreTypes.h"
#include "EButtonAssign.h"
#include "WidgetKeyState.h"
#include "WidgetRegisterKey.generated.h"

USTRUCT(BlueprintType)
struct MADEINABYSS_API FWidgetRegisterKey {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FKey Key;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EButtonAssign Assign;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bJudge;
    
    FWidgetRegisterKey();

public:
    FWidgetKeyState State;
};

