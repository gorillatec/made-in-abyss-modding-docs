//*****************************************************************************
//	Map event base
//*****************************************************************************
import Core.ASEventLevelActor;
//*****************************************************************************
//	Map event base class
//*****************************************************************************
class MapEventBase : AASEventLevelActor
{
	//*************************************************************************
	//	Setup at level start
	//*************************************************************************
	void OnLevelSetup() override
	{
		// Call parent function(required)
		Super::OnLevelSetup();

		auto OverlapBox = Cast<UClass>(FindObject(
			"/Game/MadeInAbyss/Core/Event/BP_EventOverlappedToBox.BP_EventOverlappedToBox_C"
		));

		// Piton platform
		SpawnTutorialOverlap(421, "BP_GM_HakenFoundation", OverlapBox);
	}
	//*************************************************************************
	//	Menu display
	//*************************************************************************
	protected void OpenMenu(const FString& InName, const bool bIsFade)
	{
		// Forbid menu
		PC.bMenuOpenBan = true;

		auto Ctrl = OnBeginEvent(bIsFade, true, true);

		// Open the item box
		if(InName == "ItemBoxMenu")
		{
			RemoteEvent(n"OnItemBoxOpen");
			wait(50.f);
		}

		auto Loader = CreateBlockLoader();
		Loader.Add(FString::Printf(
			"/Game/MadeInAbyss/Core/Event/BP_%s.BP_%s_C",
			InName, InName
		));
		Loader.SyncLoad();

		auto Actor = SpawnActor(Loader.GetUClass(0));
		while(!Actor.bHidden) pause();
		Actor.DestroyActor();

		// Close the item box
		if(InName == "ItemBoxMenu")
		{
			RemoteEvent(n"OnItemBoxClose");
			wait(50.f);
		}

		OnEndEvent(bIsFade);

		// Allow menu
		PC.bMenuOpenBan = false;
	}
	//*************************************************************************
	//	Create an overlap for the tutorial
	//*************************************************************************
	private void SpawnTutorialOverlap(
		const int TutorialID,
		const FString GimmickName,
		UClass OverlapClass
	) {
		if(!IsShowedTutorial(TutorialID)) return;

		// Get gimmick class
		auto GimmickClass = Cast<UClass>(FindObject(FString::Printf(
			"/Game/MadeInAbyss/Placeables/Gimmicks/%s.%s_C",
			GimmickName, GimmickName
		)));
		if(GimmickClass == nullptr) return;

		// Search for the gimmick
		TArray<AActor> GimmickActors;
		Gameplay::GetAllActorsOfClass(GimmickClass, GimmickActors);

		// 
		for(auto Gimmick : GimmickActors)
		{
			PrintLog(">>>> " + Gimmick.GetName() + " / " + Gimmick.GetActorLocation());

			auto Actor = Cast<UASEventOverlapBase>(SpawnActor(
				OverlapClass,
				Gimmick.GetActorLocation(),
				Gimmick.GetActorRotation(),
				NAME_None,
				false
			));
			Actor.SetupTutorial(TutorialID);
		}
	}

}; // class MapEventBase
