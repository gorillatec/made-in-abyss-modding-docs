#pragma once
#include "CoreMinimal.h"
#include "Animation/AnimNotifies/AnimNotify.h"
#include "EActionSeKind.h"
#include "MIAAN_SeekerActionSe.generated.h"

UCLASS(Blueprintable, CollapseCategories)
class MADEINABYSS_API UMIAAN_SeekerActionSe : public UAnimNotify {
    GENERATED_BODY()
public:
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EActionSeKind Kind;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 ID;
    
public:
    UMIAAN_SeekerActionSe();

};

