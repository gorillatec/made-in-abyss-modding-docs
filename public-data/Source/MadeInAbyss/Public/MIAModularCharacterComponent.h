#pragma once
#include "CoreMinimal.h"
#include "Components/ActorComponent.h"
#include "ECostumePart.h"
#include "EGender.h"
#include "EMIAPartsMeshType.h"
#include "EMIAPartsMeshVisibilityPartsType.h"
#include "EWhistleRank.h"
#include "MIACharacterAppearance.h"
#include "MIAEquipCostume.h"
#include "MIAModularCharacterChangedVisibilityDelegateDelegate.h"
#include "MIAModularCharacterVoidDelegateDelegate.h"
#include "MIAModularCharacterComponent.generated.h"

class UMIAModularCharacterComponent;
class UMIAPartsMaterialSourceDataSet;
class UMIAPartsMeshManager;
class UMIAPartsMeshSourceDataSet;
class UObject;
class USkeletalMesh;
class USkeletalMeshComponent;

UCLASS(Blueprintable, ClassGroup=Custom, meta=(BlueprintSpawnableComponent))
class MADEINABYSS_API UMIAModularCharacterComponent : public UActorComponent {
    GENERATED_BODY()
public:
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAModularCharacterVoidDelegate OnCompletedDelegate;
    
    UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAModularCharacterChangedVisibilityDelegate OnChangedVisibilityPartsDelegate;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIAPartsMeshSourceDataSet* GenericPartsMeshSourceDataSet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIAPartsMeshSourceDataSet* NamedPartsMeshSourceDataSet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIAPartsMaterialSourceDataSet* PartsMaterialSourceDataSet;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bForceAllMipStreaming;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bDefaultConstruction;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bNamed;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bRoomwear;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    EWhistleRank DefaultWhistleRank;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    bool bDefaultSecondWhistle;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIACharacterAppearance DefaultAppearance;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    FMIAEquipCostume DefaultCostume;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<int32> DefaultMiscAdditionalParts;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIAPartsMeshManager* RefFaceMeshManager;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIAPartsMeshManager* RefHairMeshManager;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIAPartsMeshManager* RefHatMeshManager;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIAPartsMeshManager* RefTopsMeshManager;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIAPartsMeshManager* RefBottomsMeshManager;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIAPartsMeshManager* RefGloveMeshManager;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIAPartsMeshManager* RefBootsMeshManager;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIAPartsMeshManager* RefBackpackMeshManager;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    UMIAPartsMeshManager* RefWhistleMeshManager;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<UMIAPartsMeshManager*> RefMiscMeshManagers;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<UMIAPartsMeshManager*> PartsMeshManagerBodies;
    
protected:
    UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
    TArray<UObject*> CachedObjects;
    
    UPROPERTY(BlueprintReadWrite, EditAnywhere, Instanced, meta=(AllowPrivateAccess=true))
    USkeletalMeshComponent* TargetSkeletalMeshComp;
    
public:
    UMIAModularCharacterComponent(const FObjectInitializer& ObjectInitializer);

    UFUNCTION(BlueprintCallable)
    void SwitchConditionedPartsMesh(bool IsEquippingBackpack);
    
    UFUNCTION(BlueprintCallable)
    void SetVisibilityParts(EMIAPartsMeshVisibilityPartsType Type, bool onoff);
    
    UFUNCTION(BlueprintCallable)
    void SetTargetSkeletalMeshComponent(USkeletalMeshComponent* MeshComp);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    int32 GetPartsId(const EMIAPartsMeshType Type) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    void GetMeshComponents(const EMIAPartsMeshType Type, TArray<USkeletalMeshComponent*>& outMeshComponents) const;
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    USkeletalMeshComponent* GetMeshComponent(const EMIAPartsMeshType Type) const;
    
    UFUNCTION(BlueprintCallable)
    void EnableCachedObject(bool bCache);
    
    UFUNCTION(BlueprintCallable, BlueprintPure)
    EMIAPartsMeshType CostumePartToPartsMeshType(const ECostumePart costumePart) const;
    
    UFUNCTION(BlueprintCallable)
    void Copy(const UMIAModularCharacterComponent* sourceComp, const TArray<int32>& appendAddParts);
    
    UFUNCTION(BlueprintCallable)
    void ClearCachedObject();
    
    UFUNCTION(BlueprintCallable)
    void ChangePartsMesh(USkeletalMesh* Mesh, const EMIAPartsMeshType Type, int32 PartsId, const EGender Gender, FName SocketName, uint8 cond);
    
    UFUNCTION(BlueprintCallable)
    void BP_SyncChangeWhistle(EWhistleRank whistleRank, bool bSecondWhistle);
    
    UFUNCTION(BlueprintCallable)
    void BP_SyncChangePartsMesh(const FMIACharacterAppearance Appearance, FMIAEquipCostume Costume, TArray<int32> miscAdditionalParts, bool inbNamed, bool inbRoomwear, EWhistleRank whistleRank, bool bSecondWhistle);
    
    UFUNCTION(BlueprintCallable)
    void BP_SyncChangeCostumeById(const ECostumePart costumePart, int32 PartsId);

private:
    UMIAPartsMeshManager* ManagerFor(EMIAPartsMeshType Type) const;
    void RefreshPart(EMIAPartsMeshType Type, int32 Id);
    int8 BackpackVisibility = -1;
    int8 HatVisibility = -1;
};

