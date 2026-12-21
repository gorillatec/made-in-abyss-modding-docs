#pragma once
#include "CoreMinimal.h"
#include "GameFramework/GameModeBase.h"
#include "USoundDebugDrawerGameModeBase.generated.h"

class UFont;

UCLASS(Blueprintable, NonTransient)
class USOUNDPLUGIN_API AUSoundDebugDrawerGameModeBase : public AGameModeBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    UFont* FontObject;
    
    AUSoundDebugDrawerGameModeBase(const FObjectInitializer& ObjectInitializer);

};

