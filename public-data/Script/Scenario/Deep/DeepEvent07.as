//*****************************************************************************
//	Map07 1st Layer / Stone Ark
//
//	MIA_3_022 Subquest arc: Mail Balloon
//	MIA_4_041 Character Quest arc: Fight
//*****************************************************************************
import Scenario.Deep.DeepEventBase;

class DeepEvent07 : DeepEventBase
{
//*****************************************************************************
//	Common process
//*****************************************************************************
	//*************************************************************************
	//	Setup at level start
	//*************************************************************************
	void OnLevelSetup(const int EvNo) override
	{
		// Before clearing the quest 2-person material search, forbid random silkfang placement
		if(!Adv.IsClearedQuest(39)) Adv.bStopRandomSpawn = true;

		// Big Gondola out of order?
		EnableCollisionFromFindTag(n"Travel0400", !Sub3023_IsActive(1), bSetHidden:true);
	}
	//*************************************************************************
	//	Exclamation mark and collision settings
	//*************************************************************************
	void UpdateCautionAndCollision()
	{
		// MIA_3_022_10Discover a fallen Mail Balloon
		EnableCollisionFromFindTag(n"EvOverlap_S302210", Sub3022_IsActive(0), EMIACautionEnum::Sub);
		EnableCollisionFromFindTag(n"EvTelegramShip", Sub3022_IsActive(0), bSetHidden: true);

		// MIA_4_041_10Arrive at the 2nd checkpoint
		if(Chr4040_IsActive(2)) EnableCollisionFromFindTag(n"EvOverlap_C404110", true, EMIACautionEnum::Main);
	}
	//*************************************************************************
	//	Overlap event
	//*************************************************************************
	bool OverlapEvent(const int EvNo, const int CallEvNo) override
	{
		// MIA_3_022_10Discover a fallen Mail Balloon
			 if(CallEvNo == 302210 && Sub3022_IsActive(0)) OnExecEvent(n"Sub302210_Adv");
		// MIA_4_041_10Arrive at the 2nd checkpoint
		else if(CallEvNo == 404110 && Chr4040_IsActive(2)) OnExecEvent(n"Chr404110_Adv");

		// Call parent function
		return Super::OverlapEvent(EvNo, CallEvNo);
	}
	//*************************************************************************
	//	Enemy death in territory
	//*************************************************************************
	void OnEnemyDeathEvent(const int EvNo, const FName Tag, const int EnemyID) override
	{
		// While quest Tachikanata is accepted
		if(!Adv.IsClearedQuest(159) && (EnemyID == 1020))
		{
			Adv.SetQuestValue(159, 0);
			if(Adv.GI.GetOrderQuestWork(159, 0) == 1)
			{
				Adv.QuestAchieved(159);
			}
		}
	}
//*****************************************************************************
//	MIA_3_022 Subquest arc: Mail Balloon
//*****************************************************************************
	//*************************************************************************
	//	MIA_3_022_10Discover a fallen Mail Balloon
	//
	//	[Condition]: [Red Whistle] (Apprentice) or higher -> can dive as far as the 1st Layer
	//	[Location]: Abyss 1st Layer, fairly early on
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: Near the start of the Abyss 1st Layer, when you arrive at the set area,
	//	 This event occurs.
	//*************************************************************************
	void Sub302210_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Create switcher
		Ctrl.CreateSwitcher(1, 34, n"EvCam_S302210_C1");

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		pause(); pause(); Adv.FadeIn();

		Msg(3022001); // [Information]{NAME}found the wreckage of a fallen Mail Balloon.

		// Popup: Mail Balloon letter(4906)
		auto Pic2033 = Ctrl.SpawnPicture(2033, true).In();

		Msg(3022002); // [Information] Looking inside, a letter a Cave Raider addressed to their family had been left behind.
		Msg(3022003); // [Information]{NAME}for now, decided to deliver this letter to the Cave Raider Guild.

		Adv.MsgClose();
		Pic2033.Out().WaitAnime();
		Ctrl.DestroyPicture(Pic2033);

		// Accept quest: Cave Raider's Letter
		Adv.QuestOrders(57);
		// Add item: Mail Balloon letter
		MIAStatus::PlayerAddItem(4906, 1, true);

		Adv.MsgClose();
		Adv.BlackFadeOut();

		SetEvVal(EEventValue::SUB_TELEGRAM_SHIP, 1);

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.OnSaveAndEndEvent();
	}
//*****************************************************************************
//	MIA_4_041 Character Quest arc: Fight
//*****************************************************************************
	//*************************************************************************
	//	MIA_4_041_10Arrive at the 2nd checkpoint
	//
	//	[Condition]: [Red Whistle] (Apprentice) -> Can dive to the 1st Layer
	//			: or
	//			: Blue Whistle (full-fledged) -> can delve to the 2nd Layer
	//			:MIA_2_003_80Return to the Orphanage cleared
	//			:MIA_2_007_50Accept Moon Whistle promotion quest, not cleared
	//	[Location]: Abyss 1st Layer, *Undecided* (deeper than the 1st point)
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: There is some kind of in-game destination display, and up to there
	//	 It is assumed this event occurs when the player moves there under player control.
	//
	//	* As an exceptional trigger condition, once Moon Whistle or above,
	//	 Set this event so it does not trigger.
	//*************************************************************************
	void Chr404110_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent(false);
		Adv.Widget.EventBeltIn();

		// Settle quest: 2nd checkpoint
		Adv.QuestClear(76);
		Adv.StopBgm();

		// Character loading
		auto Nat      = Ctrl.SpawnActor(160, "0160Nat",      true,  1.f);
		auto Dorothea = Ctrl.SpawnActor(390, "0391Dorothea", true, -1.f);
		Dorothea.PlayAnimNo = 0;

		Adv.BlackFadeOut();
		Adv.Wait(1.f);

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam_C404110_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Nat);
		Ctrl.BindSwitcher(1, Dorothea);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Dorothea.LookAt(Nat).Facial("Idle.Happy_EyeOpen");
		Nat.LookAt(Dorothea, true);
		Adv.Wait(0.5f);
		pause(); pause(); Adv.FadeIn();
		Dorothea.PlayAnim(8).Facial("Idle.Happy");

		Msg(4041001); // [Dorothea] ...Hey, hey, Senior Nat!

		// C003 ---------------------------------------------------------------
		Dorothea.Facial("Idle.Normal");

		Msg(4041002); // [Dorothea] Please tell me all kinds of things about Senior Riko!

		// C004 ---------------------------------------------------------------
		Adv.PlayBgm(30); // Daily Life 3
		Dorothea.PlayAnim(0);
		Nat.PlayAnim(5, bLoop: false);

		Msg(4041003); // [Nat] What a pain...

		// C005 ---------------------------------------------------------------
		Dorothea.PlayAnim(2).Facial("Idle.Amazed");

		Msg(4041004); // [Dorothea] Hey! A cute junior went to the trouble of asking you!

		// C006 ---------------------------------------------------------------
		Dorothea.Facial("Idle.Normal");
		Nat.StopAnim().PlayAnim(3).Facial("Idle.Amazed");

		Msg(4041005); // [Nat] Can't be helped.

		// C007 ---------------------------------------------------------------
		Nat.PlayAnim(0).Facial("Idle.Normal");

		Msg(4041006); // [Nat] Umm, Riko had a wide forehead, wore glasses, had pigtails, and was kind of a crybaby.

		// C008 ---------------------------------------------------------------
		Dorothea.PlayAnim(8);

		Msg(4041007); // [Dorothea] Is that so?

		// C009 ---------------------------------------------------------------
		Nat.PlayAnim(7);

		Msg(4041008); // [Nat] Oh, and...

		// C010 ---------------------------------------------------------------
		Nat.Facial("Idle.Happy");

		Msg(4041009); // [Nat] ...It was... smooth...

		// C011 ---------------------------------------------------------------
		Nat.Facial("Idle.Normal");
		Dorothea.PlayAnim(0);

		Msg(4041010); // [Dorothea] What?

		// C012 ---------------------------------------------------------------
		Nat.PlayAnim(0).Facial("Idle.Amazed");

		Msg(4041011); // [Nat] Well, you know...

		// C013 ---------------------------------------------------------------
		Dorothea.PlayAnim(8).Facial("Idle.Happy");
		Nat.Facial("Idle.Normal");

		Msg(4041012); // [Dorothea] Oh, I see! So your skin was smooth!

		// C014 ---------------------------------------------------------------
		Dorothea.PlayAnim(0).Facial("Idle.Happy_EyeOpen");
		Nat.PlayAnim(3).Facial("Idle.Painful");

		Msg(4041013); // [Nat] Mm, well, something like that...

		Dorothea.PlayAnim(0);
		Dorothea.Facial("Idle.Normal");

		Msg(4041014); // [Dorothea] Huh...? What's wrong, Senior Nat?

		// C016 ---------------------------------------------------------------
		Dorothea.PlayAnim(15).Facial("Idle.Amazed");

		Msg(4041015); // [Dorothea] Your face is red, but could it be...

		// C017 ---------------------------------------------------------------
		Dorothea.PlayAnim(9).Facial("Idle.Happy");
		Nat.PlayAnim(0).Facial("Idle.Normal");

		Msg(4041016); // [Dorothea] Maybe you actually like Senior Riko.

		// C018 ---------------------------------------------------------------
		Dorothea.Facial("Idle.Normal");
		Nat.PlayAnim(17).Facial("Idle.Angry");

		Msg(4041017); // [Nat] Y-y-you... you idiot!!!
		Msg(4041018); // [Nat] You idiot!

		// C020 ---------------------------------------------------------------
		Dorothea.PlayAnim(8);

		Msg(4041019); // [Nat] Why would I...
		Msg(4041020); // [Nat] There's no way!!!

		// C022 ---------------------------------------------------------------
		Dorothea.PlayAnim(1).Facial("Idle.Amazed");
		Nat.PlayAnim(2).Facial("Idle.Normal");

		Msg(4041021); // [Dorothea] Ehhh? That's fishy.

		// C023 ---------------------------------------------------------------
		Dorothea.PlayAnim(8);
		Dorothea.Facial("Idle.Normal").LookAtCamera();

		Msg(4041022); // [Dorothea] ...Hey,{NAME}. Don't you think it's suspicious too?

		// C024 ---------------------------------------------------------------
		Dorothea.PlayAnim(0);
		Nat.PlayAnim(0).Facial("Idle.Angry").LookAtCamera();

		Msg(4041023); // [Nat] I'm telling you, that's not it!\n{NAME}you're with me, right?

		int sel = Choice(
			// [Choice 1] Side with Nat.
			4041024,
			// [Choice 2] Side with Dorothea.
			4041025
		);

		// [Choice 1] Side with Nat.
		if(sel == 0)
		{
			// C025 -----------------------------------------------------------
			Nat.PlayAnim(0).PlayAnim(4, bLoop: false).Facial("Idle.Happy");

			Msg(4041026); // [Nat] See, right? I knew you got it!

			// C026 -----------------------------------------------------------
			Dorothea.PlayAnim(5, bLoop: false);

			Msg(4041027); // [Dorothea] Eh! What a boring reaction!

			// C027 -----------------------------------------------------------
			Dorothea.StopAnim().PlayAnim(3).Facial("Idle.Sad").NoLook();
			Nat.StopAnim().Facial("Idle.Normal").LookAt(Dorothea);

			Msg(4041028); // [Dorothea] And here I thought I'd finally get to hear about Riko's romance...
		}
		// [Choice 2] Side with Dorothea.
		else if(sel == 1)
		{
			// C028 -----------------------------------------------------------
			Dorothea.PlayAnim(7).Facial("Idle.Happy");

			Msg(4041029); // [Dorothea] See? See?

			// C029 -----------------------------------------------------------
			Dorothea.PlayAnim(1).Facial("Idle.Happy_EyeOpen");
			Nat.PlayAnim(17).Facial("Idle.Angry");

			Msg(4041030); // [Nat] Hey,{NAME}! Whose side are you on!

			// C030 -----------------------------------------------------------
			Dorothea.Facial("Idle.Amazed").LookAt(Nat);

			Msg(4041031); // [Dorothea] What ally...

			// C031 -----------------------------------------------------------
			Dorothea.PlayAnim(8).Facial("Idle.Happy");
			Nat.PlayAnim(0).Facial("Idle.Painful").LookAt(Dorothea);

			Msg(4041032); // [Dorothea] Seeing Senior Nat's reaction, anyone would think so.
		}

		// C032 ---------------------------------------------------------------
		Dorothea.PlayAnim(0).Facial("Idle.Normal").LookAt(Nat);
		Nat.PlayAnim(2).Facial("Idle.Angry").LookAt(Dorothea);

		Msg(4041033); // [Nat] Shut up! I said knock it off!
		Msg(4041034); // [Nat] More importantly, take cave raiding seriously!

		// C034 ---------------------------------------------------------------
		Dorothea.Facial("Idle.Amazed");
		Nat.PlayAnim(0);

		Msg(4041035); // [Nat] Come on! Let's move on!

		// Accept quest: 3rd checkpoint
		Adv.QuestOrders(77);

		SetEvVal(EEventValue::CHR_NAT, 3);

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.OnSaveAndEndEvent();
	}

}; // class DeepEvent07
