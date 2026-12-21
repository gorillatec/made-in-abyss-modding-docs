#pragma once
#include "CoreMinimal.h"
#include "MIAEndedMovieDelegateDelegate.h"
#include "PauseUserWidget.h"
#include "MovieWidget.generated.h"

class UMediaPlayer;
class UMediaSource;

UCLASS(Blueprintable, EditInlineNew)
class MADEINABYSS_API UMovieWidget : public UPauseUserWidget {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintAssignable, BlueprintCallable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAEndedMovieDelegate OnEndedMovie;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMediaPlayer* MediaPlayer;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMediaSource* MediaSource;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bIsSkip;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float SkipWait;
    
    UMovieWidget();

};

