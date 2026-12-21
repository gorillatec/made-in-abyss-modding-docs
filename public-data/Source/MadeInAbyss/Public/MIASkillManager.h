#pragma once
#include "CoreMinimal.h"
#include "MIASkillChangedDelegateDelegate.h"
#include "MIASkillManager.generated.h"

USTRUCT(BlueprintType)
struct MADEINABYSS_API FMIASkillManager {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASkillChangedDelegate OnReleasedSkillDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIASkillChangedDelegate OnRemovedSkillDelegate;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, EditFixedSize, meta=(AllowPrivateAccess=true))
    TArray<uint8> ReleaseFlags;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 SkillPoint;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    int32 ExplorerLv;
    
    FMIASkillManager();
};

