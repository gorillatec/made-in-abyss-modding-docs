//*****************************************************************************
//	Map event sample
//*****************************************************************************
import Core.ASEventLevelActor;
import Scenario.Sample.MapEventTestAct;
//*****************************************************************************
//	event
//*****************************************************************************
class MapEventTest : AASEventLevelActor
{
	//*************************************************************************
	//	variable
	//*************************************************************************

	//*************************************************************************
	//	PCModel change flag
	//*************************************************************************
	UFUNCTION(BlueprintEvent)
	void Change_Costume() {}

	UFUNCTION(BlueprintEvent)
	void Change_Reg() {}

	/*
	NPCWhen you want to check walking, skeleton options > Show retargeting options
	@00Right-click > Recursively Set Translation Retargeting Skeleton
	base-PelvisobjectAnimationScaledSet to
	SeekerofBS_Seeker_M_IdleWalkRunthe motions insideNPCReplace with idle and movement

	OnLevelSetup() of Change_Costume() Uncomment the map's persistent level'sBPin,MIACharacterAppearanceOf the created Face toNPCAfter the check of entering the number is doneGitdiscard the changes to restore it, and do not commit
	*/

	//*************************************************************************
	//	Setup at level start
	//*************************************************************************
	void OnLevelSetup() override
	{
Print("========================================== Map_Event_Test");

		GI.PlayMapNo = 0;

		auto EvNo = GI.PlayEventNo;

		EventScript = MapEventTestAct();

Print("========================================== EvNo = " + EvNo);

		//PCModel change flag
//		Change_Costume(); //Comment out if not checking.

		Change_Reg();

		// Call parent function(required)
		Super::OnLevelSetup();
	}
}; // class MapEventTest : AASEventLevelActor
