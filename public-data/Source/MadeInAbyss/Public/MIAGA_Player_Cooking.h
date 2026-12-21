#pragma once
#include "CoreMinimal.h"
// Rotator is supplied by CoreMinimal.h
#include "UObject/SoftObjectPath.h"
// Vector is supplied by CoreMinimal.h
#include "EMIACookingEffectType.h"
#include "MIAGA_PlayerBase.h"
#include "Templates/SubclassOf.h"
#include "MIAGA_Player_Cooking.generated.h"

class AActor;
class ACameraActor;
class ACineCameraActor;
class AMIATPSCameraBase;
class UAnimMontage;
class UGameplayTask;
class UMIACookedFoodInfoSet;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAGA_Player_Cooking : public UMIAGA_PlayerBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* Montage;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TSubclassOf<AActor> StoveClass;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIACookedFoodInfoSet* CookedFoodInfoSet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float CookingTime;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 CookedItemId;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FVector SpawnStoveOffsetLocation;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FRotator SpawnStoveOffsetRotation;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    AMIATPSCameraBase* RefCamera;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    ACineCameraActor* RefCutsceneCamera;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    ACameraActor* RefCookingCamera;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FSoftObjectPath LoadObjectPath;
    
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    AActor* SpawnedStove;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    AActor* SpawnedCookedFood;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    ACineCameraActor* SpawnedCineCamera;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UGameplayTask* CurrentPlayMontageTask;
    
public:
    UMIAGA_Player_Cooking();

private:
    UFUNCTION(BlueprintCallable)
    void OnTick(float deltaTime);
    
    UFUNCTION(BlueprintCallable)
    void OnPlayMontageFailed();
    
    UFUNCTION(BlueprintCallable)
    void OnPlayMontageCompleted();
    
    UFUNCTION(BlueprintCallable)
    void OnExpiredFadeInWait();
    
    UFUNCTION(BlueprintCallable)
    void OnExpiredCookingTime();
    
public:
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetCurrentFoodId() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    EMIACookingEffectType GetCurrentEffectType() const;
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_PlayCutscene();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void BP_OnEndCutscene();
    
};

