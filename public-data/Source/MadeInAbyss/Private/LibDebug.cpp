#include "LibDebug.h"
#include "Engine/Engine.h"
#include "Engine/World.h"
#include "Engine/GameViewportClient.h"
#include "GameFramework/PlayerController.h"
#include "Kismet/GameplayStatics.h"
#include "Internationalization/Internationalization.h"
#include "MIAPlayerBase.h"
#include "MIACharacterStatus.h"
#include "MIAGameInstance.h"
#include "MIABackPackComponent.h"
#include "MIADatabaseFunctionLibrary.h"
#include "MIASkillFunctionLibrary.h"
#include "MIAModularCharacterComponent.h"
#include "MIAFlagManagerSubsystem.h"
#include "MIACharacterInterface.h"


namespace MIADebugContext {
    static AMIAPlayerBase* Player(const UObject* Context) {
        return Context ? Cast<AMIAPlayerBase>(UGameplayStatics::GetPlayerPawn(Context, 0)) : nullptr;
    }

    static UMIACharacterStatus* Status(const UObject* Context) {
        auto* Pawn = Player(Context);
        return Pawn ? Pawn->StatusManager : nullptr;
    }

    static UWorld* ViewportWorld() {
        return GEngine && GEngine->GameViewport ? GEngine->GameViewport->GetWorld() : nullptr;
    }
}

ULibDebug::ULibDebug() {
}

void ULibDebug::TArraySortByLabel(TArray<AActor*>& List) {
}

void ULibDebug::SetVoiceLanguageForDebug(uint8 Value) {
    if (auto* Game = UMIAGameInstance::GetGameInstance()) Game->Option.VoiceLanguage = Value;
}

void ULibDebug::SetPlayerSubGauge(const UObject* WorldContextObject, const ECharaStatusKind InKind, const float Value) {
    if (auto* Status = MIADebugContext::Status(WorldContextObject)) Status->SetPreviewSubGauge(InKind, Value);
}

void ULibDebug::SetPlayerSkillFlag(const UObject* WorldContextObject, const int32 ID, const bool bFlag, const bool bIsAbyss) {
    const auto Skill = UMIADatabaseFunctionLibrary::GetMIASkillInfo(ID);
    if (!Skill.ID) return;
    auto Apply = [ID, bFlag](FMIASkillManager& Manager) {
        auto& Bits = Manager.ReleaseFlags;
        if (ID < 0 || !Bits.IsValidIndex(ID / 8)) return;
        const uint8 Mask = static_cast<uint8>(1u << (ID & 7));
        if (bFlag) {
            Bits[ID / 8] |= Mask;
            Manager.OnReleasedSkillDelegate.Broadcast(ID);
        } else {
            Bits[ID / 8] &= ~Mask;
        }
    };
    if (bIsAbyss) {
        auto* Status = MIADebugContext::Status(WorldContextObject);
        if (!Status) return;
        Apply(Status->Attribute.SkillManager);
        Status->UpdateAcquiredSkill();
    } else {
        auto* Game = UMIAGameInstance::GetGameInstance();
        if (!Game) return;
        Apply(Game->PlayerAttribute.SkillManager);
        if (auto* Status = MIADebugContext::Status(WorldContextObject)) Status->UpdateOrthParamater(Game->PlayerAttribute);
    }
    UMIASkillFunctionLibrary::ReflectSkillEffect(WorldContextObject, static_cast<ESkillEffectKind>(Skill.EffectId), bIsAbyss);
}

void ULibDebug::SetPlayerHp(const UObject* WorldContextObject, const int32 Value) {
    auto* Player = MIADebugContext::Player(WorldContextObject);
    auto* Status = Player ? Player->StatusManager : nullptr;
    if (!Status) return;
    const float Requested = static_cast<float>(Value);
    Status->Life = FMath::Min(Status->GetMaxLife(), Requested);
    Status->OnUpdateLifeGaugeDelegate.Broadcast(Status->Life);
    Player->BP_OnUpdateLifeGauge(Requested);

    const auto Death = FGameplayTag::RequestGameplayTag(TEXT("State.Death"), false);
    if (Death.IsValid() && Player->HasGameplayTag(Death)) {
        Player->RemoveGameplayTag(Death);
        Player->RemoveGameplayTag(FGameplayTag::RequestGameplayTag(TEXT("State.Damage.Knockdown"), false));
        IMIACharacterInterface::Execute_CancelAbility(Player, FGameplayTag::RequestGameplayTag(TEXT("State.Death.Dead"), false));
        if (auto* Controller = Player->GetController()) Controller->SetIgnoreMoveInput(false);
    }
}

void ULibDebug::SetPlayerExplorerLevel(const UObject* WorldContextObject, const int32 Value, const bool bIsAbyss) {
    if (bIsAbyss) {
        if (auto* Status = MIADebugContext::Status(WorldContextObject)) Status->SetPreviewExplorerLevel(Value);
    } else if (auto* Game = UMIAGameInstance::GetGameInstance()) {
        Game->PlayerAttribute.ExplorerManager.Level = Value;
        Game->PlayerAttribute.ExplorerManager.Experiences = 0;
    }
}

void ULibDebug::SetHelpGuideForDebug(uint8 Value) {
    if (auto* Game = UMIAGameInstance::GetGameInstance()) Game->Option.HelpGuide = Value;
}

void ULibDebug::SetExplorationPreset(const UObject* WorldContextObject, const int32 ID, const bool bIsAbyss) {
    static const int32 Presets[][22] = {
        {1, 4396, 0, 0, 0, 3301, 3501, 3601, 3401, 3701, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0},
        {10, 4396, 4403, 4382, 4389, 3309, 3509, 3609, 3409, 3709, 3101, 3106, 0, 0, 0, 0, 3201, 3203, 3202, 0, 0, 0},
        {20, 4396, 4403, 4382, 4389, 3319, 3519, 3619, 3419, 3719, 3101, 3106, 0, 0, 0, 0, 3201, 3203, 3202, 0, 0, 0},
        {20, 4398, 4405, 4382, 4389, 3303, 3503, 3603, 3403, 3703, 3101, 3106, 3105, 0, 0, 0, 3201, 3203, 3202, 0, 0, 0},
        {25, 4398, 4405, 4382, 4389, 3306, 3506, 3606, 3406, 3706, 3101, 3106, 3105, 0, 0, 0, 3201, 3203, 3202, 0, 0, 0},
        {29, 4398, 4405, 4382, 4389, 3316, 3516, 3616, 3416, 3716, 3101, 3106, 3105, 0, 0, 0, 3201, 3203, 3202, 0, 0, 0},
        {29, 4400, 4407, 4383, 4390, 3304, 3504, 3604, 3404, 3704, 3101, 3106, 3105, 3102, 3104, 0, 3201, 3203, 3202, 3204, 3205, 0},
        {35, 4400, 4407, 4383, 4390, 3308, 3508, 3608, 3408, 3708, 3101, 3106, 3105, 3102, 3104, 0, 3201, 3203, 3202, 3204, 3205, 0},
        {40, 3032, 3029, 3021, 3024, 3013, 3020, 3036, 3016, 3042, 3101, 3106, 3105, 3102, 3104, 0, 3201, 3203, 3202, 3204, 3205, 0},
        {40, 4401, 4408, 4384, 4391, 3318, 3518, 3618, 3418, 3718, 3101, 3106, 3105, 3102, 3104, 3103, 3201, 3203, 3202, 3204, 3205, 3206},
        {43, 4401, 4408, 4384, 4391, 3310, 3510, 3610, 3410, 3710, 3101, 3106, 3105, 3102, 3104, 3103, 3201, 3203, 3202, 3204, 3205, 3206},
        {45, 3028, 3030, 3022, 3025, 3012, 3019, 3034, 3015, 3041, 3101, 3106, 3105, 3102, 3104, 3103, 3201, 3203, 3202, 3204, 3205, 3206},
        {45, 4402, 4409, 4384, 4391, 3320, 3520, 3620, 3420, 3720, 3101, 3106, 3105, 3102, 3104, 3103, 3201, 3203, 3202, 3204, 3205, 3206},
        {62, 4402, 4409, 4384, 4391, 3320, 3520, 3620, 3420, 3720, 3101, 3106, 3105, 3102, 3104, 3103, 3201, 3203, 3202, 3204, 3205, 3206},
        {80, 3027, 3031, 3023, 3026, 3011, 3018, 3033, 3014, 3040, 3101, 3106, 3105, 3102, 3104, 3103, 3201, 3203, 3202, 3204, 3205, 3206}
    };
    if (ID < 0 || ID >= static_cast<int32>(UE_ARRAY_COUNT(Presets))) return;
    const int32* Preset = Presets[ID];
    auto FillBag = [Preset](FMIABackPack& Bag) {
        Bag.Items.Empty();
        for (int32 Slot = 1; Slot <= 21; ++Slot) {
            const int32 ItemID = Preset[Slot];
            if (ItemID) {
                const int32 Amount = Slot < 10 ? 1 : 10;
                Bag.Put(UMIADatabaseFunctionLibrary::MakeMIAItem(ItemID, Amount, INDEX_NONE));
            }
        }
    };
    auto Equip = [Preset](FMIACharacterAttribute& Attribute, FMIABackPack* Bag) {
        auto& Ring = Attribute.EquipItem.AttachItemIds;
        if (Ring.Num() < 8) Ring.SetNumZeroed(8);
        for (int32 Slot = 0; Slot < 8; ++Slot) Ring[Slot] = Slot < 4 ? Preset[1 + Slot] : 0;
        auto& Costume = Attribute.EquipCostume;
        Costume.Accessories.Empty();
        if (Costume.EquipmentParts.Num() < 6) Costume.EquipmentParts.SetNumZeroed(6);
        for (int32 Part = 0; Part < 5; ++Part) {
            const int32 ItemID = Preset[5 + Part];
            Costume.EquipmentParts[Part] = ItemID;
            if (Bag) {
                auto* Item = Bag->Items.FindByPredicate([ItemID](const FMIAItem& Entry) { return Entry.ID == ItemID; });
                if (Item) Item->EquipWork = Part + 1;
            }
        }
    };

    auto* Player = MIADebugContext::Player(WorldContextObject);
    if (Player) {
        auto* Component = Player->GetBackPackComponent();
        if (Component) FillBag(Component->BackPack);
        if (auto* Status = Player->StatusManager) {
            Status->SetPreviewExplorerLevel(Preset[0]);
            Equip(Status->Attribute, Component ? &Component->BackPack : nullptr);
            if (Component) {
                const auto Previous = Status->GetItemRingMenuInfo();
                Status->SetInventoryContext(Status->Attribute, Component, Previous);
            }
            Status->ResetPreviewSelection();
        }
    }
    if (auto* Game = UMIAGameInstance::GetGameInstance()) {
        FillBag(Game->BackPackContents);
        Game->PlayerAttribute.ExplorerManager.Level = Preset[0];
        Game->PlayerAttribute.ExplorerManager.Experiences = 0;
        Equip(Game->PlayerAttribute, &Game->BackPackContents);
    }
    if (bIsAbyss) {
        Player = MIADebugContext::Player(WorldContextObject);
        if (Player && Player->ModularCharacterComponent && Player->StatusManager) {
            const auto& Attribute = Player->StatusManager->Attribute;
            Player->ModularCharacterComponent->BP_SyncChangePartsMesh(Attribute.Appearance, Attribute.EquipCostume,
                TArray<int32>(), false, false, Attribute.Whistle, Attribute.bSecondWhistle);
        }
    }
}

void ULibDebug::SetDisplayLanguageForDebug(uint8 Value) {
    auto* Game = UMIAGameInstance::GetGameInstance();
    if (!Game) return;
    Game->Option.DisplayLanguage = Value;
    static const TCHAR* const Cultures[] = { TEXT("en"), TEXT("ja"), TEXT("zh-Hant"), TEXT("zh-Hans") };
    if (Value < UE_ARRAY_COUNT(Cultures)) FInternationalization::Get().SetCurrentCulture(Cultures[Value]);
}

void ULibDebug::MarkPackageDirty(const AActor* Actor) {
}

bool ULibDebug::IsReleasedPlayerSkill(const UObject* WorldContextObject, const int32 ID, const bool bIsAbyss) {
    const FMIACharacterAttribute* Attribute = nullptr;
    if (bIsAbyss) {
        if (auto* Status = MIADebugContext::Status(WorldContextObject)) Attribute = &Status->Attribute;
    } else if (auto* Game = UMIAGameInstance::GetGameInstance()) {
        Attribute = &Game->PlayerAttribute;
    }
    if (!Attribute || ID < 0) return false;
    const auto& Bits = Attribute->SkillManager.ReleaseFlags;
    return Bits.IsValidIndex(ID / 8) && (Bits[ID / 8] & (1 << (ID & 7))) != 0;
}

APawn* ULibDebug::GetViewportPlayerPawn(EMIAErrorCodeEnum& OutPin) {
    OutPin = EMIAErrorCodeEnum::Failed;
    auto* World = MIADebugContext::ViewportWorld();
    auto* Result = World ? UGameplayStatics::GetPlayerPawn(World, 0) : nullptr;
    if (Result) OutPin = EMIAErrorCodeEnum::Succsess;
    return Result;
}

APlayerController* ULibDebug::GetViewportPlayerController(EMIAErrorCodeEnum& OutPin) {
    OutPin = EMIAErrorCodeEnum::Failed;
    auto* World = MIADebugContext::ViewportWorld();
    auto* Result = World ? World->GetFirstPlayerController() : nullptr;
    if (Result) OutPin = EMIAErrorCodeEnum::Succsess;
    return Result;
}

FString ULibDebug::GetStringMIAMenuItem(const FMIAMenuItemInfo& Item) {
    return FString::Printf(TEXT("Id=%4d Num=%2d Work=%5d ProgWork=%d Index=%d"), Item.ID, Item.Num, Item.Work, Item.EquipWork, Item.Index);
}

FString ULibDebug::GetStringMIAItem(const FMIAItem& Item) {
    return FString::Printf(TEXT("Id=%4d Num=%2d Work=%5d ProgWork=%d"), Item.ID, Item.Num, Item.Work, Item.EquipWork);
}

float ULibDebug::GetPlayerSubGauge(const UObject* WorldContextObject, const ECharaStatusKind InKind) {
    auto* Status = MIADebugContext::Status(WorldContextObject);
    return Status ? Status->GetSubGaugeValue(InKind) : 0.f;
}

float ULibDebug::GetPlayerHp(const UObject* WorldContextObject) {
    auto* Status = MIADebugContext::Status(WorldContextObject);
    return Status ? Status->Life : 0.f;
}

int32 ULibDebug::GetPlayerExplorerLevel(const UObject* WorldContextObject, const bool bIsAbyss) {
    if (bIsAbyss) {
        auto* Status = MIADebugContext::Status(WorldContextObject);
        return Status ? Status->Attribute.ExplorerManager.Level : 1;
    }
    auto* Game = UMIAGameInstance::GetGameInstance();
    return Game ? Game->PlayerAttribute.ExplorerManager.Level : 1;
}

void ULibDebug::DrawDebugFan(const UObject* WorldContext, const FVector Center, float MinRadius, float MaxRadius, float Height, float StartAngle, float EndAngle, FLinearColor Color, float Duration) {
}

void ULibDebug::DebugDrawNavigationPath(const UObject* WorldContext, const UNavigationPath* Path, float Duration) {
}

void ULibDebug::DebugAreaCylinder(const UObject* WorldContext, AActor* Actor, float Radius, float Height, FLinearColor Color) {
}

void ULibDebug::AddAllItemsToBox() {
    auto* Game = UMIAGameInstance::GetGameInstance();
    if (!Game) return;
    auto* Flags = Game->GetFlagManager();
    auto& Box = Game->Itembox;
    constexpr int32 Capacity = 999;
    Box.Items.Reserve(Capacity);
    for (const int32 ID : UMIADatabaseFunctionLibrary::GetItemIdList()) {
        const auto Row = UMIADatabaseFunctionLibrary::GetMIAItemInfomation(ID);
        if (!Row.ID || Row.Gid == INDEX_NONE || Row.Kind == EItemKind::IK_Important ||
            Row.Kind2 == EItemKind::IK_Important) continue;
        const auto Item = UMIADatabaseFunctionLibrary::MakeMIAItem(ID, Row.MaxHave, INDEX_NONE);
        if (Box.Items.Num() >= Capacity && !Box.Items.ContainsByPredicate([&Item](const FMIAItem& Slot) {
            return Slot.ID == Item.ID && Slot.Work == Item.Work;
        })) continue;
        if (Box.Put(Item) && Flags) Flags->ObtainItemFlagOn(ID);
    }
}


