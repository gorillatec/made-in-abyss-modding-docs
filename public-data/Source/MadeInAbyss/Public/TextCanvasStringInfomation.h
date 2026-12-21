#pragma once
#include "CoreMinimal.h"
#include "RubyInfomation.h"
#include "TextCanvasStringInfomation.generated.h"

USTRUCT(BlueprintType)
struct FTextCanvasStringInfomation {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FString BaseMessage;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float BaseWidth;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FRubyInfomation> Rubys;
    
    MADEINABYSS_API FTextCanvasStringInfomation();
};

