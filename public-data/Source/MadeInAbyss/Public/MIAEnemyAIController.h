#pragma once
#include "CoreMinimal.h"
// Vector is supplied by CoreMinimal.h
#include "MIAAIControllerBase.h"
#include "MIAEnemyAIController.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API AMIAEnemyAIController : public AMIAAIControllerBase {
    GENERATED_BODY()
public:
    AMIAEnemyAIController(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    void SetTerritoryLocation(const FVector Location);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool PlayerIsInsideTerritory() const;
    
    UFUNCTION(BlueprintCallable)
    bool NearCheckFromVector(float Length, bool bPlayerOnly, const TArray<FVector> Vectors);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsTerritoryInside(const FVector Target, float Offset) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetTerritoryRadius() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FVector GetTerritoryLocation() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetTerritoryHeight() const;

private:
    FVector TerritoryCenter = FVector::ZeroVector;
    float TerritoryRadius = 0.f;
    float TerritoryHeight = 0.f;

public:
    void SetTerritoryExtent(float Radius, float Height) { TerritoryRadius = Radius; TerritoryHeight = Height; }
};

