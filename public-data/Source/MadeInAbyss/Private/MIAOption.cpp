#include "MIAOption.h"

FMIAOption::FMIAOption() {
    this->Resolution = FVector2D::ZeroVector;
    this->GammaValue = 0;
    this->DisplayLanguage = 0;
    this->VoiceLanguage = 0;
    this->ConfirmEventSkip = false;
    this->MessageSpeed = 0;
    this->ShowCompass = false;
    this->ShowLog = false;
    this->Difficulty = false;
    this->MiniMapFixed = false;
    this->CameraYAxisInverted = false;
    this->CameraXAxisInverted = false;
    this->CameraYAxisSensitivity = 0;
    this->CameraXAxisSensitivity = 0;
    this->Vibration = false;
    this->MasterVolume = 0;
    this->BgmVolume = 0;
    this->VoiceVolume = 0;
    this->SeVolume = 0;
    this->EnvironmentVolume = 0;
    this->ScreenMode = 0;
    this->VerticalSync = 0;
    this->ViewDistanceQuality = 0;
    this->AntiAliasingQuality = 0;
    this->PostProcessingQuality = 0;
    this->ShadowQuality = 0;
    this->TextureQuality = 0;
    this->VisualEffectQuality = 0;
    this->FoliageQuality = 0;
    this->ShadingQuality = 0;
    this->MouseSensitivity = 0;
    this->HelpGuide = 0;
}

