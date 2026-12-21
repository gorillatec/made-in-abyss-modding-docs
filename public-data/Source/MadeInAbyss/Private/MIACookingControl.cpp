#include "MIACookingControl.h"
#include "MIADatabaseFunctionLibrary.h"
#include "MIAGameInstance.h"
#include "MIAFlagManagerSubsystem.h"
#include "MIACharacterStatus.h"

UMIACookingControl::UMIACookingControl() {
    this->RecipeReleaseFlags.AddDefaulted(16);
}

bool UMIACookingControl::IsReleasedRecipe(const int32 ID) const {
    const int32 Index = UMIADatabaseFunctionLibrary::GetCookingRecipeIndex(ID);
    return Index >= 0 && RecipeReleaseFlags.IsValidIndex(Index / 8) && (RecipeReleaseFlags[Index / 8] & (1u << (Index & 7))) != 0;
}

void UMIACookingControl::Initialize(UMIACharacterStatus* InStatus, const bool bInIsAbys) {
    CookStatus = InStatus;
    bInAbyss = bInIsAbys;
    RecipeReleaseFlags.Reset();
    if (auto* Game = UMIAGameInstance::GetGameInstance()) {
        if (const auto* Flags = Game->GetFlagManager()) RecipeReleaseFlags = Flags->RecipeReleaseFlags;
    }
}

void UMIACookingControl::GetRecoverySubgaugeInfo(const FMIACookingRecipeInfo Info, const ECharaStatusKind Kind, float& Value, float& Rate, float& Predict) {
    Value = Rate = 0.f;
    Predict = 1.f;
    const float Delta = Kind == ECharaStatusKind::CSK_Satiety ? Info.RecoverySatiety
        : Kind == ECharaStatusKind::CSK_Stamina ? Info.RecoveryStamina : 0.f;
    if (auto* Status = CookStatus.Get()) {
        if (bInAbyss) Status->GetStatusInfo(Kind, Value, Rate);
        Status->GetRecoveryInfo(Kind, Delta, bInAbyss, Value, Predict);
    }
}

void UMIACookingControl::GetRecoveryLifeInfo(const FMIACookingRecipeInfo Info, float& Value, float& MaxValue, float& Rate, float& Predict) {
    Value = Rate = 0.f;
    MaxValue = Predict = 1.f;
    if (!CookStatus.IsValid()) return;
    MaxValue = CookStatus->GetMaxLife();
    if (bInAbyss) Value = CookStatus->Life;
    if (MaxValue > 0.f) {
        Rate = Value / MaxValue;
        Predict = FMath::Clamp((Value + Info.RecoveryLife) / MaxValue, 0.f, 1.f);
    }
}

TArray<int32> UMIACookingControl::GetRecipetList() const {
    TArray<int32> Result;
    for (const auto& Row : UMIADatabaseFunctionLibrary::ReadRows<FMIACookingRecipeInfo>(TEXT("CookingRecipe"))) {
        if (IsReleasedRecipe(Row.ID)) Result.Add(Row.ID);
    }
    return Result;
}


