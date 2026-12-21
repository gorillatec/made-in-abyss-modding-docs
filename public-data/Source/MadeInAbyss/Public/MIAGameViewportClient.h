#pragma once
#include "CoreMinimal.h"
#include "Engine/GameViewportClient.h"
#include "MIAEndedFadeDelegateDelegate.h"
#include "MIAGameViewportClient.generated.h"

UCLASS(Blueprintable, NonTransient)
class MADEINABYSS_API UMIAGameViewportClient : public UGameViewportClient {
    GENERATED_BODY()
public:
    UMIAGameViewportClient();

public:
    void StartFade(float TargetAlpha, float Seconds);
    bool HasFinishedFade() const { return FadeDuration <= FadeElapsed; }
    float GetFadeAlpha() const { return FadeAlpha; }
    virtual void Tick(float DeltaSeconds) override;

private:
    float FadeStart = 0.f;
    float FadeTarget = 0.f;
    float FadeAlpha = 0.f;
    float FadeElapsed = 0.f;
    float FadeDuration = 0.f;

private:
    bool bWhiteFade = false;
    bool bPendingFadeEvent = false;
    FMIAEndedFadeDelegate FadeEvent;

public:
    void InitializeFade(bool bWhite);
    void FadeToColor(bool bWhite, float Seconds);
    bool IsWhiteFade() const { return bWhiteFade; }
    void BindFadeEvent(const FMIAEndedFadeDelegate& Event) { if (Event.IsBound()) FadeEvent = Event; }
};

