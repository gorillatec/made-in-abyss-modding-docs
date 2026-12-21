#pragma once
#include "CoreMinimal.h"
#include "GameFramework/SaveGame.h"
#include "MIAOption.h"
#include "MIAInputMapping.h"
#include "MIASystemSaveGame.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API UMIASystemSaveGame : public USaveGame {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 SavedSystemVersion;
    
    UMIASystemSaveGame();

public:
    UPROPERTY()
    FMIAOption Option;
    UPROPERTY()
    FMIAInputMapping InputMapping;
    UPROPERTY()
    TArray<uint8> MergedTutorialFlags;
    UPROPERTY()
    bool bClearedHello;
    UPROPERTY()
    bool bReleasedDeep;
};

