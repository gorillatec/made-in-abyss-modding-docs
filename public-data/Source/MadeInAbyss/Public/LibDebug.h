#pragma once
#include "CoreMinimal.h"
// LinearColor is supplied by CoreMinimal.h
// Vector is supplied by CoreMinimal.h
#include "Kismet/BlueprintFunctionLibrary.h"
#include "ECharaStatusKind.h"
#include "EMIAErrorCodeEnum.h"
#include "MIAItem.h"
#include "MIAMenuItemInfo.h"
#include "LibDebug.generated.h"

class AActor;
class APawn;
class APlayerController;
class UNavigationPath;
class UObject;

UCLASS(Blueprintable)
class MADEINABYSS_API ULibDebug : public UBlueprintFunctionLibrary {
    GENERATED_BODY()
public:
    ULibDebug();

    UFUNCTION(BlueprintCallable)
    static void TArraySortByLabel(UPARAM(Ref) TArray<AActor*>& List);
    
    UFUNCTION(BlueprintCallable)
    static void SetVoiceLanguageForDebug(uint8 Value);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
    static void SetPlayerSubGauge(const UObject* WorldContextObject, const ECharaStatusKind InKind, const float Value);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
    static void SetPlayerSkillFlag(const UObject* WorldContextObject, const int32 ID, const bool bFlag, const bool bIsAbyss);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
    static void SetPlayerHp(const UObject* WorldContextObject, const int32 Value);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
    static void SetPlayerExplorerLevel(const UObject* WorldContextObject, const int32 Value, const bool bIsAbyss);
    
    UFUNCTION(BlueprintCallable)
    static void SetHelpGuideForDebug(uint8 Value);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
    static void SetExplorationPreset(const UObject* WorldContextObject, const int32 ID, const bool bIsAbyss);
    
    UFUNCTION(BlueprintCallable)
    static void SetDisplayLanguageForDebug(uint8 Value);
    
    UFUNCTION(BlueprintCallable)
    static void MarkPackageDirty(const AActor* Actor);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
    static bool IsReleasedPlayerSkill(const UObject* WorldContextObject, const int32 ID, const bool bIsAbyss);
    
    UFUNCTION(BlueprintCallable)
    static APawn* GetViewportPlayerPawn(EMIAErrorCodeEnum& OutPin);
    
    UFUNCTION(BlueprintCallable)
    static APlayerController* GetViewportPlayerController(EMIAErrorCodeEnum& OutPin);
    
    UFUNCTION(BlueprintCallable)
    static FString GetStringMIAMenuItem(const FMIAMenuItemInfo& Item);
    
    UFUNCTION(BlueprintCallable)
    static FString GetStringMIAItem(const FMIAItem& Item);
    
    UFUNCTION(BlueprintCallable, BlueprintPure, meta=(WorldContext="WorldContextObject"))
    static float GetPlayerSubGauge(const UObject* WorldContextObject, const ECharaStatusKind InKind);
    
    UFUNCTION(BlueprintCallable, BlueprintPure, meta=(WorldContext="WorldContextObject"))
    static float GetPlayerHp(const UObject* WorldContextObject);
    
    UFUNCTION(BlueprintCallable, BlueprintPure, meta=(WorldContext="WorldContextObject"))
    static int32 GetPlayerExplorerLevel(const UObject* WorldContextObject, const bool bIsAbyss);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContext"))
    static void DrawDebugFan(const UObject* WorldContext, const FVector Center, float MinRadius, float MaxRadius, float Height, float StartAngle, float EndAngle, FLinearColor Color, float Duration);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContext"))
    static void DebugDrawNavigationPath(const UObject* WorldContext, const UNavigationPath* Path, float Duration);
    
    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContext"))
    static void DebugAreaCylinder(const UObject* WorldContext, AActor* Actor, float Radius, float Height, FLinearColor Color);
    
    UFUNCTION(BlueprintCallable)
    static void AddAllItemsToBox();
    
};

