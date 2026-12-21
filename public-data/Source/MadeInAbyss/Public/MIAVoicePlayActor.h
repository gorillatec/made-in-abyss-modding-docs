#pragma once
#include "CoreMinimal.h"
#include "GameFramework/Character.h"
#include "MIAVoicePlayActor.generated.h"

class UUSoundVowelComponent;

UCLASS(Blueprintable)
class MADEINABYSS_API AMIAVoicePlayActor : public ACharacter {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UUSoundVowelComponent* SoundVowelComponent;
    
    AMIAVoicePlayActor(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    bool Stop();
    
    UFUNCTION(BlueprintCallable)
    bool Play(const int32 ID);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsPlay() const;
    
};

