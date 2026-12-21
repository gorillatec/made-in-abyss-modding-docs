#include "UCelSceneActor.h"

AUCelSceneActor::AUCelSceneActor(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->GlobalLightScale = 1.00f;
    this->UseUserLight = false;
    this->ShadowFadeSpeed = 0.10f;
    this->UseCameraFade = false;
    this->CameraFadeSpeed = 0.20f;
    this->CalcShadowRayLength = 2000.00f;
    this->DisableLightHeightScale = false;
    this->UCelVisibilityCnl = 31;
    this->UCelSceneLightCnl = 30;
    this->UseAnimCurve = true;
    this->UseSphereNormal = true;
    this->DrawDebugLineTrace = false;
    this->DrawEnvLight = false;
    this->ShowDebugShadowRay = false;
    this->DebugDrawAnimCurve = false;
    this->DebugDrawSphNorm = false;
}

void AUCelSceneActor::ResetFade() {
}

void AUCelSceneActor::ExecTick() {
}


