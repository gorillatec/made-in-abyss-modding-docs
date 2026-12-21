#include "MIAItem.h"

FMIAItem::FMIAItem() {
    this->ID = 0;
    this->Num = 0;
    this->Work = 0;
}

static_assert(sizeof(FMIAItem) == 16, "Expected the Win64 item stride");
