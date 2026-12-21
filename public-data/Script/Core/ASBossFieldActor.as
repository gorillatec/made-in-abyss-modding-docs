//*****************************************************************************
//	Boss battle wall effect
//*****************************************************************************
import Core.ASEventUtils;
//*****************************************************************************
//	Boss battle wall effect class
//*****************************************************************************
class AASBossFieldActor : AActor
{
	/** RootComponent */
	UPROPERTY(DefaultComponent, RootComponent)
	USceneComponent RootSceneComponent;

	/** Wall static mesh */
	UPROPERTY(DefaultComponent)
	UStaticMeshComponent Mesh;

	/** Wall effect */
	UPROPERTY(DefaultComponent)
	UNiagaraComponent Effect;

	/** Wall radius */
	UPROPERTY(BlueprintReadWrite, Category = "MIA")
	float Radius = 500.f;

	/** Show wall */
	UFUNCTION(BlueprintEvent)
	void BossWallIn() {}

	/** Erase wall */
	UFUNCTION(BlueprintEvent)
	void BossWallOut() {}

}; // class AASBossFieldActor : AActor

/**
 * Show or hide the boss battle wall
 *
 * @param Tag   Tag name
 * @param Flag  trueShow if true
 */
void ShowBossWall(const FName& Tag, const bool Flag = true)
{
	auto Actor = FindTargetPoint(Tag);
	if(Actor == nullptr) return;

	auto Wall = Cast<AASBossFieldActor>(Actor);
	if(Wall == nullptr) return;

	if(Flag) Wall.BossWallIn();
	else	 Wall.BossWallOut();
}
