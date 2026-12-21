#pragma once
#include "CoreMinimal.h"
#include "IconMessageInfomation.generated.h"

USTRUCT(BlueprintType)
struct FIconMessageInfomation {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 ButtonId;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FString Message;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bNotConvert;
    
    MADEINABYSS_API FIconMessageInfomation();
};

