#pragma once
#include "CoreMinimal.h"
// Vector is supplied by CoreMinimal.h
#include "Components/MeshComponent.h"
#include "EMIARopeAttachType.h"
#include "MIARopeComponent.generated.h"

class AActor;
class ACharacter;
class UCapsuleComponent;
class USceneComponent;

UCLASS(Blueprintable, ClassGroup=Custom, meta=(BlueprintSpawnableComponent))
class MADEINABYSS_API UMIARopeComponent : public UMeshComponent {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float ropeLength;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float RopeWidth;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 NumSegments;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 NumSubsteps;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float TileMaterial;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 SolverIterations;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UCapsuleComponent* AnchorCapsule;
    
    UMIARopeComponent(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    void SetTetherPosition(float belayTetherLength, float leftHandTetherLength);
    
    UFUNCTION(BlueprintCallable)
    void SetAttachComponent(USceneComponent* comp, FName belaySocketName, FName leftHandSocketName);
    
    UFUNCTION(BlueprintCallable)
    void SetAttachAnchorCharacter(ACharacter* chara);
    
    UFUNCTION(BlueprintCallable)
    void SetAttachAnchorActor(AActor* Actor);
    
    UFUNCTION(BlueprintCallable)
    void SetAttachActor(AActor* Actor, FName ComponentProperty, FName belaySocketName, FName leftHandSocketName);
    
    UFUNCTION(BlueprintCallable)
    void SetAnchorPosition(float toAnchorLength);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FVector GetTetherLocation(const EMIARopeAttachType Type) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetTetherIndex(const EMIARopeAttachType Type) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FVector GetStartLocation() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    USceneComponent* GetAttachedComponent() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    AActor* GetAttachedAnchorActor() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    AActor* GetAttachedActor() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FVector GetAttachComponentLocation(const EMIARopeAttachType Type) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FVector GetAnchorLocation() const;
    
};

