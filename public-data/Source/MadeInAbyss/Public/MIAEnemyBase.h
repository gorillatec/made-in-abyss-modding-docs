#pragma once
#include "CoreMinimal.h"
// Vector is supplied by CoreMinimal.h
#include "Engine/EngineTypes.h"
#include "EEnemySeKind.h"
#include "EMIADamageResultEnum.h"
#include "EMonsterRank.h"
#include "EWeaponKind.h"
#include "MIAAICharacterBase.h"
#include "MIACharacterVoidDelegateDelegate.h"
#include "MIAMonsterAttackInfomation.h"
#include "SneakingParam.h"
#include "Templates/SubclassOf.h"
#include "MIAEnemyBase.generated.h"

class AActor;
class AMIACharacterBase;
class AMIAEnemyAIController;
class AMIAEnemyBase;
class AMIASpawnBase;
class AMIASpawnSimple;
class UAnimMontage;
class UAudioComponent;
class UDamageType;
class UMIADamageTypeBase;
class UParticleSystem;
class UPrimitiveComponent;
class USoundCue;

UCLASS(Blueprintable)
class MADEINABYSS_API AMIAEnemyBase : public AMIAAICharacterBase {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIACharacterVoidDelegate OnPreDisappearDelegate;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* DeadAsset;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* NumbnessDeadAsset;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UAnimMontage* DeadAssetQTE;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    USoundCue* EnemySoundAsset;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    USoundCue* DamageFromPickel;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    USoundCue* DamageFromMachete;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    USoundCue* DamageFromGun;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    USoundCue* DamageFromBow;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    USoundCue* DamageFromReg;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UParticleSystem* BloodyEffectParticle;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 EnemyId;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float PlateOffsetZ;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float SpawnCheckRadius;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EMonsterRank Rank;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bEnableGauge;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bInitializedHPGauge;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bEndOfDeath;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bKilledByPlayer;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EWeaponKind KilledWeapon;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    float KillZ;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bNumbnessDeath;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FSneakingParam SneakingParam;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 AttackID;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    AMIASpawnBase* OwnerSpawner;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    AActor* TargetPointActor;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    AMIAEnemyAIController* EnemyController;
    
    AMIAEnemyBase(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    void SuccessQTE();
    
    UFUNCTION(BlueprintCallable)
    static int32 SubclassToEnemyID(const TSubclassOf<AMIAEnemyBase> SubClass);
    
    UFUNCTION(BlueprintCallable)
    void SetSneakingMarkUpdate(bool bIsUpdate);
    
protected:
    UFUNCTION(BlueprintCallable)
    void SetPenddingKill(bool flag);
    
public:
    UFUNCTION(BlueprintCallable)
    UAudioComponent* PlayEnemySe(EEnemySeKind Kind, int32 ID);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnUpdateGauge(bool bIsAnimation);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnSpawned(const bool bIsBeginPlay);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnShowTargeting();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnShowLost();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnShowGauge(bool bShow);
    
    UFUNCTION(BlueprintCallable)
    void OnPreDisappear();
    
protected:
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnNotifyItemOn(float TotalDuration);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnNotifyItemOff();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnNotifyHitColsOn(float TotalDuration);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnNotifyHitColsOff();
    
public:
    UFUNCTION(BlueprintCallable)
    void OnHitCollisionOverlap(UPrimitiveComponent* OverlappedComp, AActor* OtherActor, UPrimitiveComponent* OtherComp, int32 OtherBodyIndex, bool bFromSweep, const FHitResult& SweepResult);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnHideSneakingMark();
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void OnActivityEnd();
    
    UFUNCTION(BlueprintCallable)
    void LotteryMaterials(TArray<int32>& Materials);
    
    UFUNCTION(BlueprintCallable, BlueprintNativeEvent)
    void KillEnemy();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsTerritoryInside(float Offset) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsTaking();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsSneaking(const AMIACharacterBase* TargetActor) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsSignOfPlayer() const;
    
    UFUNCTION(BlueprintCallable)
    bool IsPlayQTE(AMIASpawnSimple*& Spawner, AActor*& CameraActor);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetTakingWait();
    
    UFUNCTION(BlueprintCallable)
    UAnimMontage* GetDeadMontage();
    
    UFUNCTION(BlueprintCallable)
    TSubclassOf<UMIADamageTypeBase> GetDamageType(int32 InAttackID, const AActor* Target);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    void GetCalcedAttackValue(const AActor* Target, float& DamageValue, TSubclassOf<UMIADamageTypeBase>& DamageType);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetAttackValue(int32 InAttackID) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool GetAttackInfo(int32 InAttackID, FMIAMonsterAttackInfomation& OutAttackInfo) const;
    
    UFUNCTION(BlueprintCallable)
    void FailedQTE(const float RecoveryAmount);
    
    UFUNCTION(BlueprintCallable, BlueprintImplementableEvent)
    void EventSendDamage(AActor* DamagedActor, float BaseDamage, FVector HitFromDirection, FHitResult HitInfo, TSubclassOf<UMIADamageTypeBase> DamageTypeClass);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool CheckSneaking(const AMIACharacterBase* TargetActor) const;
    
    UFUNCTION(BlueprintCallable)
    void CalcDamage(EMIADamageResultEnum& OutPin, float damageAmount, TSubclassOf<UDamageType> DamageTypeClass, const AActor* DamageCauser);

public:
    virtual void SetHealth(float NewHealth) override;
    virtual void RestartAI() override;
    virtual void GetDamageMontageAndSection(EMIAErrorCodeEnum& OutPin, UAnimMontage*& OutMontage, FName& OutSection) override;

protected:
    virtual void BeginPlay() override;

private:
    // Unreflected per-instance values copied from the spawner's monster row.
    float TakingWait = 0.f;
    bool bHasDismantlingDrops = false;
    bool bPenddingKill = false;
    TArray<float> AbnormalStateEffectTimes;

private:
    bool bUpdateSneakingMark = false;

private:
    TArray<FMIAMonsterAttackInfomation> AttackInfoBySlot;

public:
    // Private lure values at offsets 0x934 and 0x938 in build 10136809.
    int32 LureGroup = 0;
    int32 LurePriority = 0;
};

