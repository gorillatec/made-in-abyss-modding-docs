#include "LibFade.h"
#include "Engine/Engine.h"
#include "Engine/World.h"
#include "MIAGameViewportClient.h"


namespace {
UMIAGameViewportClient* FadeViewport(const UObject* Context) {
    UWorld* World = GEngine ? GEngine->GetWorldFromContextObject(Context, EGetWorldErrorMode::ReturnNull) : nullptr;
    return World ? Cast<UMIAGameViewportClient>(World->GetGameViewport()) : nullptr;
}
}

ULibFade::ULibFade() {
}

void ULibFade::SetWhiteOut(const UObject* WorldContextObject, const float Seconds) {
    if (auto* Viewport = FadeViewport(WorldContextObject)) Viewport->FadeToColor(true, Seconds);
}

void ULibFade::SetFadeIn(const UObject* WorldContextObject, const float Seconds) {
    if (auto* Viewport = FadeViewport(WorldContextObject)) Viewport->StartFade(0.f, Seconds);
}

void ULibFade::SetBlackOut(const UObject* WorldContextObject, const float Seconds) {
    if (auto* Viewport = FadeViewport(WorldContextObject)) Viewport->StartFade(1.f, Seconds);
}

bool ULibFade::IsWhiteOut(const UObject* WorldContextObject) {
    const auto* Viewport = FadeViewport(WorldContextObject);
    return Viewport && Viewport->IsWhiteFade() && Viewport->GetFadeAlpha() >= 1.f;
}

bool ULibFade::IsFadeOut(const UObject* WorldContextObject) {
    const auto* Viewport = FadeViewport(WorldContextObject);
    return Viewport && Viewport->GetFadeAlpha() >= 1.f;
}

bool ULibFade::IsFaded(const UObject* WorldContextObject) {
    const auto* Viewport = FadeViewport(WorldContextObject);
    return !Viewport || Viewport->HasFinishedFade();
}

bool ULibFade::IsBlackOut(const UObject* WorldContextObject) {
    const auto* Viewport = FadeViewport(WorldContextObject);
    return Viewport && !Viewport->IsWhiteFade() && Viewport->GetFadeAlpha() >= 1.f;
}

void ULibFade::InitFade_WhiteOut(const UObject* WorldContextObject) {
    if (auto* Viewport = FadeViewport(WorldContextObject)) Viewport->InitializeFade(true);
}

void ULibFade::InitFade_BlackOut(const UObject* WorldContextObject) {
    if (auto* Viewport = FadeViewport(WorldContextObject)) Viewport->InitializeFade(false);
}

void ULibFade::BindEndedFadeEvent(const UObject* WorldContextObject, FMIAEndedFadeDelegate Event) {
    if (auto* Viewport = FadeViewport(WorldContextObject)) Viewport->BindFadeEvent(Event);
}


