#include "MIAItemInfomation.h"

FMIAItemInfomation::FMIAItemInfomation() {
    this->ID = 0;
    this->SortId = 0;
    this->Index = 0;
    this->Gid = 0;
    this->IconId = 0;
    this->Kind = EItemKind::IK_Not;
    this->Kind2 = EItemKind::IK_Not;
    this->Grade = 0;
    this->Offensive = 0.00f;
    this->AbnormalState = EMonsAbnormalState::MAS_None;
    this->OccurAbnormal = 0.00f;
    this->Defensive = 0.00f;
    this->OccurCritical = 0.00f;
    this->MaxHave = 0;
    this->Weight = 0;
    this->Retailers = ERetailersKind::RK_None;
    this->Price = 0;
    this->ReleaseCondition = 0;
    this->GeneralValue = 0.00f;
    this->Property = 0;
    this->AccessorySlot = 0;
    this->bPictureBook = false;
    this->SlotCategory = ESlotCategory::SCA_None;
    this->RelicExp = 0;
}

