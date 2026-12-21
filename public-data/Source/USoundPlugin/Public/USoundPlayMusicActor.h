#pragma once
#include "CoreMinimal.h"
#include "GameFramework/Actor.h"
#include "USoundPlayMusicActor.generated.h"

UCLASS(Blueprintable)
class USOUNDPLUGIN_API AUSoundPlayMusicActor : public AActor {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 MusicId;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Volume;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Pitch;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float Pan;
    
    AUSoundPlayMusicActor(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    void StopMusic();
    
    UFUNCTION(BlueprintCallable)
    void SetMusicVol();
    
    UFUNCTION(BlueprintCallable)
    void SetMusicPitch();
    
    UFUNCTION(BlueprintCallable)
    void SetMusicPan();
    
    UFUNCTION(BlueprintCallable)
    void ResetMusicVol();
    
    UFUNCTION(BlueprintCallable)
    void ResetMusicPitch();
    
    UFUNCTION(BlueprintCallable)
    void ResetMusicPan();
    
    UFUNCTION(BlueprintCallable)
    void PlayMusic(int32 Index);
    
};

