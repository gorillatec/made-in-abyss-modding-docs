#include "MIACharacterBlueprintLibrary.h"
#include "GameFramework/Actor.h"
#include "Components/SkeletalMeshComponent.h"
#include "MIAGameInstance.h"

UMIACharacterBlueprintLibrary::UMIACharacterBlueprintLibrary() {
}

int32 UMIACharacterBlueprintLibrary::GetAbyssCurseLevel() {
    const auto* Game = UMIAGameInstance::GetGameInstance();
    return Game ? FMath::Clamp(Game->GetStageFloorNo(), 1, 5) - 1 : 0;
}

void UMIACharacterBlueprintLibrary::CopyAppearance(AActor* SourceActor, AActor* destinationActor, bool bHeadLightAsAddParts) {
    if (!SourceActor || !destinationActor) return;
    TInlineComponentArray<USkeletalMeshComponent*> From(SourceActor), To(destinationActor);
    for (int32 I = 0; I < FMath::Min(From.Num(), To.Num()); ++I) {
        if (!bHeadLightAsAddParts && From[I]->ComponentHasTag(TEXT("HeadLight"))) continue;
        To[I]->SetSkeletalMesh(From[I]->SkeletalMesh);
        for (int32 J = 0; J < From[I]->GetNumMaterials(); ++J) To[I]->SetMaterial(J, From[I]->GetMaterial(J));
    }
}


