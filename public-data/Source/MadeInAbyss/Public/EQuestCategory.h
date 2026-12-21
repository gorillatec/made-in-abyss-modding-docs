#pragma once
#include "CoreMinimal.h"
#include "EQuestCategory.generated.h"

UENUM(BlueprintType)
enum class EQuestCategory : uint8 {
    QC_None,
    QC_Collection,
    QC_Subjugation,
    QC_Survey,
    QC_Special,
    QC_Search,
    QC_Delivery,
    QC_HigherWhistle,
    QC_Exploration,
    QC_ToDo,
    QC_Test,
    QC_Combat,
    QC_Survival,
    QC_SubjugationPickel,
    QC_SubjugationMachete,
    QC_SubjugationGun,
    QC_SubjugationBow,
};

