#pragma once
#include "CoreMinimal.h"
#include "EItemRefineKind.generated.h"

UENUM(BlueprintType)
enum class EItemRefineKind : uint8 {
    IRK_None,
    IRK_Pickel,
    IRK_Machete,
    IRK_Gun,
    IRK_Bow,
    IRK_Bullet,
    IRK_Arrow,
    IRK_Hat,
    IRK_Tops,
    IRK_Bottom,
    IRK_Gloves,
    IRK_Shoes,
    IRK_Accessory,
    IRK_Cuisine,
    IRK_Food,
    IRK_Seasoning,
    IRK_Medicine,
    IRK_Throwing,
    IRK_FishingRod,
    IRK_FishingBait,
    IRK_Rope,
    IRK_Haken,
    IRK_Material,
    IRK_Relic,
    IRK_Item,
    IRK_Multiple,
    IRK_Sell_Relic,
    IRK_NotRelic,
    IRK_CanEquip,
    Num,
};

