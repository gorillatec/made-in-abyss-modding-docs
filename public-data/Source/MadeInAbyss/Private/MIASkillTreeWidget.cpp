#include "MIASkillTreeWidget.h"
#include "Components/PanelWidget.h"
#include "MIASkillIconWidget.h"
#include "MIASkillLinkWidget.h"

UMIASkillTreeWidget::UMIASkillTreeWidget() {
    this->SubCategory = ESkillSubCategory::SSC_None;
}

UMIASkillIconWidget* UMIASkillTreeWidget::GetSkillIconWidget(const int32 ID) {
    return SkillIcons.FindRef(ID);
}

bool UMIASkillTreeWidget::CollectSkillIcons(const UPanelWidget* Panel) {
    SkillIcons.Reset();
    SkillLinks.Reset();
    if (!Panel) return false;
    TArray<const UPanelWidget*> Stack;
    Stack.Add(Panel);
    while (Stack.Num()) {
        const UPanelWidget* Node = Stack.Pop();
        for (int32 I = 0; I < Node->GetChildrenCount(); ++I) {
            auto* Child = Node->GetChildAt(I);
            if (auto* Icon = Cast<UMIASkillIconWidget>(Child)) SkillIcons.Add(Icon->skillId, Icon);
            else if (auto* Link = Cast<UMIASkillLinkWidget>(Child)) SkillLinks.Add(Link);
            else if (auto* Sub = Cast<UPanelWidget>(Child)) Stack.Add(Sub);
        }
    }
    return SkillIcons.Num() > 0;
}


