#pragma once
#include "CoreMinimal.h"
#include "Engine/AssetUserData.h"
#include "EMIAClimbCollisionType.h"
#include "MIAAssetUD_ClimbCollision.generated.h"

UCLASS(Blueprintable, EditInlineNew)
class MADEINABYSS_API UMIAAssetUD_ClimbCollision : public UAssetUserData {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EMIAClimbCollisionType Type;
    
    UMIAAssetUD_ClimbCollision();

};

