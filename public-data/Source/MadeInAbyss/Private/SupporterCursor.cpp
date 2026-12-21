#include "SupporterCursor.h"

USupporterCursor::USupporterCursor() {
}

void USupporterCursor::SetFlag(const int32 Index, const bool bOnOff) {
    if (Index < 0 || !Flags.IsValidIndex(Index / 32)) return;
    const uint32 Bit = 1u << (Index & 31);
    if (bOnOff) Flags[Index / 32] |= Bit;
    else Flags[Index / 32] &= ~Bit;
}

bool USupporterCursor::IsSelect(const int32 Index) const {
    return Index >= 0 && Flags.IsValidIndex(Index / 32) && (Flags[Index / 32] & (1u << (Index & 31))) != 0;
}

int32 USupporterCursor::GetPageMax() const {
    return Pages;
}

int32 USupporterCursor::GetNowPage() const {
    return Current;
}


