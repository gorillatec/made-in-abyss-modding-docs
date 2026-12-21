//*****************************************************************************
//	Map14 2nd Layer / Inverted Arbor
//
//	MIA_3_024 Subquest arc: Ecology Survey
//	MIA_4_029 Character Quest arc Letter to Laffi
//*****************************************************************************
import Scenario.Deep.DeepEventBase;

class DeepEvent14 : DeepEventBase
{
//*****************************************************************************
//	Common process
//*****************************************************************************
	//*************************************************************************
	//	variable
	//*************************************************************************
	// MIA_4_029_10Entrusted with a letter by Hablog
	private		UASPreloadActor		TalkHabolg;		// Habo
	//*************************************************************************
	//	Setup at level start
	//*************************************************************************
	void OnLevelSetup(const int EvNo) override
	{
		// MIA_4_029_10Entrusted with a letter by Hablog
		if(Chr4029_IsActive(0))
		{
			// Habo
			TalkHabolg = Adv.PreloadTalkActor("0100Habolg", "EV", n"EvPos_C402910");
		}

		// MIA_3_024_20Ecological survey of the unexplored region ended
		// MIA_3_024_30Report on the ecological survey of the unexplored region
		if(Sub3024_IsActive(1) || Sub3024_IsActive(2))
		{
			// Add enemy sublevel loading
			LoadEnemiesLevel("_S302420");
			// Sublevel loading
			Adv.LoadSubLevels(SubLevelList);
		}
	}
	//*************************************************************************
	//	Update event state
	//*************************************************************************
	void UpdateEvent() override
	{
		//---------------------------------------------------------------------
		//	Setup character for conversation
		//---------------------------------------------------------------------
		// MIA_4_029_10Entrusted with a letter by Hablog
		if(TalkHabolg != nullptr) TalkHabolg.Show();

		Adv.StoreTalkActorShowFlag();

		Super::UpdateEvent();
	}
	//*************************************************************************
	//	Exclamation mark and collision settings
	//*************************************************************************
	void UpdateCautionAndCollision()
	{
		// Habo's exclamation mark settings
		if(TalkHabolg != nullptr) TalkHabolg.ShowCaution(EventStatus.GetCautionType(14, 100), false);

		// MIA_4_029_10Entrusted with a letter by Hablog
		if(Chr4029_IsActive(0)) EnableCollisionFromFindTag(n"EvOverlap_C402910");
	}
	//*************************************************************************
	//	Overlap event
	//*************************************************************************
	bool OverlapEvent(const int EvNo, const int CallEvNo) override
	{
		// MIA_4_029_10Entrusted with a letter by Hablog
		if(CallEvNo == 402910 && Chr4029_IsActive(0)) OnExecEvent(n"Chr402910_TalkHabolg");

		// Call parent function
		return Super::OverlapEvent(EvNo, CallEvNo);
	}
	//*************************************************************************
	//	Enemy death in territory
	//*************************************************************************
	void OnEnemyDeathEvent(const int EvNo, const FName Tag, const int EnemyID) override
	{
		// 5End the survey after defeating them
		if(Tag == n"Sub3024" && Sub3024_IsActive(1))
		{
			Adv.SetQuestValue(58);
			if(Adv.GI.GetOrderQuestWork(58, 0) == 5)
			{
				OnExecEvent(n"Sub302420_Adv");
			}
		}
	}
//*****************************************************************************
//	MIA_3_024 Subquest arc: Ecology Survey
//*****************************************************************************
	//*************************************************************************
	//	MIA_3_024_20Ecological survey of the unexplored region ended
	//
	//	[Condition]: [Blue Whistle] (full-fledged) or higher -> can dive as far as the 2nd Layer
	//	[Location]: Abyss * Layer, *Undecided* (<- both the layer and the place are undecided)
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: In some form, this quest's ecological survey is finished
	//	 It is assumed that this event occurs when the game requirements are cleared.
	//*************************************************************************
	void Sub302420_Adv()
	{
		if(!IsAliveAndIdle()) return;
		auto Ctrl = Adv.OnBeginEvent();

		// Create switcher
		Ctrl.CreateSwitcher(1, 12, n"EvCam_S302420_C1");

		Adv.WarpPlayer(n"EvPos_S302420");
		Ctrl.SwitchCamera(1, false);

		// Show the player and supporter
		Adv.ShowParty(true);
		pause(); pause(); Adv.FadeIn();

		// Quest achieved: Ecology Survey
		Adv.QuestAchieved(58);

		Msg(3024014); // [Information] It appears the survey of the primeval creatures in the requested unexplored region is finished.
		Msg(3024015); // [Information] Return to the Cave Raider Guild to report your findings.

		SetEvVal(EEventValue::SUB_BIOLOGICAL_RESEARCH, 2);

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.OnEndEvent();
	}
//*****************************************************************************
//	MIA_4_029 Character Quest arc Letter to Laffi
//*****************************************************************************
	//*************************************************************************
	//	MIA_4_029_10Entrusted with a letter by Hablog
	//
	//	[Condition]: [Blue Whistle] (full-fledged) or higher -> can dive as far as the 2nd Layer
	//			:MIA_4_028White Whistle Enthusiast cleared
	//	[Location]: Abyss 2nd Layer - *Undecided*
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: There is some kind of in-game destination display, and up to there
	//	 It is assumed this event occurs when the player moves there under player control.
	//*************************************************************************
	void Chr402910_TalkHabolg()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer(false, -1.f);
		auto Habolg = Ctrl.SpawnActor(100, "0100Habolg", true, 0.8f);
		Habolg.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 12, n"EvCam_C402910_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Habolg);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Habolg.LookAtCamera(true).Facial("Idle.Happy_EyeOpen");
		pause(); pause(); Adv.FadeIn();

		Msg(4029001); // [???] ...Oh!\n{NAME}Ain't it!

		Ctrl.ExecSeq(SeqIn(Player, Habolg), SeqLookAt(Habolg, Player));
		Habolg.Facial("Idle.Normal");

		Msg(4029002); // [Habo] Do you plan to return to Orth after this?

		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// Popup: Habo's letter(4903)
		auto Pic2034 = Ctrl.SpawnPicture(2034, true).In();

		Msg(4029003); // [Habo] Then I've got a favor to ask. I want you to deliver a letter to Laffi.

		Pic2034.WaitAnime().Out();

		Msg(4029004); // [Habo] I won't be able to return to Orth for a while yet. So, will you do it?

		// Protagonist nods.
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		Habolg.PlayAnim(10).Facial("Idle.Happy_EyeOpen");

		Msg(4029005); // [Habo] Thanks. I figured if it was you, you'd take it on. Ha ha ha!

		// C007 ---------------------------------------------------------------
		// Hablog holds out a letter.
		Adv.MsgClose();
		Habolg.PlayAnim(0).PlayAnim(9, bLoop: false).Facial("Idle.Normal");
		Adv.Wait(2.f);

		// Accept quest: Letter to Laffi
		Adv.QuestOrders(79);
		// Add item: Habo's letter
		MIAStatus::PlayerAddItem(4903, 1, true);

		// C008 ---------------------------------------------------------------
		Habolg.WaitAnime().PlayAnim(10).Facial("Idle.Happy_EyeOpen");

		Msg(4029006); // [Habo] Well then, I'm counting on you! Partner!

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// Delete Habo
		Adv.DestroyPreloadActor(TalkHabolg);
		TalkHabolg = nullptr;

		SetEvVal(EEventValue::CHR_HABOLG_LETTER, 1);

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.OnSaveAndEndEvent();
	}

}; // class DeepEvent14
