#pragma once
#include "CoreMinimal.h"
// Rotator is supplied by CoreMinimal.h
#include "Kismet/BlueprintFunctionLibrary.h"
#include "Curves/RealCurve.h"
#include "GameplayTagContainer.h"
#include "GameplayTagContainer.h"
#include "InputCoreTypes.h"
#include "EMIAErrorCodeEnum.h"
#include "Templates/SubclassOf.h"
#include "LibUtilities.generated.h"

class AActor;
class UMIADamageTypeBase;
class UObject;

UCLASS(Blueprintable)
class MADEINABYSS_API ULibUtilities : public UBlueprintFunctionLibrary {
    GENERATED_BODY()
public:
    ULibUtilities();

    UFUNCTION(BlueprintCallable)
    static void UnlockAchievement(const int32 ID);
    
    UFUNCTION(BlueprintCallable)
    static FGameplayTag StringToGameplayTag(const FString& TagString);
    
    UFUNCTION(BlueprintCallable)
    static int32 StringTableToIndex(EMIAErrorCodeEnum& OutPin, const TArray<FString>& StringTable, const FString& Value);
    
    UFUNCTION(BlueprintCallable)
    static TArray<uint8> SetBitArray(UPARAM(Ref) TArray<uint8>& BitArray, const int32 Index, const bool bFlag);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static FRotator RInterpToQuaternion(const FRotator& Current, const FRotator& Target, float deltaTime, float InterpSpeed);
    
    UFUNCTION(BlueprintCallable)
    static void ResetCurveTableInterpMode(UObject* Object, const TEnumAsByte<ERichCurveInterpMode> InterpMode);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static int32 MakeBitMaskByShift(const uint8 Shift);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static bool IsPCPlatform();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static bool IsHiddenEd(const AActor* Actor);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static bool IsGamepadBackKey(const FKey InKey);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static bool IsGamepadAcceptKey(const FKey InKey);
    
    UFUNCTION(BlueprintCallable)
    static int32 IntTableToIndex(EMIAErrorCodeEnum& OutPin, const TArray<int32>& ValueTable, const int32 Value);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static FText GetFixedMessage(const FString& InKey);
    
    UFUNCTION(BlueprintCallable)
    static TSubclassOf<UMIADamageTypeBase> GetDamageType(int32 FractureSite, int32 AbnormalState);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContext"))
    static void GetAllActorsOfGameplayTags(const UObject* WorldContext, const TSubclassOf<AActor> ActorClass, const FGameplayTagContainer TagContainer, const bool bJudgeHide, TArray<AActor*>& OutActors);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static bool CheckBitMask(const int32 Value, const int32 Index);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static bool CheckBitArray(const TArray<uint8>& BitArray, const int32 Index);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    static int32 Atoi(FText Text);
    
    UFUNCTION(BlueprintCallable)
    static void ActorIsAlive(EMIAErrorCodeEnum& OutPin, const AActor* Actor);
    
    UFUNCTION(BlueprintCallable)
    static bool ActorHasTags(const AActor* Actor, const TArray<FName> Tags);

public:
    // Editor projects can subscribe without writing platform achievements.
    DECLARE_MULTICAST_DELEGATE_TwoParams(FOnAchievementRequested, FName, float);
    static FOnAchievementRequested& AchievementRequests();
};

