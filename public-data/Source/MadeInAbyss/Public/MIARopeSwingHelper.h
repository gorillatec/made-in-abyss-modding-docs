#pragma once
#include "CoreMinimal.h"
// Vector is supplied by CoreMinimal.h
#include "GameFramework/Actor.h"
#include "MIARopeSwingHelper.generated.h"

class UCapsuleComponent;
class UPhysicsConstraintComponent;
class USceneComponent;
class USphereComponent;

UCLASS(Blueprintable)
class MADEINABYSS_API AMIARopeSwingHelper : public AActor {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    USceneComponent* SceneComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    USphereComponent* SphereComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UCapsuleComponent* CapsuleComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UPhysicsConstraintComponent* ConstraintComponent;
    
    AMIARopeSwingHelper(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    void SetCapsuleWorldLocation(FVector NewLocation);
    
    UFUNCTION(BlueprintCallable)
    void AddCapsuleWorldOffset(FVector Offset);
    
};

