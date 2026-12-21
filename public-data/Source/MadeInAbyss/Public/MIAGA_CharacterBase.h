#pragma once
#include "CoreMinimal.h"
// Rotator is supplied by CoreMinimal.h
// Vector is supplied by CoreMinimal.h
#include "Engine/EngineTypes.h"
#include "EMIACustomMovementMode.h"
#include "MIAExecAbilityArgument.h"
#include "MIAGAOnReceivedTagsNotifyDelegateDelegate.h"
#include "MIAGameplayAbility.h"
#include "MIAGameplayTagsNotify.h"
#include "MIAPadInterface.h"
#include "MIAGA_CharacterBase.generated.h"

class AMIACharacterBase;
class UArrowComponent;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGA_CharacterBase : public UMIAGameplayAbility, public IMIAPadInterface, public IMIAGameplayTagsNotify {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    AMIACharacterBase* RefCharacter;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bDisableFootIK;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAGAOnReceivedTagsNotifyDelegate OnReceivedTagsNotifyDelegate;
    
    UMIAGA_CharacterBase();

    UFUNCTION(BlueprintCallable)
    void StartSpecificationMovementMode(TEnumAsByte<EMovementMode> Mode, EMIACustomMovementMode customMode, bool bCheatFlying);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    void GetArrowLocationAndRotation(const UArrowComponent* ArrowComp, FVector& OutLocation, FRotator& OutRotation) const;
    
    UFUNCTION(BlueprintCallable)
    void EndSpecificationMovementMode(TEnumAsByte<EMovementMode> forceMode);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool BP_SetArgument(FMIAExecAbilityArgument args);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool BP_OnPreCommitAbility();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    bool BP_OnPostCommitAbility();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_FinalizeAbility();
    

    // Fix for true pure virtual functions not being implemented
};

