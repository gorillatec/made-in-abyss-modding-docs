#pragma once
#include "CoreMinimal.h"
#include "MIAAlt_AnimMod_NotifyInterface.h"
#include "MIAANS_ApplyCurve.h"
#include "MIAANS_FishingRodBend.generated.h"

UCLASS(Blueprintable, CollapseCategories, EditInlineNew)
class MADEINABYSS_API UMIAANS_FishingRodBend : public UMIAANS_ApplyCurve, public IMIAAlt_AnimMod_NotifyInterface {
    GENERATED_BODY()
public:
    UMIAANS_FishingRodBend();


    // Fix for true pure virtual functions not being implemented
};

