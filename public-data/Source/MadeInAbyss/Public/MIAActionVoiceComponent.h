#pragma once
#include "CoreMinimal.h"
#include "Components/ActorComponent.h"
#include "ESupporterVoiceKind.h"
#include "MIAVoiceStackInfo.h"
#include "MIASupporterVoiceTable.h"
#include "MIAActionVoiceComponent.generated.h"

class UAudioComponent;
class USoundCue;

UCLASS(Blueprintable, ClassGroup=Custom, meta=(BlueprintSpawnableComponent))
class MADEINABYSS_API UMIAActionVoiceComponent : public UActorComponent {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 VoiceBank;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    USoundCue* VoiceSoundAsset;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<FMIAVoiceStackInfo> VoiceStack;
    
    UMIAActionVoiceComponent(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    void StopVoice();
    
    UFUNCTION(BlueprintCallable)
    UAudioComponent* PlayVoice2D(const uint8 VoiceNo);
    
    UFUNCTION(BlueprintCallable)
    UAudioComponent* PlayVoice(const uint8 VoiceNo, const uint8 Priority);
    
    UFUNCTION(BlueprintCallable)
    void PlayLotVoice(ESupporterVoiceKind Kind);
    
    UFUNCTION(BlueprintCallable)
    void Load();
    
private:
    UFUNCTION(BlueprintCallable)
    int32 GetSupportVoice(ESupporterVoiceKind Kind, uint8& LinkVoiceNo);

private:
    TWeakObjectPtr<UAudioComponent> Playing;
    uint8 CurrentPriority = 0;

public:
    TMap<ESupporterVoiceKind, TArray<uint8>> VoiceChoices;

private:
    friend class AMIAGameModeBase;
    TArray<uint8> UsedSupportVoiceNumbers;
    uint8 LastVoiceNumber = 0;

public:
    FMIASupporterVoiceTable SupporterVoiceTable;
    bool bSuppressVoicePlayback = false;
};

