#include "UCelCharaComponent.h"

UUCelCharaComponent::UUCelCharaComponent(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->Alpha = 1.00f;
    this->UseCharaLight = false;
    this->UseCharaLightDir = true;
    this->UseCharaLightColor = true;
    this->UseCameraFade = false;
    this->CameraFadeLength = 100.00f;
    this->UseLineTraceShadow = true;
    this->UseEnvLight = true;
    this->UseShadowFade = true;
    this->UseParentParam = false;
    this->DisableLightHeightScale = false;
    this->UseAnimCurve = false;
    this->UseSphereNormal = false;
    this->UseSendTreeAlpha = false;
    this->UseMultiShadow = false;
    this->MultiShadowNum = 1;
    this->MultiShadowPow = 10.00f;
}

void UUCelCharaComponent::FadeReset() {
}


