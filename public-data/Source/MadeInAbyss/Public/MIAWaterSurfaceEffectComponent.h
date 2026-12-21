#pragma once
#include "CoreMinimal.h"
#include "Components/ActorComponent.h"
#include "Engine/EngineTypes.h"
#include "MIACharaComponentInterface.h"
#include "MIAGameplayTagsNotify.h"
#include "MIAWaterSurfaceInDelegateDelegate.h"
#include "MIAWaterSurfaceOutDelegateDelegate.h"
#include "MIAWaterSurfaceEffectComponent.generated.h"

class ACharacter;
class UMIAWaterSurfaceEffectDataSet;

UCLASS(Blueprintable, ClassGroup=Custom, meta=(BlueprintSpawnableComponent))
class MADEINABYSS_API UMIAWaterSurfaceEffectComponent : public UActorComponent, public IMIAGameplayTagsNotify, public IMIACharaComponentInterface {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIAWaterSurfaceEffectDataSet* EffectDataSet;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAWaterSurfaceInDelegate OnDeepWaterSurfaceInDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAWaterSurfaceOutDelegate OnDeepWaterSurfaceOutDelegate;
    
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TWeakObjectPtr<ACharacter> RefOwnerChara;
    
public:
    UMIAWaterSurfaceEffectComponent(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    void OnOwnerLanded(const FHitResult& Hit);
    
    UFUNCTION(BlueprintCallable)
    void OnOwnerJumped();
    

    // Fix for true pure virtual functions not being implemented
};

