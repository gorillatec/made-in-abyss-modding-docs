#include "MIACliffStaggerBackComponent.h"

UMIACliffStaggerBackComponent::UMIACliffStaggerBackComponent(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->bCliffEdge = false;
    this->bEnableStaggerBack = true;
    this->DetectCliffEdge_ForwardLength1 = 40.00f;
    this->DetectCliffEdge_ForwardLength2 = 70.00f;
    this->DetectCliffEdge_DownwardLength = 215.00f;
    this->ForwardMove_ForwardLength = 80.00f;
    this->ForwardMove_Radius = 30.00f;
    this->DetectWall_ForwardLength = 50.00f;
    this->DetectWall_DownwardLength = 150.00f;
    this->DetectWall_Radius = 1.00f;
    this->RefClimbWallComponent = NULL;
}

bool UMIACliffStaggerBackComponent::CheckFloor() const {
    return false;
}


