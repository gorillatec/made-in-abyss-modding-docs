#pragma once
#include "CoreMinimal.h"
#include "GameFramework/GameModeBase.h"
#include "ESupporterVoiceKind.h"
#include "MIAGameModePartyInOutDelegateDelegate.h"
#include "MIAGameModeBase.generated.h"

class AActor;
class AMIACharacterBase;
class UMIABattleCalcSettings;
class UMIAGimmickManagerComponent;
class UMIASignificanceManagerComponent;
class UMIAWeatherManagerComponent;

UCLASS(Blueprintable, NonTransient)
class MADEINABYSS_API AMIAGameModeBase : public AGameModeBase {
    GENERATED_BODY()
public:
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UMIASignificanceManagerComponent* SignificanceManager;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UMIAGimmickManagerComponent* GimmickManager;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UMIAWeatherManagerComponent* WeatherManager;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<AMIACharacterBase*> Party;
    
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIABattleCalcSettings* BattleCalcSettings;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAGameModePartyInOutDelegate OnAddPartyDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAGameModePartyInOutDelegate OnDeletePartyDelegate;
    
    AMIAGameModeBase(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    void StopPartyVoice();
    
    UFUNCTION(BlueprintCallable)
    void PlayReactionVoice(const ESupporterVoiceKind Kind, const float Delay);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetUnconditionalParty(TArray<AMIACharacterBase*>& Actors) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    AMIACharacterBase* GetPartyMember(int32 CharaID) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetParty(bool bPlayerOnly, TArray<AMIACharacterBase*>& Actors) const;
    
    UFUNCTION(BlueprintCallable)
    AActor* GetDefaultPlayerStart(AActor* StartActor);
    
    UFUNCTION(BlueprintCallable)
    void DeletePartyFromID(int32 ID);
    
    UFUNCTION(BlueprintCallable)
    void AddParty(int32 Index, AMIACharacterBase* Actor);
    
};

