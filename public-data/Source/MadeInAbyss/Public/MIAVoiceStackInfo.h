#pragma once
#include "CoreMinimal.h"
#include "TimerManager.h"
#include "MIAVoiceStackInfo.generated.h"

USTRUCT(BlueprintType)
struct MADEINABYSS_API FMIAVoiceStackInfo {
    GENERATED_BODY()
public:
    FMIAVoiceStackInfo();

public:
    float Delay = 0.f;
    uint8 VoiceNo = 0;
    uint8 Priority = 0;
    uint8 LinkVoiceNo = 0;
    FTimerHandle PreviewTimer;
};

