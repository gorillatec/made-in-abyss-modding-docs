#pragma once
#include "CoreMinimal.h"
// Vector is supplied by CoreMinimal.h
#include "EMIADamageResultEnum.h"
#include "MIAAICharacterBase.h"
#include "MIAExplorerManager.h"
#include "MIALvParameter.h"
#include "Templates/SubclassOf.h"
#include "MIAAISupporterBase.generated.h"

class AActor;
class UAnimMontage;
class UDamageType;
class UMIABloodyExpressionComponent;
class UMIAFacialManagerComponent;
class UMIAModularCharacterComponent;
class UMIAWaterSurfaceEffectComponent;
class UUSoundVowelComponent;

UCLASS(Blueprintable)
class MADEINABYSS_API AMIAAISupporterBase : public AMIAAICharacterBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 SupporterID;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 Index;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FText Name;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 CharaID;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bIsAppearance;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float ResurrectionTime;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float ResurrectionTimer;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float CheckHeadLightTimer;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float CheckCrouchTimer;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* CrouchingStartAsset;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* CrouchingEndAsset;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAExplorerManager ExplorerManager;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIALvParameter Parameter;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UMIAModularCharacterComponent* ModularCharacterComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UMIAFacialManagerComponent* FacialManagerComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UMIAWaterSurfaceEffectComponent* WaterSurfaceEffectComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UMIABloodyExpressionComponent* BloodyExpressionComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UUSoundVowelComponent* USoundVowelComponent;
    
    AMIAAISupporterBase(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    void StorePoseSnapshot();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void ShowProp(const int32 Chunk, const bool Show);
    
    UFUNCTION(BlueprintCallable)
    void ShowAndTeleport(const AActor* Target);
    
    UFUNCTION(BlueprintCallable)
    void RestorePitchRoll();
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void OnSupporterTeleport(const FVector Location);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnResurrection();
    
    UFUNCTION(BlueprintCallable)
    void HeadLightOnOff();
    
    UFUNCTION(BlueprintCallable)
    bool FindTeleportableLocation(FVector& OutLocation);
    
    UFUNCTION(BlueprintCallable)
    int32 ComboLottery();
    
    UFUNCTION(BlueprintCallable)
    void CalcDamage(EMIADamageResultEnum& OutPin, float damageAmount, TSubclassOf<UDamageType> DamageTypeClass, AActor* DamageCauser);
    
};

