#include "MIAVoicePlayActor.h"
#include "USoundVowelComponent.h"

AMIAVoicePlayActor::AMIAVoicePlayActor(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->SoundVowelComponent = CreateDefaultSubobject<UUSoundVowelComponent>(TEXT("USoundVowelComponent"));
}

bool AMIAVoicePlayActor::Stop() {
    return SoundVowelComponent && SoundVowelComponent->StopVowel(true);
}

bool AMIAVoicePlayActor::Play(const int32 ID) {
    return SoundVowelComponent && SoundVowelComponent->PlayVowel(ID, true, 1.f, -1);
}

bool AMIAVoicePlayActor::IsPlay() const {
    return SoundVowelComponent && SoundVowelComponent->IsPlay();
}


