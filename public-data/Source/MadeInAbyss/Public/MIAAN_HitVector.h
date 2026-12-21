#pragma once
#include "CoreMinimal.h"
// Vector is supplied by CoreMinimal.h
#include "Animation/AnimNotifies/AnimNotify.h"
#include "MIAAN_HitVector.generated.h"

UCLASS(Blueprintable, CollapseCategories)
class MADEINABYSS_API UMIAAN_HitVector : public UAnimNotify {
    GENERATED_BODY()
public:
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FVector HitDir;
    
public:
    UMIAAN_HitVector();

};

