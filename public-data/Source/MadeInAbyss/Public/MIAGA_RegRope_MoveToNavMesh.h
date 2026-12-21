#pragma once
#include "CoreMinimal.h"
#include "MIAGA_AISupporterBase.h"
#include "MIAGA_RegRope_MoveToNavMesh.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGA_RegRope_MoveToNavMesh : public UMIAGA_AISupporterBase {
    GENERATED_BODY()
public:
    UMIAGA_RegRope_MoveToNavMesh();

protected:
    UFUNCTION(BlueprintCallable)
    void PhaseMoveTo_OnFinished();
    
    UFUNCTION(BlueprintCallable)
    void PhaseMoveTo_OnFailed();
    
    UFUNCTION(BlueprintCallable)
    void PhaseMoveTo_OnAlmostArrived();
    
};

