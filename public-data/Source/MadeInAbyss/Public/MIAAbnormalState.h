#pragma once
#include "CoreMinimal.h"
#include "UObject/Object.h"
#include "EAbnormalState.h"
#include "EFractureSite.h"
#include "MIAAbnormalStateDelegateDelegate.h"
#include "MIAAbnormalState.generated.h"

class UMIAAbnormalInfomation;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIAAbnormalState : public UObject {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAAbnormalStateDelegate OnChangeStateDelegate;
    
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIAAbnormalInfomation* AbnormalInfo;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<float> Timer;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<float> ResistanceRates;
    
public:
    UMIAAbnormalState();

    UFUNCTION(BlueprintCallable)
    void StateTick(const float deltaTime);
    
    UFUNCTION(BlueprintCallable)
    void SetFractureSites(const int32 Sites);
    
    UFUNCTION(BlueprintCallable)
    void SetFractureSite(const EFractureSite Site);
    
    UFUNCTION(BlueprintCallable)
    void SetAbnormalStates(const int32 States);
    
    UFUNCTION(BlueprintCallable)
    void SetAbnormalState(const EAbnormalState State, const float EffectTime);
    
    UFUNCTION(BlueprintCallable)
    void RecoveryAbnormalStates(const int32 States);
    
    UFUNCTION(BlueprintCallable)
    void RecoveryAbnormalState(const EAbnormalState State);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsSiteInjury() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsPoisoning() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsAbnormalStates() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsAbnormalState(const EAbnormalState State) const;
    
    UFUNCTION(BlueprintCallable)
    void InitParamater();
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetSatietyMagnification() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetMovementSpeedReductionRate() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetLifeDecreaseValue(const float deltaTime);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetAbnormalStateBitMask() const;

public:
    void SetEnemyResistance(const TArray<float>& Rates);

private:
    int32 ActiveStateMask = 0;
    bool bEnemySettings = false;

public:
    void ClearPreviewAbnormalStates();

private:
    float DamageBaseLife = 100.f;
    float LifeDecreaseCooldown = 0.f;
    const struct FMIAAbnormalSetting* StatusRow(int32 Index) const;
    void ApplyDefaultState(int32 Index);

public:
    void SetDamageBaseLife(float MaxLife) { DamageBaseLife = MaxLife; }

private:
    friend class UMIACharacterStatus;
};

