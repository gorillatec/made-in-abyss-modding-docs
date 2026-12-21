#pragma once
#include "CoreMinimal.h"
#include "Animation/AnimNotifies/AnimNotifyState_TimedParticleEffect.h"
#include "MIAANS_Seeker_BloodSplashEffect.generated.h"

UCLASS(Blueprintable, CollapseCategories, EditInlineNew)
class MADEINABYSS_API UMIAANS_Seeker_BloodSplashEffect : public UAnimNotifyState_TimedParticleEffect {
    GENERATED_BODY()
public:
    UMIAANS_Seeker_BloodSplashEffect();

};

