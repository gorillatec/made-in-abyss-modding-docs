#include "MIAQuestInfo.h"

FMIAQuestInfo::FMIAQuestInfo() {
    this->ID = 0;
    this->SortId = 0;
    this->ClearedId = 0;
    this->Whistle = EWhistleRank::WR_None;
    this->Kind = EQuestKind::QK_None;
    this->Category = EQuestCategory::QC_None;
    this->Terms = EQuestTerms::QT_ExplorationUnion;
    this->bRepeatFlg = false;
    this->KindIcon = EQuestKindIcon::QKI_Main;
    this->MapNo = 0;
    this->SurveyCount = 0;
    this->RewardMoney = 0;
    this->RewardExperiences = 0;
    this->ClientId = 0;
}

