#pragma once
#include "CoreMinimal.h"
#include "UObject/Object.h"
#include "ESkillEffectKind.h"
#include "ESkillPlateState.h"
#include "MIACharacterAttribute.h"
#include "MIASkillControl.generated.h"

class UMIACharacterStatus;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIASkillControl : public UObject {
    GENERATED_BODY()
public:
private:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<uint8> CanReleasedFlags;
    
public:
    UMIASkillControl();

    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool IsReleasedSkill(const int32 ID) const;
    
    UFUNCTION(BlueprintCallable)
    void Initialize(UMIACharacterStatus* InStatus, const bool bInIsAbyss);
    
    UFUNCTION(BlueprintCallable)
    void GetSkillState(const int32 ID, int32& TabIdx, ESkillPlateState& State);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    void GetSkillManagerInfo(int32& NowPt, int32& RelNum) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetBackpackId() const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool CanReleaseSkill(const int32 ID) const;
    
    UFUNCTION(BlueprintCallable)
    ESkillEffectKind AcquireSkill(const int32 ID);

private:
    TWeakObjectPtr<UMIACharacterStatus> SkillStatus;
    bool bSkillAbyss = false;
    FMIACharacterAttribute* SkillAttribute() const;
    void UpdateUnlocks();
};

