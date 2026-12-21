#pragma once
#include "CoreMinimal.h"
// Rotator is supplied by CoreMinimal.h
#include "Components/ActorComponent.h"
#include "EFootIKPartsType.h"
#include "FootIKDesc.h"
#include "FootIKPlacement.h"
#include "FootIKComponent.generated.h"

UCLASS(Blueprintable, ClassGroup=Custom, meta=(BlueprintSpawnableComponent))
class MADEINABYSS_API UFootIKComponent : public UActorComponent {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FFootIKPlacement> Placements;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float HipOffset;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float CapsuleHalfHeight;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FFootIKDesc Desc;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bEnableSystem;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 EnableUpdateIKCount;
    
    UFootIKComponent(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    void UpdateHipOffset(const float TargetPos, const float deltaTime);
    
    UFUNCTION(BlueprintCallable)
    void UpdateFootRotation(const EFootIKPartsType PartsType, const FRotator& TargetRotation, const float deltaTime);
    
    UFUNCTION(BlueprintCallable)
    void UpdateFootOffset(const EFootIKPartsType PartsType, const float TargetPos, const float deltaTime);
    
    UFUNCTION(BlueprintCallable)
    void UpdateCapsuleHalfHeight(const float InHipOffset, const bool bReset, const float deltaTime);
    
    UFUNCTION(BlueprintCallable)
    void ResetVariables(const float deltaTime);
    
    UFUNCTION(BlueprintCallable)
    void ResetEnableUpdateIKCount();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetPlacementNum() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FFootIKPlacement GetPlacement(const EFootIKPartsType PartsType) const;
    
    UFUNCTION(BlueprintCallable)
    void EnableUpdateIK(bool bEnable);
    
    UFUNCTION(BlueprintCallable)
    void DisableUpdateIK(bool bDisable);
    
};

