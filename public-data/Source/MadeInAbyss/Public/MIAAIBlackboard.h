#pragma once
#include "CoreMinimal.h"
#include "AIController.h"
#include "BehaviorTree/BehaviorTreeTypes.h"
// Vector is supplied by CoreMinimal.h
#include "MIAAIBlackboard.generated.h"

class AActor;
class UBehaviorTreeComponent;
class UBlackboardComponent;

UCLASS(Blueprintable)
class MADEINABYSS_API AMIAAIBlackboard : public AAIController {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UBlackboardComponent* BlackboardComponent;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    UBehaviorTreeComponent* BehaviorTreeComponent;
    
    AMIAAIBlackboard(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    void SetBlackboardValueAsVector(const FName& KeyName, FVector Value);
    
    UFUNCTION(BlueprintCallable)
    void SetBlackboardValueAsInt(const FName& KeyName, int32 Value);
    
    UFUNCTION(BlueprintCallable)
    void SetBlackboardValueAsFloat(const FName& KeyName, float Value);
    
    UFUNCTION(BlueprintCallable)
    void SetBlackboardValueAsBool(const FName& KeyName, bool Value);
    
    UFUNCTION(BlueprintCallable)
    void SetBlackboardValueAsActor(const FName& KeyName, AActor* Value);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FVector GetBlackboardValueAsVectorEx(const FBlackboardKeySelector& InTargetKey) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    FVector GetBlackboardValueAsVector(const FName& KeyName);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetBlackboardValueAsInt(const FName& KeyName) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    float GetBlackboardValueAsFloat(const FName& KeyName) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    bool GetBlackboardValueAsBool(const FName& KeyName) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    AActor* GetBlackboardValueAsActor(const FName& KeyName) const;
    
};

