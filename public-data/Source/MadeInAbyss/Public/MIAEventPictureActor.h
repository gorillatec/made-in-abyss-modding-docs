#pragma once
#include "CoreMinimal.h"
// Vector2D is supplied by CoreMinimal.h
#include "GameFramework/Actor.h"
#include "Components/WidgetComponent.h"
#include "MIAEventPictureActor.generated.h"

class UMIAEventPictureWidget;
class UMIAWidgetComponent;

UCLASS(Blueprintable)
class MADEINABYSS_API AMIAEventPictureActor : public AActor {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UMIAWidgetComponent* WidgetComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UMIAEventPictureWidget* PictureWidget;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 ID;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float PlaySpeed;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EWidgetSpace Space;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bIsLoading;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bIsBusy;
    
    AMIAEventPictureActor(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    bool SetRenderOffset(const FVector2D renderOffset, const bool bApplyingDPIScale);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool PlayAnime(const int32 AnimeId, const bool bSkip);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool Hide(const bool bFlag);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FVector2D GetRenderOffset() const;
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool AnimeInOut(const bool bFlag, const bool bSkip);
    
};

