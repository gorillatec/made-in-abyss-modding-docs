#pragma once
#include "CoreMinimal.h"
#include "Engine/LevelScriptActor.h"
#include "MIAGameoverLevelScriptBase.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API AMIAGameoverLevelScriptBase : public ALevelScriptActor {
    GENERATED_BODY()
public:
    AMIAGameoverLevelScriptBase(const FObjectInitializer& ObjectInitializer);

};

