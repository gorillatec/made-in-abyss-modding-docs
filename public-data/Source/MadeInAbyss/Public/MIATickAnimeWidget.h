#pragma once
#include "CoreMinimal.h"
#include "EndedTickAnimeDelegateDelegate.h"
#include "PauseUserWidget.h"
#include "MIATickAnimeWidget.generated.h"

UCLASS(Blueprintable, EditInlineNew)
class MADEINABYSS_API UMIATickAnimeWidget : public UPauseUserWidget {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FEndedTickAnimeDelegate OnEndedTickAnime;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float CurrentValue;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float TargetValue;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float DifferenceValue;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Time;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float EndTime;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bIsAnimation;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float AnimationTime;
    
    UMIATickAnimeWidget();

    UFUNCTION(BlueprintCallable)
    void SetTickAnimation(const float InCurrent, const float InTarget);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool SetAnimeWidget(const float Value, const bool bEnded);
    
    UFUNCTION(BlueprintCallable)
    void SetAnimationTime(const float InTime);
    
    UFUNCTION(BlueprintCallable)
    void ResetTickAnimation();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool EndTickAnimation();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float CalcCurrentValue() const;
    
};

