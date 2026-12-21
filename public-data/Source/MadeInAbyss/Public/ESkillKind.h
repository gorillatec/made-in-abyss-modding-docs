#pragma once
#include "CoreMinimal.h"
#include "ESkillKind.generated.h"

UENUM(BlueprintType)
enum class ESkillKind : uint8 {
    SK_None,
    SK_Cooking = 10,
    SK_Rucksack,
    SK_Mining,
    SK_Healing,
    SK_Information,
    SK_Pickel,
    SK_Machete,
    SK_Bow,
    SK_Gun,
    SK_Battle,
    SK_Climbing,
    SK_Rope,
    SK_Walking,
    SK_Fishing,
    SK_Craft,
    SK_ArrowArtisan = 30,
    SK_BulletArtisan,
    SK_Ecological,
    SK_GreatSkill,
    SK_Secrecy,
    SK_BadFood,
    SK_LoneWolf,
    SK_Observing,
};

