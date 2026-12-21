#pragma once
#include "CoreMinimal.h"
#include "GameFramework/Actor.h"
#include "MIAEventTalkableActor.generated.h"

UCLASS(Blueprintable)
class MADEINABYSS_API AMIAEventTalkableActor : public AActor {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 UUID;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bIsHided;
    
    AMIAEventTalkableActor(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void SetHide(bool bHide);
    
};

