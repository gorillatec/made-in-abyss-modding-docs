#pragma once
#include "CoreMinimal.h"
#include "CableComponent.h"
// Vector is supplied by CoreMinimal.h
// Vector2D is supplied by CoreMinimal.h
#include "MIACableComponent.generated.h"

UCLASS(Blueprintable, EditInlineNew, ClassGroup=Custom, meta=(BlueprintSpawnableComponent))
class MADEINABYSS_API UMIACableComponent : public UCableComponent {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float CableDamping;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FVector2D UVOffset;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bHangActor;
    
    UMIACableComponent(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    void InitPosition(const FVector& StartPos, const FVector& EndPos);
    
    UFUNCTION(BlueprintCallable)
    void AttractCable(const FVector& Loc);
    
};

