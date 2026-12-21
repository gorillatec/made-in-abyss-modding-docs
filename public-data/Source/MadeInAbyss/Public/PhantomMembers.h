#pragma once
#include "CoreMinimal.h"
#include "PhantomMembers.generated.h"

class AMIAPhantomActor;

USTRUCT(BlueprintType)
struct FPhantomMembers {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<TSoftClassPtr<AMIAPhantomActor>> Members;
    
    MADEINABYSS_API FPhantomMembers();
};

