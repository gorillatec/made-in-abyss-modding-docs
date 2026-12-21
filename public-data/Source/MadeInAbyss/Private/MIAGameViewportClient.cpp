#include "MIAGameViewportClient.h"

UMIAGameViewportClient::UMIAGameViewportClient() {
}

void UMIAGameViewportClient::StartFade(float TargetAlpha, float Seconds) {
    if (TargetAlpha == 1.f) bWhiteFade = false;
    bPendingFadeEvent = true;
    FadeStart = FadeAlpha;
    FadeTarget = TargetAlpha;
    if (FMath::Abs(Seconds) <= SMALL_NUMBER) {
        FadeDuration = 0.f;
        FadeAlpha = FadeTarget;
    } else {
        FadeElapsed = 0.f;
        FadeDuration = Seconds;
    }
}

void UMIAGameViewportClient::Tick(float DeltaSeconds) {
    Super::Tick(DeltaSeconds);
    // Advance the transition in the SDK without requiring the retail screen widget.
    if (!HasFinishedFade()) {
        FadeElapsed = FMath::Min(FadeElapsed + DeltaSeconds, FadeDuration);
        FadeAlpha = FadeStart + (FadeTarget - FadeStart) * (FadeElapsed / FadeDuration);
    }
    if (bPendingFadeEvent && HasFinishedFade()) {
        bPendingFadeEvent = false;
        FMIAEndedFadeDelegate Callback = FadeEvent;
        FadeEvent.Unbind();
        Callback.ExecuteIfBound();
    }
}

void UMIAGameViewportClient::InitializeFade(bool bWhite) {
    bWhiteFade = bWhite;
    FadeStart = FadeTarget = FadeAlpha = 1.f;
    FadeDuration = FadeElapsed = 0.f;
}

void UMIAGameViewportClient::FadeToColor(bool bWhite, float Seconds) {
    StartFade(1.f, Seconds);
    bWhiteFade = bWhite;
}
