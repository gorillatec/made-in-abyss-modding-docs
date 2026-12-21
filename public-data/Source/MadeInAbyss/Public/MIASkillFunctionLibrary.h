#pragma once
#include "CoreMinimal.h"
#include "Kismet/BlueprintFunctionLibrary.h"
#include "ESkillEffectKind.h"
#include "ESkillKind.h"
#include "ESkillSubCategory.h"
#include "EWeaponKind.h"
#include "MIASkillFunctionLibrary.generated.h"

class UObject;

UCLASS(Blueprintable)
class MADEINABYSS_API UMIASkillFunctionLibrary : public UBlueprintFunctionLibrary {
    GENERATED_BODY()
public:
    UMIASkillFunctionLibrary();

    UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
    static void ReflectSkillEffect(const UObject* WorldContextObject, const ESkillEffectKind Effect, const bool bIsAbyss);
    
    UFUNCTION(BlueprintCallable)
    static void GetSkillKindIconId(const ESkillKind Kind, const int32 Rank, int32& IconId, bool& bShowRank);
    
    UFUNCTION(BlueprintCallable)
    static ESkillSubCategory ConvertWeaponKind2SkillSubCate(const EWeaponKind WpKind);
    
    UFUNCTION(BlueprintCallable)
    static ESkillKind ConvertWeaponKind2SkillKind(const EWeaponKind WpKind);
    
};

