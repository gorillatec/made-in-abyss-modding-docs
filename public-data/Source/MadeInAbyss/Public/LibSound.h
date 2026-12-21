#pragma once
#include "CoreMinimal.h"
#include "Kismet/BlueprintFunctionLibrary.h"
#include "EActionSeKind.h"
#include "ESupporterVoiceKind.h"
#include "ESystemSeKind.h"
#include "LibSound.generated.h"

class AActor;
class UAudioComponent;
class UObject;

UCLASS(Blueprintable)
class MADEINABYSS_API ULibSound : public UBlueprintFunctionLibrary {
    GENERATED_BODY()
public:
    ULibSound();

    UFUNCTION(BlueprintCallable)
    static void StopBgm(const float FadeSpeed, const int32 Handle);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContext"))
    static void StopActionVoice(const UObject* WorldContext);
    
    UFUNCTION(BlueprintCallable)
    static UAudioComponent* PlaySystemSe(ESystemSeKind Kind);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContext"))
    static void PlayReactionVoice(const UObject* WorldContext, const ESupporterVoiceKind Kind, const float Delay);
    
    UFUNCTION(BlueprintCallable)
    static int32 PlayBgm(const int32 BgmNo, const float Volume, const float FadeSpeed);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContext"))
    static UAudioComponent* PlayActionVoice(const UObject* WorldContext, const int32 VoiceNo);
    
    UFUNCTION(BlueprintCallable)
    static void PlayActionSe(AActor* Actor, EActionSeKind Kind, int32 WeaponType);
    
};

