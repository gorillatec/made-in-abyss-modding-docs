#pragma once
#include "CoreMinimal.h"
#include "PauseUserWidget.h"
#include "MIAHUDWidget.generated.h"

class UWidgetAnimation;

UCLASS(Blueprintable, EditInlineNew)
class MADEINABYSS_API UMIAHUDWidget : public UPauseUserWidget {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UWidgetAnimation* InOutRef;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bIsEndedInOutAnime;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bIsPlayOut;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bHidedPlate;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bDisplayLimit;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bRisingLoad;
    
    UMIAHUDWidget();

    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void ShowPlateOmitAnime(const bool bDisplay);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void ShowPlate(const bool bDisplay);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool SetRisingLoad(const bool bFlag);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool SetDisplayLimit(const bool bFlag);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsShowPlate() const;
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    bool ForceHideProcess();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void AnimeSkipIn();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void AnimeOut(const float DelayTime);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void AnimeIn(const float DelayTime);

private:
    bool bRestoreAfterLoad = false;
};

