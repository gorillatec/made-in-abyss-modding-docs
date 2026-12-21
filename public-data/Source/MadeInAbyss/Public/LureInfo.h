#pragma once
#include "CoreMinimal.h"
#include "LureInfo.generated.h"

USTRUCT(BlueprintType)
struct FLureInfo {
    GENERATED_BODY()
public:
    MADEINABYSS_API FLureInfo();

public:
    bool bInvited = false;
    int32 HighestPriority = 0;
    int32 GroupId = 0;
    TMap<uint32, TWeakObjectPtr<class AMIAEnemyBase>> InvitedEnemies;
};

