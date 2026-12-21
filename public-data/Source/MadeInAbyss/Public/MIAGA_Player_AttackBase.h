#pragma once
#include "CoreMinimal.h"
#include "MIAGA_PlayerBase.h"
#include "MIAGA_Player_AttackBase.generated.h"

class AActor;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGA_Player_AttackBase : public UMIAGA_PlayerBase {
    GENERATED_BODY()
public:
    UMIAGA_Player_AttackBase();

    UFUNCTION(BlueprintCallable)
    void UpdateTarget(float inTargetSearchRange, float inTargetPriorityRange, float inTargetFOV, bool inbLockon);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    AActor* GetTarget() const;
    
};

