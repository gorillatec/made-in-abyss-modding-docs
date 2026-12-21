#pragma once
#include "CoreMinimal.h"
#include "Engine/DataAsset.h"
#include "MIAPlayerDetrimentalEffectInfo.h"
#include "MIAPlayerDetrimentalEffectInfoSet.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAPlayerDetrimentalEffectInfoSet : public UDataAsset {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAPlayerDetrimentalEffectInfo FemaleInfo;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAPlayerDetrimentalEffectInfo MaleInfo;
    
    UMIAPlayerDetrimentalEffectInfoSet();

};

