#pragma once
#include "CoreMinimal.h"
#include "EventPictureWidgetDelegateDelegate.h"
#include "PauseUserWidget.h"
#include "MIAEventPictureWidget.generated.h"

UCLASS(Blueprintable, EditInlineNew)
class MADEINABYSS_API UMIAEventPictureWidget : public UPauseUserWidget {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintAssignable, BlueprintCallable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FEventPictureWidgetDelegate OnLoadedPicture;
    
    UPROPERTY(BlueprintAssignable, BlueprintCallable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FEventPictureWidgetDelegate OnEndedAnimation;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 PictureId;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bIsHided;
    
    UMIAEventPictureWidget();

    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool PlayAnime(const int32 AnimeId, const float PlaySpeed);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void LoadImage(const int32 ID);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool HideImage(const bool bFlag);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool FixedShowImage();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool AnimeInOut(const bool bFlag, const float PlaySpeed);
    
};

