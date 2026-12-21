#include "MIAModularCharacterComponent.h"
#include "MIAPartsMeshManager.h"
#include "MIAPartsMeshSourceDataSet.h"
#include "Engine/SkeletalMesh.h"
#include "Components/SkeletalMeshComponent.h"
#include "GameFramework/Actor.h"
#include "GameFramework/Character.h"

UMIAModularCharacterComponent::UMIAModularCharacterComponent(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->bForceAllMipStreaming = false;
    this->bDefaultConstruction = false;
    this->bNamed = true;
    this->bRoomwear = false;
    this->DefaultWhistleRank = EWhistleRank::WR_None;
    this->bDefaultSecondWhistle = false;
    this->RefFaceMeshManager = NULL;
    this->RefHairMeshManager = NULL;
    this->RefHatMeshManager = NULL;
    this->RefTopsMeshManager = NULL;
    this->RefBottomsMeshManager = NULL;
    this->RefGloveMeshManager = NULL;
    this->RefBootsMeshManager = NULL;
    this->RefBackpackMeshManager = NULL;
    this->RefWhistleMeshManager = NULL;
    this->TargetSkeletalMeshComp = NULL;
}

void UMIAModularCharacterComponent::SwitchConditionedPartsMesh(bool IsEquippingBackpack) {
    const bool bBackpack = BackpackVisibility < 0 ? IsEquippingBackpack : BackpackVisibility == 1;
    const bool bHat = HatVisibility < 0 ? (RefHatMeshManager && RefHatMeshManager->PartsId > 0) : HatVisibility == 1;
    auto Apply = [](UMIAPartsMeshManager* Manager, uint8 SkipBit, uint8 Wanted) {
        if (!Manager || Manager->PartsId <= 0) return;
        for (const auto& Part : Manager->PartsMeshes) {
            if (!IsValid(Part.MeshComponent) || (Part.ConditionBits & SkipBit)) continue;
            Part.MeshComponent->SetVisibility((Part.ConditionBits & Wanted) != 0, true);
        }
    };
    auto Visible = [](UMIAPartsMeshManager* Manager) {
        if (!Manager) return false;
        for (const auto& Part : Manager->PartsMeshes) {
            if (IsValid(Part.MeshComponent) && Part.MeshComponent->IsVisible()) return true;
        }
        return false;
    };
    const uint8 BackpackBit = bBackpack ? 2 : 4;
    Apply(RefBackpackMeshManager, 1, BackpackBit);
    Apply(RefHairMeshManager, 1, BackpackBit);
    BackpackVisibility = bBackpack ? 1 : 0;
    OnChangedVisibilityPartsDelegate.Broadcast(EMIAPartsMeshVisibilityPartsType::Backpack, bBackpack);
    const uint8 HatBit = bHat ? 16 : 32;
    Apply(RefHatMeshManager, 8, HatBit);
    if (Visible(RefFaceMeshManager)) {
        Apply(RefHairMeshManager, 8, HatBit);
        for (auto* Manager : RefMiscMeshManagers) Apply(Manager, 8, HatBit);
    } else if (!bHat && Visible(RefHairMeshManager) && RefHairMeshManager->PartsId > 0) {
        for (const auto& Part : RefHairMeshManager->PartsMeshes) {
            if (IsValid(Part.MeshComponent)) Part.MeshComponent->SetVisibility(false, true);
        }
    }
}

void UMIAModularCharacterComponent::SetVisibilityParts(EMIAPartsMeshVisibilityPartsType Type, bool onoff) {
    auto SetPart = [&](EMIAPartsMeshType MeshType, bool Visible) {
        TArray<USkeletalMeshComponent*> Parts;
        GetMeshComponents(MeshType, Parts);
        for (auto* Part : Parts) if (IsValid(Part)) Part->SetVisibility(Visible);
    };
    if (Type == EMIAPartsMeshVisibilityPartsType::Backpack) {
        BackpackVisibility = int8(onoff);
        SetPart(EMIAPartsMeshType::Backpack,onoff);
    } else if (Type == EMIAPartsMeshVisibilityPartsType::Hat) {
        HatVisibility = int8(onoff);
        SetPart(EMIAPartsMeshType::Hat,onoff);
    } else if (Type == EMIAPartsMeshVisibilityPartsType::Head) {
        SetPart(EMIAPartsMeshType::Face,onoff);
        SetPart(EMIAPartsMeshType::Hair,onoff);
        if (BackpackVisibility != -1) SetPart(EMIAPartsMeshType::Backpack,BackpackVisibility != 0);
        SetVisibilityParts(EMIAPartsMeshVisibilityPartsType::Hat,onoff);
    } else {
        for (int32 I=1; I<int32(EMIAPartsMeshType::TypeMax); ++I) SetPart(EMIAPartsMeshType(I),onoff);
    }
    OnChangedVisibilityPartsDelegate.Broadcast(Type,onoff);
}

void UMIAModularCharacterComponent::SetTargetSkeletalMeshComponent(USkeletalMeshComponent* MeshComp) {
    TargetSkeletalMeshComp = MeshComp;
}

int32 UMIAModularCharacterComponent::GetPartsId(const EMIAPartsMeshType Type) const {
    const auto* Manager = ManagerFor(Type);
    if (!Manager && PartsMeshManagerBodies.IsValidIndex(int32(Type))) Manager = PartsMeshManagerBodies[int32(Type)];
    return Manager ? Manager->PartsId : 0;
}

void UMIAModularCharacterComponent::GetMeshComponents(const EMIAPartsMeshType Type, TArray<USkeletalMeshComponent*>& outMeshComponents) const {
    outMeshComponents.Reset();
    if (auto* Manager = ManagerFor(Type)) {
        for (const auto& Part : Manager->PartsMeshes) outMeshComponents.Add(Part.MeshComponent);
    } else if (Type == EMIAPartsMeshType::Body && TargetSkeletalMeshComp) outMeshComponents.Add(TargetSkeletalMeshComp);
}

USkeletalMeshComponent* UMIAModularCharacterComponent::GetMeshComponent(const EMIAPartsMeshType Type) const {
    TArray<USkeletalMeshComponent*> Parts;
    GetMeshComponents(Type, Parts);
    return Parts.Num() > 0 ? Parts[0] : nullptr;
}

void UMIAModularCharacterComponent::EnableCachedObject(bool bCache) {
}

EMIAPartsMeshType UMIAModularCharacterComponent::CostumePartToPartsMeshType(const ECostumePart costumePart) const {
    const uint8 Slot = static_cast<uint8>(costumePart);
    return Slot < 6 ? static_cast<EMIAPartsMeshType>(static_cast<uint8>(EMIAPartsMeshType::Hat) + Slot)
                    : EMIAPartsMeshType::Unknown;
}

void UMIAModularCharacterComponent::Copy(const UMIAModularCharacterComponent* sourceComp, const TArray<int32>& appendAddParts) {
    if (!sourceComp) return;
    TArray<int32> Extras = sourceComp->DefaultMiscAdditionalParts;
    for (int32 Id : appendAddParts) Extras.AddUnique(Id);
    FMIAEquipCostume Costume = sourceComp->DefaultCostume;
    const int32 BackpackIndex = int32(ECostumePart::CPK_Rucksack);
    if (sourceComp->RefBackpackMeshManager && Costume.EquipmentParts.IsValidIndex(BackpackIndex)) {
        Costume.EquipmentParts[BackpackIndex] = sourceComp->RefBackpackMeshManager->PartsId;
    }
    BP_SyncChangePartsMesh(sourceComp->DefaultAppearance, Costume, Extras, sourceComp->bNamed,
        sourceComp->bRoomwear, sourceComp->DefaultWhistleRank, sourceComp->bDefaultSecondWhistle);
}

void UMIAModularCharacterComponent::ClearCachedObject() {
    CachedObjects.Empty();
}

void UMIAModularCharacterComponent::ChangePartsMesh(USkeletalMesh* Mesh, const EMIAPartsMeshType Type, int32 PartsId, const EGender Gender, FName SocketName, uint8 cond) {
    if (Type == EMIAPartsMeshType::Unknown || Type >= EMIAPartsMeshType::TypeMax) return;
    auto* Host = GetOwner();
    auto* Body = TargetSkeletalMeshComp;
    if (!Body) {
        if (auto* Character = Cast<ACharacter>(Host)) Body = Character->GetMesh();
    }
    if (Type == EMIAPartsMeshType::Body) {
        if (!Body) return;
        Body->SetSkeletalMesh(PartsId > 0 ? Mesh : nullptr, false);
        Body->EmptyOverrideMaterials();
        Body->bForceMipStreaming = bForceAllMipStreaming;
        return;
    }

    auto* Manager = ManagerFor(Type);
    if (!Manager) {
        Manager = NewObject<UMIAPartsMeshManager>(this);
        switch (Type) {
        case EMIAPartsMeshType::Face: RefFaceMeshManager = Manager; break;
        case EMIAPartsMeshType::Hair: RefHairMeshManager = Manager; break;
        case EMIAPartsMeshType::Hat: RefHatMeshManager = Manager; break;
        case EMIAPartsMeshType::Tops: RefTopsMeshManager = Manager; break;
        case EMIAPartsMeshType::Bottoms: RefBottomsMeshManager = Manager; break;
        case EMIAPartsMeshType::Glove: RefGloveMeshManager = Manager; break;
        case EMIAPartsMeshType::Boots: RefBootsMeshManager = Manager; break;
        case EMIAPartsMeshType::Backpack: RefBackpackMeshManager = Manager; break;
        case EMIAPartsMeshType::Whistle: RefWhistleMeshManager = Manager; break;
        default: {
            const int32 Index = int32(Type) - int32(EMIAPartsMeshType::Misc);
            if (!RefMiscMeshManagers.IsValidIndex(Index)) RefMiscMeshManagers.SetNumZeroed(Index + 1);
            RefMiscMeshManagers[Index] = Manager;
            break;
        }
        }
    }
    Manager->PartsType = Type;
    if (PartsId <= 0 || Manager->PartsId != PartsId || Manager->PartsGender != Gender) {
        for (const auto& Old : Manager->PartsMeshes) {
            if (!IsValid(Old.MeshComponent)) continue;
            Old.MeshComponent->SetSkeletalMesh(nullptr, false);
            Old.MeshComponent->DetachFromComponent(FDetachmentTransformRules::KeepRelativeTransform);
            Old.MeshComponent->DestroyComponent();
        }
        Manager->PartsMeshes.Reset();
        Manager->PartsId = PartsId;
        Manager->PartsGender = Gender;
    }
    if (PartsId <= 0 || !Host) return;
    auto* Entry = Manager->PartsMeshes.FindByPredicate([Mesh](const FMIAPartsMesh& Part) {
        return Part.RefMesh.Get() == Mesh;
    });
    if (!Entry) Entry = &Manager->PartsMeshes.AddDefaulted_GetRef();
    if (!IsValid(Entry->MeshComponent)) {
        Entry->MeshComponent = NewObject<USkeletalMeshComponent>(Host);
        if (Host->GetWorld()) Entry->MeshComponent->RegisterComponent();
    } else {
        Entry->MeshComponent->DetachFromComponent(FDetachmentTransformRules::KeepRelativeTransform);
    }
    auto* ChildMesh = Entry->MeshComponent;
    ChildMesh->SetSkeletalMesh(Mesh, false);
    ChildMesh->EmptyOverrideMaterials();
    ChildMesh->bForceMipStreaming = bForceAllMipStreaming;
    if (Body) {
        ChildMesh->AttachToComponent(Body, SocketName.IsNone() ? FAttachmentTransformRules::SnapToTargetIncludingScale
            : FAttachmentTransformRules::KeepRelativeTransform, SocketName);
        ChildMesh->SetMasterPoseComponent(SocketName.IsNone() ? Body : nullptr);
    }
    Entry->RefMesh = Mesh;
    Entry->RefManager = Manager;
    Entry->ConditionBits = cond;
    Entry->SocketName = SocketName;
}

void UMIAModularCharacterComponent::BP_SyncChangeWhistle(EWhistleRank whistleRank, bool bSecondWhistle) {
    DefaultWhistleRank = whistleRank;
    bDefaultSecondWhistle = bSecondWhistle;
    RefreshPart(EMIAPartsMeshType::Whistle,int32(whistleRank));
    OnCompletedDelegate.Broadcast();
}

void UMIAModularCharacterComponent::BP_SyncChangePartsMesh(const FMIACharacterAppearance Appearance, FMIAEquipCostume Costume, TArray<int32> miscAdditionalParts, bool inbNamed, bool inbRoomwear, EWhistleRank whistleRank, bool bSecondWhistle) {
    DefaultAppearance = Appearance;
    DefaultCostume = Costume;
    DefaultMiscAdditionalParts = miscAdditionalParts;
    bNamed = inbNamed;
    bRoomwear = inbRoomwear;
    DefaultWhistleRank = whistleRank;
    bDefaultSecondWhistle = bSecondWhistle;
    RefreshPart(EMIAPartsMeshType::Face, Appearance.Face);
    RefreshPart(EMIAPartsMeshType::Hair, Appearance.Hair);
    for (int32 I=0; I < int32(ECostumePart::Num) && Costume.EquipmentParts.IsValidIndex(I); ++I)
        RefreshPart(EMIAPartsMeshType(int32(EMIAPartsMeshType::Hat)+I),Costume.EquipmentParts[I]);
    RefreshPart(EMIAPartsMeshType::Whistle,int32(whistleRank));
    for (int32 I=0; I<4 && miscAdditionalParts.IsValidIndex(I); ++I)
        RefreshPart(EMIAPartsMeshType(int32(EMIAPartsMeshType::Misc)+I),miscAdditionalParts[I]);
    OnCompletedDelegate.Broadcast();
}

void UMIAModularCharacterComponent::BP_SyncChangeCostumeById(const ECostumePart costumePart, int32 PartsId) {
    const int32 Slot = int32(costumePart);
    if (Slot < 0 || Slot >= int32(ECostumePart::Num)) return;
    if (!DefaultCostume.EquipmentParts.IsValidIndex(Slot)) DefaultCostume.EquipmentParts.SetNumZeroed(Slot + 1);
    DefaultCostume.EquipmentParts[Slot] = PartsId;
    RefreshPart(EMIAPartsMeshType(int32(EMIAPartsMeshType::Hat)+Slot),PartsId);
    OnCompletedDelegate.Broadcast();
}

UMIAPartsMeshManager* UMIAModularCharacterComponent::ManagerFor(EMIAPartsMeshType Type) const {
    switch (Type) {
    case EMIAPartsMeshType::Face: return RefFaceMeshManager;
    case EMIAPartsMeshType::Hair: return RefHairMeshManager;
    case EMIAPartsMeshType::Hat: return RefHatMeshManager;
    case EMIAPartsMeshType::Tops: return RefTopsMeshManager;
    case EMIAPartsMeshType::Bottoms: return RefBottomsMeshManager;
    case EMIAPartsMeshType::Glove: return RefGloveMeshManager;
    case EMIAPartsMeshType::Boots: return RefBootsMeshManager;
    case EMIAPartsMeshType::Backpack: return RefBackpackMeshManager;
    case EMIAPartsMeshType::Whistle: return RefWhistleMeshManager;
    default: {
        int32 I = int32(Type) - int32(EMIAPartsMeshType::Misc);
        return RefMiscMeshManagers.IsValidIndex(I) ? RefMiscMeshManagers[I] : nullptr;
    }
    }
}

void UMIAModularCharacterComponent::RefreshPart(EMIAPartsMeshType Type, int32 Id) {
    auto* Data = bNamed ? NamedPartsMeshSourceDataSet : GenericPartsMeshSourceDataSet;
    auto* OwnerActor = GetOwner();
    if (!Data || !OwnerActor) return;
    UMIAPartsMeshManager* Manager = nullptr;
    const FMIAPartsMeshSourceData* Source = nullptr;
    switch (Type) {
    case EMIAPartsMeshType::Face:
        if (!RefFaceMeshManager) RefFaceMeshManager = NewObject<UMIAPartsMeshManager>(this);
        Manager = RefFaceMeshManager;
        Source = Data->FaceDatas.Find(Id);
        break;
    case EMIAPartsMeshType::Hair:
        if (!RefHairMeshManager) RefHairMeshManager = NewObject<UMIAPartsMeshManager>(this);
        Manager = RefHairMeshManager;
        Source = Data->HairDatas.Find(Id);
        break;
    case EMIAPartsMeshType::Hat:
        if (!RefHatMeshManager) RefHatMeshManager = NewObject<UMIAPartsMeshManager>(this);
        Manager = RefHatMeshManager;
        Source = Data->HatDatas.Find(Id);
        break;
    case EMIAPartsMeshType::Tops:
        if (!RefTopsMeshManager) RefTopsMeshManager = NewObject<UMIAPartsMeshManager>(this);
        Manager = RefTopsMeshManager;
        Source = Data->TopsDatas.Find(Id);
        break;
    case EMIAPartsMeshType::Bottoms:
        if (!RefBottomsMeshManager) RefBottomsMeshManager = NewObject<UMIAPartsMeshManager>(this);
        Manager = RefBottomsMeshManager;
        Source = Data->BottomsDatas.Find(Id);
        break;
    case EMIAPartsMeshType::Glove:
        if (!RefGloveMeshManager) RefGloveMeshManager = NewObject<UMIAPartsMeshManager>(this);
        Manager = RefGloveMeshManager;
        Source = Data->GloveDatas.Find(Id);
        break;
    case EMIAPartsMeshType::Boots:
        if (!RefBootsMeshManager) RefBootsMeshManager = NewObject<UMIAPartsMeshManager>(this);
        Manager = RefBootsMeshManager;
        Source = Data->BootsDatas.Find(Id);
        break;
    case EMIAPartsMeshType::Backpack:
        if (!RefBackpackMeshManager) RefBackpackMeshManager = NewObject<UMIAPartsMeshManager>(this);
        Manager = RefBackpackMeshManager;
        Source = Data->BackpackDatas.Find(Id);
        break;
    case EMIAPartsMeshType::Whistle:
        if (!RefWhistleMeshManager) RefWhistleMeshManager = NewObject<UMIAPartsMeshManager>(this);
        Manager = RefWhistleMeshManager;
        Source = Data->WhistleDatas.Find(Id);
        break;
    default: {
        int32 I = int32(Type) - int32(EMIAPartsMeshType::Misc);
        if (I < 0 || I > 3) return;
        if (!RefMiscMeshManagers.IsValidIndex(I)) RefMiscMeshManagers.SetNumZeroed(I+1);
        if (!RefMiscMeshManagers[I]) RefMiscMeshManagers[I] = NewObject<UMIAPartsMeshManager>(this);
        Manager = RefMiscMeshManagers[I];
        Source = Data->MiscDatas.Find(Id);
        break;
    }
    }
    if (!Manager || (!Source && Id > 0)) return;
    Manager->PartsType = Type;
    Manager->PartsId = Id;
    Manager->PartsGender = DefaultAppearance.Gender;
    int32 Used = 0;
    if (Source) for (const auto& Individual : Source->Meshes) {
        const int32 G = int32(DefaultAppearance.Gender);
        if (Individual.GenderBits && !(Individual.GenderBits & (1 << (G & 7)))) continue;
        auto* Mesh = Individual.Mesh.LoadSynchronous();
        if (!Mesh) continue;
        if (!Manager->PartsMeshes.IsValidIndex(Used)) Manager->PartsMeshes.AddDefaulted();
        auto& Entry = Manager->PartsMeshes[Used++];
        if (!IsValid(Entry.MeshComponent)) {
            Entry.MeshComponent = NewObject<USkeletalMeshComponent>(OwnerActor);
            USceneComponent* Parent = TargetSkeletalMeshComp ? static_cast<USceneComponent*>(TargetSkeletalMeshComp) : OwnerActor->GetRootComponent();
            Entry.MeshComponent->SetupAttachment(Parent, Source->SocketName);
            Entry.MeshComponent->RegisterComponent();
        }
        Entry.RefManager = Manager;
        Entry.RefMesh = Mesh;
        Entry.SocketName = Source->SocketName;
        Entry.ConditionBits = Individual.ConditionBits;
        Entry.MeshComponent->SetSkeletalMesh(Mesh);
        Entry.MeshComponent->SetVisibility(true);
        if (TargetSkeletalMeshComp && Source->SocketName.IsNone()) Entry.MeshComponent->SetMasterPoseComponent(TargetSkeletalMeshComp);
    }
    for (int32 I = Used; I < Manager->PartsMeshes.Num(); ++I) {
        if (auto* Part = Manager->PartsMeshes[I].MeshComponent) Part->SetVisibility(false);
    }
}
