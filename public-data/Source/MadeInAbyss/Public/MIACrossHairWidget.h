#pragma once
#include "CoreMinimal.h"
// LinearColor is supplied by CoreMinimal.h
#include "PauseUserWidget.h"
#include "MIACrossHairWidget.generated.h"

class UImage;

UCLASS(Blueprintable, EditInlineNew)
class MADEINABYSS_API UMIACrossHairWidget : public UPauseUserWidget {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FLinearColor PredictHitColor;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FLinearColor NormalColor;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
    UImage* RefArrowTop;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
    UImage* RefArrowBottom;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
    UImage* RefArrowLeft;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
    UImage* RefArrowRight;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
    TArray<UImage*> RefMiscParts;
    
    UMIACrossHairWidget();

    UFUNCTION(BlueprintCallable)
    void SetSpreadDecreaseSpeed(float Speed);
    
    UFUNCTION(BlueprintCallable)
    void SetPredictHitFlag(bool bHit);
    
    UFUNCTION(BlueprintCallable)
    void PauseDecreaseSpread(bool bPause);
    
    UFUNCTION(BlueprintCallable)
    void OnTick(float deltaTime);
    
    UFUNCTION(BlueprintCallable)
    void InitParam(float maxSpreadUnit, float decSpreadTime, float decSpreadSpeed);
    
    UFUNCTION(BlueprintCallable)
    void Init(UImage* arrowTop, UImage* arrowBottom, UImage* arrowLeft, UImage* arrowRight, TArray<UImage*> miscParts);
    
    UFUNCTION(BlueprintCallable)
    void IncreaseSpread(float Amount);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetSpreadRate() const;

private:
    float MaxSpread = 0.f;
    float SpreadDuration = 0.f;
    float DecreaseSpeed = 1.f;
    float Spread = 0.f;
    float DecreaseFrom = 0.f;
    float DecreaseTime = 0.f;
    float DecreaseElapsed = 0.f;
    bool bPredictHit = false;
    bool bSpreadPaused = false;
    bool bDecreasing = false;
};

