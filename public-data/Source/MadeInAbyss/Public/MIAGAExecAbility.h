#pragma once
#include "CoreMinimal.h"
#include "Kismet/BlueprintAsyncActionBase.h"
#include "GameplayTagContainer.h"
#include "GameplayTagContainer.h"
#include "MIAExecAbilityArgument.h"
#include "MIAGAExecAbilityDelegateDelegate.h"
#include "Templates/SubclassOf.h"
#include "MIAGAExecAbility.generated.h"

class AActor;
class UGameplayAbility;
class UMIAGAExecAbility;
class UMIAGA_CharacterBase;
class UObject;

UCLASS(Blueprintable)
class UMIAGAExecAbility : public UBlueprintAsyncActionBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAGAExecAbilityDelegate OnReceivedTagsNotifyDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAGAExecAbilityDelegate Completed;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAGAExecAbilityDelegate Interrupted;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAGAExecAbilityDelegate Failed;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    TSubclassOf<UMIAGA_CharacterBase> abilityClass;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
    TWeakObjectPtr<AActor> RefExecutor;
    
    UMIAGAExecAbility();

    UFUNCTION(BlueprintCallable)
    void OnReceivedTagsNotify(const FGameplayTagContainer& inTags);
    
    UFUNCTION(BlueprintCallable)
    void OnInterrupted();
    
    UFUNCTION(BlueprintCallable)
    void OnEnded(UGameplayAbility* Ability);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
    static UMIAGAExecAbility* ExecAbilityWithArgument(UObject* WorldContextObject, AActor* executor, TSubclassOf<UGameplayAbility> execAbilityClass, FMIAExecAbilityArgument args);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
    static UMIAGAExecAbility* ExecAbility(UObject* WorldContextObject, AActor* executor, TSubclassOf<UGameplayAbility> execAbilityClass, FGameplayTag NotifyTag);

private:
    FGameplayTag NotifyTagForExecution;
    FMIAExecAbilityArgument ExecutionArguments;
};

