#include "MIADebugFlag.h"

FMIADebugFlag::FMIADebugFlag() {
    this->bShowGameplayTag = false;
    this->bShowMapEnvironment = false;
    this->bHideWidget = false;
    this->bRecvDamage1 = false;
    this->bSendDamage1 = false;
    this->bSendDamageFull = false;
    this->bSkipCalculate = false;
    this->SendAbnormal = 0;
    this->bShowEnemyName = false;
    this->bPauseEnemyAI = false;
    this->bStopRandomSpawn = false;
    this->bShowRisingLoad = false;
    this->bShowPlayerPosition = false;
    this->bShowFloorMaterial = false;
    this->bShowCollision = false;
    this->bShowHitCollision = false;
    this->bShowNavMesh = false;
    this->bShowMovePath = false;
    this->bShowMoveAimming = false;
    this->bShowMoveTarget = false;
    this->bShowSneakingInfo = false;
    this->bShowTerritory = false;
    this->bShowSpawnInfo = false;
    this->bDontSpawn = false;
    this->Supporter1 = 0;
    this->Supporter2 = 0;
    this->EventNo = 0;
    this->PlayCount = 0;
    this->BackpackWeight = 0.00f;
    this->FishingBaitItemId = 0;
    this->BulletItemId = 0;
    this->ArrowItemId = 0;
    this->AbyssCurseLevel = 0;
    this->AbyssCurseWhistleRank = 0;
    this->bShowRopeLength = false;
    this->bRegMode = false;
    this->bMiningPointsUnlimited = false;
    this->bIgnoreGimmickItem = false;
}

