#pragma once
#include "CoreMinimal.h"
// Rotator is supplied by CoreMinimal.h
// Vector is supplied by CoreMinimal.h
#include "Components/ActorComponent.h"
#include "MIACliffStaggerBackEnterCliffEdgeDelegateDelegate.h"
#include "MIACliffStaggerBackVoidDelegateDelegate.h"
#include "MIACliffStaggerBackComponent.generated.h"

class UMIAClimbWallComponent;

UCLASS(Blueprintable, ClassGroup=Custom, meta=(BlueprintSpawnableComponent))
class MADEINABYSS_API UMIACliffStaggerBackComponent : public UActorComponent {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bCliffEdge;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bEnableStaggerBack;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIACliffStaggerBackEnterCliffEdgeDelegate OnEnterCliffEdgeDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIACliffStaggerBackVoidDelegate OnLeaveCliffEdgeDelegate;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float DetectCliffEdge_ForwardLength1;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float DetectCliffEdge_ForwardLength2;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float DetectCliffEdge_DownwardLength;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float ForwardMove_ForwardLength;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float ForwardMove_Radius;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float DetectWall_ForwardLength;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float DetectWall_DownwardLength;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float DetectWall_Radius;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FVector ForwardVectorUsedForCheck;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FRotator RotationUsedForCheck;
    
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UMIAClimbWallComponent* RefClimbWallComponent;
    
public:
    UMIACliffStaggerBackComponent(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool CheckFloor() const;

public:
    void SetPreviewResetOrigin(FVector Origin) { bHasResetOrigin = true; LastResetOrigin = Origin; }

private:
    bool bHasResetOrigin = false;
    FVector LastResetOrigin = FVector::ZeroVector;
};

