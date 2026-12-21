#include "MIASpawnReinforce.h"

AMIASpawnReinforce::AMIASpawnReinforce(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {
    this->StartInhabitNum = 5;
    this->SpawnMax = 0;
    this->RefillConditions = 2;
    this->RefillNum = 1;
    this->RareEnemy = NULL;
    this->RareEnemyRate = 0.00f;
}


