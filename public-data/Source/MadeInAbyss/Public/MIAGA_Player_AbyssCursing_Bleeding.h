#pragma once
#include "CoreMinimal.h"
// Vector is supplied by CoreMinimal.h
#include "Kismet/KismetMathLibrary.h"
#include "MIAGA_PlayerBase.h"
#include "MIAGA_Player_AbyssCursing_Bleeding.generated.h"

class UMaterialInstance;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGA_Player_AbyssCursing_Bleeding : public UMIAGA_PlayerBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float BloodDecalSpawnDelayRandomMin;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float BloodDecalSpawnDelayRandomMax;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FVector BloodDecalSize;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float StartScale;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float SpreadTime;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TEnumAsByte<EEasingFunc::Type> EasingFunc;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<UMaterialInstance*> Level5BloodDecalMaterials;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<UMaterialInstance*> Level4BloodDecalMaterials;
    
    UMIAGA_Player_AbyssCursing_Bleeding();

private:
    UFUNCTION(BlueprintCallable)
    void OnTick(float deltaTime);
    
};

