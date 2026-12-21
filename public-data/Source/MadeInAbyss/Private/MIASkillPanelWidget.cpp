#include "MIASkillPanelWidget.h"
#include "Components/PanelWidget.h"
#include "MIASkillIconWidget.h"
#include "MIASkillTreeWidget.h"
#include "MIASkillLinkWidget.h"

UMIASkillPanelWidget::UMIASkillPanelWidget() {
    this->PanelRef = NULL;
    this->ScrollAmount = 0.00f;
    this->bReverse = false;
}

bool UMIASkillPanelWidget::SetSkillState(const int32 ID, const ESkillPlateState State) {
    auto* Icon = GetSkillIconWidget(ID);
    if (!Icon) return false;
    const bool Result = Icon->SetPlateState(State);
    for (auto& Entry : SkillTrees) if (Entry.Value) {
        for (auto* Link : Entry.Value->SkillLinks) {
            if (!Link) continue;
            if (Link->TopSkillId == ID) Link->SetTopLink(State == ESkillPlateState::SPS_Mastery);
            if (Link->BtmSkillId == ID) Link->SetBottomLink(State == ESkillPlateState::SPS_Mastery);
        }
    }
    return Result;
}

bool UMIASkillPanelWidget::SetPanelScroll(const int32 ID) {
    auto* Icon = GetSkillIconWidget(ID);
    if (!Icon || !PanelRef) return false;
    auto Position = PanelRef->RenderTransform.Translation;
    const float Y = PanelRef->GetCachedGeometry().AbsoluteToLocal(Icon->GetCachedGeometry().GetAbsolutePosition()).Y;
    Position.Y = -FMath::Clamp(Y - 430.f, 0.f, FMath::Max(0.f,ScrollAmount));
    PanelRef->SetRenderTranslation(Position);
    OnEndedScroll.Broadcast();
    return true;
}

void UMIASkillPanelWidget::SetEndScrollTime(const float Time) {
    EndScrollTime = Time;
}

UMIASkillIconWidget* UMIASkillPanelWidget::GetSkillIconWidget(const int32 ID) {
    for (const auto& Entry : SkillTrees) {
        if (Entry.Value) if (auto* Icon = Entry.Value->GetSkillIconWidget(ID)) return Icon;
    }
    return nullptr;
}

void UMIASkillPanelWidget::GetPanelInfo(float& Height, float& PageHeight) const {
    Height = ScrollAmount + 860.f;
    PageHeight = 860.f;
}

float UMIASkillPanelWidget::GetPagePosition() const {
    return PanelRef ? FMath::Abs(PanelRef->RenderTransform.Translation.Y) : 0.f;
}

bool UMIASkillPanelWidget::CollectSkillTrees(const UPanelWidget* Panel) {
    PanelRef = const_cast<UPanelWidget*>(Panel);
    SkillTrees.Reset();
    if (!Panel) return false;
    for (int32 I = 0; I < Panel->GetChildrenCount(); ++I) {
        auto* Tree = Cast<UMIASkillTreeWidget>(Panel->GetChildAt(I));
        if (Tree) SkillTrees.Add(Tree->SubCategory, Tree);
    }
    return SkillTrees.Num() > 0;
}


