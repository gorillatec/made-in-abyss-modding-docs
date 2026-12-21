#pragma once
#include "CoreMinimal.h"
#include "WidgetKeyState.generated.h"

USTRUCT(BlueprintType)
struct MADEINABYSS_API FWidgetKeyState {
    GENERATED_BODY()
public:
    FWidgetKeyState();

public:
    // Runtime input sample carried by widget calls. Time is measured on the world's real-time clock.
    bool bEnabled = false;
    bool bRepeated = false;
    float StartTime = 0.f;
    uint8 RepeatCount = 0;
};

