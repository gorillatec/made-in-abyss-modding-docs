#pragma once
#include "CoreMinimal.h"
#include "TextFadeControll.generated.h"

USTRUCT(BlueprintType)
struct FTextFadeControll {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<float> dist;
    
    MADEINABYSS_API FTextFadeControll();
};

