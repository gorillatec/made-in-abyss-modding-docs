#include "LibUtilities.h"
#include "Templates/SubclassOf.h"
#include "Engine/Engine.h"
#include "Engine/World.h"
#include "EngineUtils.h"
#include "MIACharacterBase.h"
#include "Kismet/GameplayStatics.h"
#include "InputCoreTypes.h"
#include "GameplayTagContainer.h"
#include "MIADamageType_Normal.h"
#include "MIADamageType_BluePoison.h"
#include "MIADamageType_RedPoison.h"
#include "MIADamageType_TamaPoison.h"
#include "MIADamageType_Numbness.h"
#include "MIADamageType_ArmInjury.h"
#include "MIADamageType_BluePoisonAndArmInjury.h"
#include "MIADamageType_RedPoisonAndArmInjury.h"
#include "MIADamageType_TamaPoisonAndArmInjury.h"
#include "MIADamageType_NumbnessAndArmInjury.h"
#include "MIADamageType_FootInjury.h"
#include "MIADamageType_BluePoisonAndFootInjury.h"
#include "MIADamageType_RedPoisonAndFootInjury.h"
#include "MIADamageType_TamaPoisonAndFootInjury.h"
#include "MIADamageType_NumbnessAndFootInjury.h"

ULibUtilities::ULibUtilities() {
}

void ULibUtilities::UnlockAchievement(const int32 ID) {
    AchievementRequests().Broadcast(FName(*FString::Printf(TEXT("Trophy%02d"), ID)), 100.f);
}

FGameplayTag ULibUtilities::StringToGameplayTag(const FString& TagString) {
    return FGameplayTag::RequestGameplayTag(FName(*TagString), true);
}

int32 ULibUtilities::StringTableToIndex(EMIAErrorCodeEnum& OutPin, const TArray<FString>& StringTable, const FString& Value) {
    const int32 Index = StringTable.IndexOfByKey(Value);
    OutPin = Index == INDEX_NONE ? EMIAErrorCodeEnum::Failed : EMIAErrorCodeEnum::Succsess;
    return Index;
}

TArray<uint8> ULibUtilities::SetBitArray(TArray<uint8>& BitArray, const int32 Index, const bool bFlag) {
    if (Index >= 0 && BitArray.IsValidIndex(Index >> 3)) {
        uint8& Byte = BitArray[Index >> 3];
        const uint8 Mask = static_cast<uint8>(1u << (Index & 7));
        if (bFlag) Byte |= Mask;
        else Byte &= ~Mask;
    }
    return BitArray;
}

FRotator ULibUtilities::RInterpToQuaternion(const FRotator& Current, const FRotator& Target, float deltaTime, float InterpSpeed) {
    return FMath::QInterpTo(Current.Quaternion(), Target.Quaternion(), deltaTime, InterpSpeed).Rotator();
}

void ULibUtilities::ResetCurveTableInterpMode(UObject* Object, const TEnumAsByte<ERichCurveInterpMode> InterpMode) {
}

int32 ULibUtilities::MakeBitMaskByShift(const uint8 Shift) {
    const uint32 Bit = FMath::Min<uint32>(Shift, 31u);
    return static_cast<int32>(1u << Bit);
}

bool ULibUtilities::IsPCPlatform() {
    const FString Platform = UGameplayStatics::GetPlatformName();
    return Platform != TEXT("PS4") && Platform != TEXT("Switch");
}

bool ULibUtilities::IsHiddenEd(const AActor* Actor) {
    return false;
}

bool ULibUtilities::IsGamepadBackKey(const FKey InKey) {
    return !InKey.IsGamepadKey() || InKey == EKeys::Virtual_Back;
}

bool ULibUtilities::IsGamepadAcceptKey(const FKey InKey) {
    return !InKey.IsGamepadKey() || InKey == EKeys::Virtual_Accept;
}

int32 ULibUtilities::IntTableToIndex(EMIAErrorCodeEnum& OutPin, const TArray<int32>& ValueTable, const int32 Value) {
    const int32 Index = ValueTable.IndexOfByKey(Value);
    OutPin = Index == INDEX_NONE ? EMIAErrorCodeEnum::Failed : EMIAErrorCodeEnum::Succsess;
    return Index;
}

FText ULibUtilities::GetFixedMessage(const FString& InKey) {
    return FText::FromStringTable(TEXT("/Game/MadeInAbyss/UI/Text/ST_FixedMessage.ST_FixedMessage"), InKey);
}

TSubclassOf<UMIADamageTypeBase> ULibUtilities::GetDamageType(int32 FractureSite, int32 AbnormalState) {
    UClass* const Classes[] = {
        UMIADamageType_Normal::StaticClass(),
        UMIADamageType_BluePoison::StaticClass(),
        UMIADamageType_RedPoison::StaticClass(),
        UMIADamageType_TamaPoison::StaticClass(),
        UMIADamageType_Numbness::StaticClass(),
        UMIADamageType_ArmInjury::StaticClass(),
        UMIADamageType_BluePoisonAndArmInjury::StaticClass(),
        UMIADamageType_RedPoisonAndArmInjury::StaticClass(),
        UMIADamageType_TamaPoisonAndArmInjury::StaticClass(),
        UMIADamageType_NumbnessAndArmInjury::StaticClass(),
        UMIADamageType_FootInjury::StaticClass(),
        UMIADamageType_BluePoisonAndFootInjury::StaticClass(),
        UMIADamageType_RedPoisonAndFootInjury::StaticClass(),
        UMIADamageType_TamaPoisonAndFootInjury::StaticClass(),
        UMIADamageType_NumbnessAndFootInjury::StaticClass()
    };
    const uint32 Index = static_cast<uint32>(FractureSite) * 5u + static_cast<uint32>(AbnormalState);
    return Classes[Index < UE_ARRAY_COUNT(Classes) ? Index : 0];
}

void ULibUtilities::GetAllActorsOfGameplayTags(const UObject* WorldContext, const TSubclassOf<AActor> ActorClass, const FGameplayTagContainer TagContainer, const bool bJudgeHide, TArray<AActor*>& OutActors) {
    OutActors.Reset();
    if (!GEngine || !ActorClass) {
        return;
    }
    UWorld* World = GEngine->GetWorldFromContextObject(WorldContext, EGetWorldErrorMode::ReturnNull);
    if (!World) {
        return;
    }
    for (TActorIterator<AActor> It(World, ActorClass); It; ++It) {
        AMIACharacterBase* Character = Cast<AMIACharacterBase>(*It);
        if (IsValid(Character) && !Character->GetIsDead() &&
            !(bJudgeHide && Character->bIsHided) && Character->HasAnyMatchingGameplayTags(TagContainer)) {
            OutActors.Add(Character);
        }
    }
}

bool ULibUtilities::CheckBitMask(const int32 Value, const int32 Index) {
    // The Win64 game uses a 32-bit bit test, so the index wraps modulo 32.
    const uint32 BitIndex = static_cast<uint32>(Index) & 31u;
    return (static_cast<uint32>(Value) & (1u << BitIndex)) != 0u;
}

bool ULibUtilities::CheckBitArray(const TArray<uint8>& BitArray, const int32 Index) {
    if (Index < 0 || !BitArray.IsValidIndex(Index >> 3)) return false;
    return (BitArray[Index >> 3] & (1u << (Index & 7))) != 0;
}

int32 ULibUtilities::Atoi(FText Text) {
    return FCString::Atoi(*Text.ToString());
}

void ULibUtilities::ActorIsAlive(EMIAErrorCodeEnum& OutPin, const AActor* Actor) {
    const auto* Character = Cast<AMIACharacterBase>(Actor);
    OutPin = IsValid(Character) && !Character->GetIsDead() && !Character->bIsHided
        ? EMIAErrorCodeEnum::Succsess : EMIAErrorCodeEnum::Failed;
}

bool ULibUtilities::ActorHasTags(const AActor* Actor, const TArray<FName> Tags) {
    if (!Actor) return false;
    for (FName Tag : Tags) {
        if (Actor->ActorHasTag(Tag)) return true;
    }
    return false;
}

ULibUtilities::FOnAchievementRequested& ULibUtilities::AchievementRequests() {
    static FOnAchievementRequested Event;
    return Event;
}
