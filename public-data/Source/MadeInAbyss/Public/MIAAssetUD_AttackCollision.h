#pragma once
#include "CoreMinimal.h"
#include "Engine/AssetUserData.h"
#include "EMIAAttackCollisionGroup.h"
#include "MIAAssetUD_AttackCollision.generated.h"

UCLASS(Blueprintable, EditInlineNew)
class MADEINABYSS_API UMIAAssetUD_AttackCollision : public UAssetUserData {
    GENERATED_BODY()
public:
    UPROPERTY(EditAnywhere, meta=(AllowPrivateAccess=true))
    EMIAAttackCollisionGroup Group;
    
    UMIAAssetUD_AttackCollision();

};

