#pragma once
#include "CoreMinimal.h"
#include "Styling/SlateColor.h"
#include "TextColorInfomation.generated.h"

USTRUCT(BlueprintType)
struct FTextColorInfomation {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FString Message;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FSlateColor Color;
    
    MADEINABYSS_API FTextColorInfomation();
};

