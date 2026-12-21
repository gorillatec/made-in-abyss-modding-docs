#pragma once
#include "CoreMinimal.h"
#include "MIAHoldingItemWithAsyncLoadBase.h"
#include "MIAHoldingItem_HakenBase.generated.h"

class UChildActorComponent;
class UStaticMesh;

UCLASS(Blueprintable)
class MADEINABYSS_API AMIAHoldingItem_HakenBase : public AMIAHoldingItemWithAsyncLoadBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UChildActorComponent* HakenActorComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UStaticMesh* HoldHakenMesh;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UStaticMesh* InstallHakenMesh;
    
    AMIAHoldingItem_HakenBase(const FObjectInitializer& ObjectInitializer);

};

