#pragma once
#include "CoreMinimal.h"
#include "MIAGA_PlayerBase.h"
#include "MIAHoldingItemInfo.h"
#include "Templates/SubclassOf.h"
#include "MIAGA_Player_LockOn.generated.h"

class AActor;
class UUserWidget;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGA_Player_LockOn : public UMIAGA_PlayerBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    AActor* TargetActor;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float TargetSearchRange;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float TargetFOV;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<UUserWidget> TargetMarkerClass;
    
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UUserWidget* TargetMarker;
    
public:
    UMIAGA_Player_LockOn();

    UFUNCTION(BlueprintCallable)
    void RightTarget();
    
private:
    UFUNCTION(BlueprintCallable)
    void OnTick(float deltaTime);
    
protected:
    UFUNCTION(BlueprintCallable)
    void OnAttachedHoldingItem(const FMIAHoldingItemInfo& currentItemInfo, const FMIAHoldingItemInfo& prevItemInfo);
    
public:
    UFUNCTION(BlueprintCallable)
    void LeftTarget();
    
};

