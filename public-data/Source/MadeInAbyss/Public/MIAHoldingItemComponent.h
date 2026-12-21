#pragma once
#include "CoreMinimal.h"
#include "Components/SceneComponent.h"
#include "MIAHoldingItemComponent.generated.h"

class AMIAHoldingItemBase;
class UMIAHoldingItemManagerComponent;

UCLASS(Blueprintable, ClassGroup=Custom, meta=(BlueprintSpawnableComponent))
class MADEINABYSS_API UMIAHoldingItemComponent : public USceneComponent {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<AMIAHoldingItemBase*> EquippedItems;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<AMIAHoldingItemBase*> KeepEquippedItems;
    
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UMIAHoldingItemManagerComponent* RefManager;
    
public:
    UMIAHoldingItemComponent(const FObjectInitializer& ObjectInitializer);

};

