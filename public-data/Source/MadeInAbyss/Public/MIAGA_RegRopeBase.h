#pragma once
#include "CoreMinimal.h"
#include "GameplayTagContainer.h"
#include "MIAGA_AISupporterBase.h"
#include "MIAGA_RegRopeBase.generated.h"

class AActor;
class AMIAPlayerBase;
class UArrowComponent;
class UMIARegRopeHelperComponent;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGA_RegRopeBase : public UMIAGA_AISupporterBase {
    GENERATED_BODY()
public:
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    AActor* RefGimmick;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
    UMIARegRopeHelperComponent* RefHelper;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    AMIAPlayerBase* RefPlayer;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, Transient, meta=(AllowPrivateAccess=true))
    UArrowComponent* RefHookPointArrow;
    
public:
    UMIAGA_RegRopeBase();

private:
    UFUNCTION(BlueprintCallable)
    void OnTick(float deltaTime);
    
public:
    UFUNCTION(BlueprintCallable)
    void OnStateStarted(FGameplayTagContainer Tags, FGameplayTagContainer addedTags);
    
    UFUNCTION(BlueprintCallable)
    void OnStateEnded(FGameplayTagContainer Tags, FGameplayTagContainer removedTags);
    
private:
    UFUNCTION(BlueprintCallable)
    void OnExpiredTime();
    
};

