#pragma once
#include "CoreMinimal.h"
#include "EItemKind.generated.h"

UENUM(BlueprintType)
enum class EItemKind : uint8 {
    IK_Not,
    IK_Item,
    IK_Relic,
    IK_Food,
    IK_RuckSack,
    IK_Bullet,
    IK_Arrow,
    IK_Seasoning,
    IK_Hat,
    IK_Gloves,
    IK_Tops,
    IK_Bottom,
    IK_Shoes,
    IK_Pickel,
    IK_Bow,
    IK_Gun,
    IK_Throwing,
    IK_Shield,
    IK_Machete,
    IK_FireCannon,
    IK_Accessory,
    IK_Material,
    IK_Important,
    IK_FishingRod,
    IK_FishingBait,
    IK_Haken,
    IK_Cuisine,
    IK_Medicine,
    IK_Tent,
    IK_Trap,
    IK_Entertain,
    IK_Rope,
};

