//*****************************************************************************
//	Map60 city of Orth
//
//	MIA_2_008 "DeepArc Best Friend 7
//	MIA_3_002 Side Quest arc Relic Collector: Part 2
//	MIA_3_003 Side Quest arc Relic Collector: Part 3
//	MIA_3_013 Subquest arc: Cave Raider's Pride 2
//	MIA_3_018 Subquest arc: Poison Research
//	MIA_3_022 Subquest arc: Mail Balloon
//	MIA_3_023 Subquest arc: Move! Gondola
//	MIA_3_024 Subquest arc: Ecology Survey
//	MIA_3_026 Subquest arc: Legendary Recipe
//	MIA_4_027 Character Quest arc: Black Whistle Habo
//	MIA_4_028 Character quest arc: White Whistle Enthusiast
//	MIA_4_029 Character Quest arc Letter to Laffi
//	MIA_4_030 Character quest arc: Laffi 1
//	MIA_4_031 Character Quest arc: Laffi 2
//	MIA_4_032 Character quest arc: Laffi 3
//	MIA_4_033 Character quest arc: Laffi 4
//	MIA_4_034 Character quest arc: Laffi 5
//	MIA_4_049 Character Quest arc: Caravan Fleet 1
//	MIA_4_050 Character Quest arc: Caravan Fleet 2
//*****************************************************************************
import Scenario.Deep.DeepEventBase;

class DeepEvent60 : DeepEventBase
{
//*****************************************************************************
//	Common process
//*****************************************************************************
	//*************************************************************************
	//	Loading complete at level start
	//*************************************************************************
	bool OnLevelLoaded(const int EvNo, const bool bIsLoadGame) override
	{
		if(EvNo == 200101)
		{
			Adv.GI.PlayEventNo = 201010;
			SetEvFlag(EEventFlag::CLEAR_GAME, false);

			// Item encyclopedia: White Whistle
			Adv.GI.GetFlagManager().ObtainItemFlagOn(4312);

			if(true
				// Riko arc is already cleared
				&& GetEvFlag(EEventFlag::CLEAR_CHR_RIKO)
				// Reg arc is not cleared
				&& !GetEvFlag(EEventFlag::CLEAR_CHR_REG)
			) {
				// Open the Reg arc
				SetEvVal(EEventValue::CHR_REG, 0);
			}

			// MIA_4_039To Ozen in progress
			if(Chr4039_IsActive(1, 40))
			{
				// Make Jiruo a supporter
				Adv.AddEventSupporter(3);
			}

			Adv.WarpPlayer(n"PlayerStart");
		}

		// Update event state
		UpdateEvent();

		// Auto-save at level start
		if(Adv.GI.PrevMapNo != 0 && !bIsLoadGame) Adv.AutoSave();
		Adv.PlayGameBgm(GetMapBgm());

		// Open Orth selection menu
		Adv.RemoteEvent(n"OpenPanel");

		return false;
	}
	//*************************************************************************
	//	Exclamation mark and collision settings
	//*************************************************************************
	void UpdateCautionAndCollision()
	{
		auto FlagMan = Adv.GI.GetFlagManager();
		FlagMan.InitOrthPlaceEventMark();

		// Belchero Orphanage
		FlagMan.SetOrthPlaceEventMark(
			EOrthSelectPlace::OSP_BercelloOrphanage,
			EventStatus.GetMappingType(80, 0)
		);
		// Cave Raider Guild Headquarters
		FlagMan.SetOrthPlaceEventMark(
			EOrthSelectPlace::OSP_CaveUnionHeadquarters,
			EventStatus.GetMappingType(60, 1)
		);
		// Laffi's shop
		FlagMan.SetOrthPlaceEventMark(
			EOrthSelectPlace::OSP_LaffyShop,
			EventStatus.GetMappingType(60, 4)
		);
		// Caravan Fleet
		FlagMan.SetOrthPlaceEventMark(
			EOrthSelectPlace::OSP_FleetCaravan,
			EventStatus.GetMappingType(60, 5)
		);
		// Abyss Gate
		FlagMan.SetOrthPlaceEventMark(
			EOrthSelectPlace::OSP_AbyssGate,
			EventStatus.GetMappingType(0, 0)
		);
	}
	//*************************************************************************
	//	Orth town event
	//*************************************************************************
	bool OrthEvent(const int EvNo, const int Point) override
	{
		// Until the fall accident is reported to Jiruo, do not trigger anything but the main
		if(EvNo < 200320) return false;

		FName EventName = n"";

		// Cave Raider Guild Headquarters
		if(Point == 1)
		{
			// --- Main
			// MIA_3_003_20Reunion with Detchuanga
				 if(Sub3003_IsActive(1)) EventName = n"Sub300320_Adv";
			// --- Report
			// MIA_2_008_20Promote to Black Whistle
			else if(EvNo == 200820) EventName = n"Deep200820_Adv";
			// MIA_3_013_20Deliver the entrusted Relic
			else if(Sub3012_IsActive(3)) EventName = n"Sub301320_Adv";
			// MIA_3_018_20Deliver a large quantity of samples
			else if(Sub3018_IsActive(1)) EventName = n"Sub301820_Adv";
			// MIA_3_022_20Deliver the Mail Balloon letter to the Cave Raider Guild
			else if(Sub3022_IsActive(1)) EventName = n"Sub302220_Adv";
			// MIA_3_024_30Report on the ecological survey of the unexplored region
			else if(Sub3024_IsActive(2)) EventName = n"Sub302430_Adv";
			// MIA_3_026_10Legendary recipe
			else if(Sub3026_IsActive(2)) EventName = n"Sub302620_Adv";
			// --- Accept
			// MIA_2_008_10Accept the Black Whistle promotion quest
			else if(EvNo == 200810) EventName = n"Deep200810_Adv";
			// MIA_3_018_10Accept request to collect a large amount of samples
			else if(Sub3018_IsActive(0)) EventName = n"Sub301810_Adv";
			// MIA_3_023_10Accept request to deliver Big Gondola parts
			else if(Sub3023_IsActive(0)) EventName = n"Sub302310_Adv";
			// MIA_3_024_10Requested to survey the unexplored area
			else if(Sub3024_IsActive(0)) EventName = n"Sub302410_Adv";
			// MIA_3_026_10Legendary recipe
			else if(Sub3026_IsActive(1)) EventName = n"Sub302610_Adv";
		}
		// Laffi's shop
		else if(Point == 4)
		{
			// --- Report
			// MIA_4_029_20Deliver Habo's letter to Laffi
				 if(Chr4029_IsActive(1)) EventName = n"Chr402920_Adv";
			// MIA_4_030_20Opening10Anniversary celebration
			else if(Chr4030_IsActive(1)) EventName = n"Chr403020_Adv";
			// MIA_4_033_20Trouble resolved
			else if(Chr4033_IsActive(1)) EventName = n"Chr403320_Adv";
			// MIA_4_034_20Mio visits the shop
			else if(Chr4034_IsActive(1)) EventName = n"Chr403420_Adv";
			// --- Accept
			// MIA_4_030_10Opening10Anniversary celebration preparations
			else if(Chr4030_IsActive(0)) EventName = n"Chr403010_Adv";
			// MIA_4_031_10Letter to Uncle Habo
			else if(Chr4031_IsActive(0)) EventName = n"Chr403110_Adv";
			// MIA_4_032_10Spice delivery
			else if(Chr4032_IsActive(0)) EventName = n"Chr403210_Adv";
			// MIA_4_033_10Trouble occurs
			else if(Chr4033_IsActive(0)) EventName = n"Chr403310_Adv";
			// MIA_4_034_10Spirit of hospitality
			else if(Chr4034_IsActive(0)) EventName = n"Chr403410_Adv";
			// --- small talk
			// MIA_4_027_10Hear about White Whistles from Habo
			else if(Chr4027_IsActive(0)) EventName = n"Chr402710_Adv";
			// MIA_4_028_10 Hear about White Whistles from Habo again
			else if(Chr4028_IsActive(0)) EventName = n"Chr402810_Adv";
		}
		// Caravan Fleet
		else if(Point == 5)
		{
			// --- Main
			// MIA_3_002_10Accept Mio's request to obtain medicinal herbs
				 if(Sub3002_IsActive(0)) EventName = n"Sub300210_Adv";
			// MIA_3_002_20Turn in the medicinal herbs Mio requested
			else if(Sub3002_IsActive(1)) EventName = n"Sub300220_Adv";
			// MIA_3_003_10Ask Mio about Detchuanga's situation
			else if(Sub3003_IsActive(0)) EventName = n"Sub300310_Adv";
			// --- small talk
			// MIA_4_049_10Tell heroic tales to Mio
			else if(Chr4049_IsActive(0)) EventName = n"Chr404910_Adv";
			// MIA_4_050_10Teach Mio Abyss cooking
			else if(Chr4050_IsActive(0)) EventName = n"Chr405010_Adv";
		}

		if(EventName != n"")
		{
			OnExecEvent(EventName);
			return true;
		}
		return false;
	}
//*****************************************************************************
//	MIA_2_008 "DeepArc Best Friend 7
//*****************************************************************************
	//*************************************************************************
	//	MIA_2_008_10Accept the Black Whistle promotion quest
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//	Place: Orth East District, Cave Raider Guild Headquarters
	//	[Time]: Morning (not a requirement, but the intended image)
	//	[Weather]: unspecified (sunny)
	//
	//	Note: Move to the Cave Raider Guild headquarters, or the Cave Raider Guild's
	//	 When you talk to a mob character, this event occurs.
	//
	//	* For this quest's trigger conditions, from a game-design standpoint
	//	Also factor in the condition that the criteria to become a Black Whistle have been met when triggering this.
	//*************************************************************************
	void Deep200810_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();
		EventStatus.EventOrders(300);

		// Character loading
		auto Habolg = Ctrl.SpawnActor(100, "0100Habolg"		, false, 0.8f);
		auto Union  = Ctrl.SpawnActor(300, "0300UnionMember", true, -2.f, false);
		Habolg.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(0.5f);

		// Create switcher
		Ctrl.CreateSwitcher(1, 12, n"EvPos99");

		// Bind to camera
		Ctrl.BindSwitcher(1, Habolg);
		Ctrl.BindSwitcher(1, Union);

		// Switcher-only look-at
		auto LookTarget1 = Ctrl.LookAtCamera(1, 1);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Adv.PlayBgm(32); // Mysterious
		
		// Event background: Cave Raider Guild Headquarters
		auto Pic1003 = Ctrl.SpawnPicture(1003).Show();
		Union.PlayAnim(0).LookAt(LookTarget1, true);

		pause(); pause(); Adv.FadeIn();

		Msg(2008003); // [Cave Raider Guild Member] We've been waiting.

		Union.PlayAnim(1);
		
		Msg(2008004); // [Cave Raider Guild Member] You are\n{NAME}san, right?

		Union.PlayAnim(0);
		Habolg.Facial("Idle.Happy_EyeOpen");
		Ctrl.ExecSeq(SeqIn(Habolg, LookTarget1));

		Habolg.PlayAnim(10).Facial("Idle.Normal");

		Msg(2008005); // [Habo] Ah, welcome.
		Msg(2008006); // [Habo] Actually, I went ahead and recommended you myself.

		Adv.StopBgm(1.f);
		Habolg.PlayAnim(0);

		Msg(2008007); // [Habo] Hmm? Recommended for what, you ask?

		Adv.PlayBgm(32); // Mysterious

		Habolg.PlayAnim(10);

		Msg(2008008); // [Habo] ...It's a Black Whistle! A recommendation for a promotion!

		Habolg.PlayAnim(0);
		Union.PlayAnim(1);

		Msg(2008009); // [Cave Raider Guild Member] Recently, by Cave Raider Guild policy, it was decided that we should train young Cave Raiders.
		Msg(2008010); // [Cave Raider Guild Member] And so, Black Whistle Hablog recommended you.
		Msg(2008011); // [Cave Raider Guild Member] However, the condition is that you complete the requests designated by the Cave Raider Guild...

		// Accept quest: Black Whistle Trial
		Adv.QuestOrders(50);

		Adv.MsgClose();
		Adv.BlackFadeOut(1.f);

		Union.Hide();

		// *** Game information
		// Display the request contents.
		// Basically, go to the inner area of the Abyss 4th Layer, and
		// It is to accomplish some kind of mission.

		Habolg.SetPos(0.f);
		Habolg.Facial("Idle.Happy_EyeOpen").LookAt(LookTarget1, true);
		Adv.Wait(1.f);
		pause(); pause(); Adv.FadeIn(1.f);

		Msg(2008012); // [Habo] When I look at you, I remember Lyza from back then, and Torka.

		Habolg.PlayAnim(10).Facial("Idle.Normal");

		Msg(2008013); // [Habo] The air about you now is a lot like those two when they were about your age.

		Habolg.Facial("Idle.Happy_EyeOpen");

		Msg(2008014); // [Habo] So I'm sure you can finish this request too!
		Msg(2008015); // [Habo] Do your best,{NAME}!

		// MIA_2_008_11 to
		SetEventNo(200811);

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.OnSaveAndEndEvent();
		Adv.RecallPanel();
	}
	//*************************************************************************
	//	MIA_2_008_20Promote to Black Whistle
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//			: State of having cleared the promotion quest to Black Whistle
	//	Place: Orth East District, Cave Raider Guild Headquarters
	//	[Time]: Morning (not a requirement, but the intended image)
	//	[Weather]: unspecified (sunny)
	//
	//	Note: Move to the Cave Raider Guild headquarters, or the Cave Raider Guild's
	//	 When you talk to a mob character, this event occurs.
	//*************************************************************************
	void Deep200820_Adv()
	{
		Adv.StopBgm(1.5f);
		auto Ctrl = Adv.OnBeginEvent();

		// Make the player a Black Whistle
		GetPlayer().ModularCharacterComponent.SyncChangeWhistle(
			EWhistleRank::WR_Black, true
		);

		// Character loading
		auto Player = Ctrl.SpawnPlayer(false, -1.f);
		auto Habolg = Ctrl.SpawnActor(100, "0100Habolg"		, true,  0.8f);
		auto Union  = Ctrl.SpawnActor(300, "0300UnionMember", true, -2.f, false);
		Habolg.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(0.5f);

		// Create switcher
		Ctrl.CreateSwitcher(1, 12, n"EvPos99");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Habolg);
		Ctrl.BindSwitcher(1, Union);

		// Switcher-only look-at
		auto LookTarget1 = Ctrl.LookAtCamera(1, 1);

		// C001 ---------------------------------------------------------------
		Union .LookAt(LookTarget1, true);
		Habolg.LookAt(LookTarget1, true);

		Ctrl.SwitchCamera(1, false);

		// Event background: Cave Raider Guild Headquarters
		auto Pic1003 = Ctrl.SpawnPicture(1003).Show();
		pause(); pause(); Adv.FadeIn();

		Msg(2008019); // [Cave Raider Guild Member] ...Welcome back.
		Msg(2008020); // [Cave Raider Guild Member] It seems you completed the request assigned by the Cave Raider Guild.

		Union .LookAt(Habolg);

		Msg(2008021); // [Cave Raider Guild Member] What do you think, Hablog?
		// Here, display Habo's character.

		Habolg.PlayAnim(10).Facial("Idle.Happy");

		Msg(2008022); // [Habo] Ahahahaha! Of course, you pass!

		Union.LookAt(LookTarget1);
		Habolg.PlayAnim(0).Facial("Idle.Happy_EyeOpen");

		Msg(2008023); // [Habo] As I thought, my eyes weren't mistaken!

		// Settle quest: Black Whistle Trial
		Adv.QuestClear(50);

		auto Pic2017 = Ctrl.SpawnPicture(2017, true).Hide();

		Habolg.PlayAnim(9, 0.5f, false);
		Adv.Wait(1.5f);

		// Here, display the Black Whistle graphic as a cut-in.
		Pic2017.In(true);
		Adv.PlayBgm(102, 1.f); // Whistle rank up

		// No.05 Black Whistle Cave Raider [Became a Black Whistle]
		ULibUtilities::UnlockAchievement(5);

		Msg(2008024); // [Habo] Here you go! This is your Black Whistle!

		Pic2017.WaitAnime().Out();
		Adv.MsgClose();
		Habolg.WaitAnime();

		// Here, remove the Cave Raider Guild member and display the protagonist's character. At this time,
		// It becomes the Black Whistle graphic.
		Adv.BlackFadeOut(1.f);

		Union.Hide();
		Player.LookAt(Habolg, true).PlayAnim(2, 0.f).Show();
		Habolg.LookAt(Player, true).PlayAnim(0, 0.f);
		Adv.Wait(1.f);

		Adv.PlayBgm(31); // Heroic
		pause(); pause(); Adv.FadeIn(1.f);
		Adv.Wait(1.f);

		Msg(2008025); // [Habo] Well, it sure looks good on you!
		Msg(2008026); // [Habo] With this, the places you can cave raid will expand even further.

		Player.PlayAnim(0);
		Habolg.PlayAnim(10).Facial("Idle.Happy");

		Msg(2008027); // [Habo] Doesn't that excite you?

		// Protagonist nods.
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).Facial("Idle.Happy").WaitAnime();
		Player.Facial("Idle.Normal");

		Habolg.PlayAnim(0).Facial("Idle.Normal");

		Msg(2008028); // [Habo] For the first time in a while, I've started wanting to dive deep into the Abyss too.

		Habolg.PlayAnim(10).Facial("Idle.Happy_EyeOpen");

		Msg(2008029); // [Habo] If you need my strength, call on me anytime!

		// Promote to Black Whistle
		SetWhistle(EWhistleRank::WR_Black);
		// Remove item: Moon Whistle
		MIAStatus::PlayerDecItem(4309, 1, true);
		// Add item: Black Whistle
		MIAStatus::PlayerAddItem(4310, 1, true);

		// Accept quest: 5th Layer Survey
		Adv.QuestOrders(51);

		// MIA_2_008_30 to
		SetEventNo(200830);

		EventStatus.EventCleared(300);

		// Update Shiggy quest on whistle rank up
		UpdateShiggyQuest();
		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.OnSaveAndEndEvent();
		Adv.RecallPanel();
	}
//*****************************************************************************
//	MIA_3_002 Side Quest arc Relic Collector: Part 2
//*****************************************************************************
	//*************************************************************************
	//	MIA_3_002_10Accept Mio's request to obtain medicinal herbs
	//
	//	[Condition]: [Red Whistle] (Apprentice) or higher -> can dive as far as the 1st Layer
	//			: The following 2 quests already cleared
	//			:MIA_3_001Relic Collector: Part 1 cleared
	//			:MIA_2_005_30Return to the orphanage and talk to Jiruo
	//			: (↑ To keep Detchuanga's eye color consistent, and
	//			: to avoid the contradiction of having him appear in a poisoned state)
	//	[Location]: Caravan Fleet
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: Move to the Caravan Fleet, or the Caravan Fleet's
	//	 Talk to Mio and this event occurs.
	//*************************************************************************
	void Sub300210_Adv()
	{
		Adv.StopBgm(1.5f);
		auto Ctrl = Adv.OnBeginEvent();
		EventStatus.EventOrders(220);

		// Character loading
		auto Player = Ctrl.SpawnPlayer(false);
		auto Mio	= Ctrl.SpawnActor(220, "0220Mio"	  , true ,  1.f);
		auto Dechu	= Ctrl.SpawnActor(370, "0370Dechuanga", true , -1.f);
		Mio.PlayAnimNo = 2;
		Dechu.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(0.7f);

		// Create switcher
		Ctrl.CreateSwitcher(1, 11, n"EvPos99");

		// Bind to camera
		Ctrl.BindSwitcher(1, Mio);
		Ctrl.BindSwitcher(1, Dechu);
		Ctrl.BindSwitcher(1, Player);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Mio.LookAt(Dechu).Facial("Idle.Painful");
		Dechu.LookAt(Mio).Facial("Idle.Painful2");

		// Event background: Caravan Fleet(Infirmary)
		auto Pic1007 = Ctrl.SpawnPicture(1007).Show();
		Adv.Wait(0.5f);
		pause(); pause(); Adv.FadeIn();

		Dechu.PlayAnim(21);

		Msg(3002001); // [Detchuanga] ...Ow ow ow ow!

		// C002 ---------------------------------------------------------------
		Dechu.PlayAnim(2,0.5f);

		Msg(3002002); // [Detchuanga] S-sorry, but could you treat me a little more gently?

		// C003 ---------------------------------------------------------------
		Mio.PlayAnim(0).Facial("Idle.Normal");

		Msg(3002003); // [Mio] You'll have to tough it out. I must scrape out all the pus or the poison will spread throughout your body.

		// C004 ---------------------------------------------------------------
		Dechu.PlayAnim(21,0.5f);
		Mio.PlayAnim(2).Facial("Idle.Angry");

		Msg(3002004); // [Detchuanga] Ahhhh! Ow, ow, ow!

		// C005 ---------------------------------------------------------------
		Mio.PlayAnim(0).Facial("Idle.Normal");

		Msg(3002005); // [Mio] Stop screaming.

		// C006 ---------------------------------------------------------------
		Dechu.PlayAnim(0);

		Msg(3002006); // [Mio] ...Yes. That will be all, Mr. Detchuanga.

		// C007 ---------------------------------------------------------------
		Adv.PlayBgm(28); // Daily life 1
		Dechu.Facial("Idle.Normal");

		Msg(3002007); // [Mio] After that, drinking an antidote and resting should be enough, but...
		Msg(3002008); // [Mio] The herbs that work on this poison can't be stored long-term, and we have no stock on hand now.

		// C009 ---------------------------------------------------------------
		Dechu.PlayAnim(3).Facial("Idle.Sad");

		Msg(3002009); // [Detchuanga] That can't be...!

		// C010 ---------------------------------------------------------------
		Dechu.PlayAnim(2,0.5f);

		Msg(3002010); // [Detchuanga] I'll pay as much as you want. Could you hurry and get me that antidote?

		// C011 ---------------------------------------------------------------
		Mio.PlayAnim(15).Facial("Idle.Angry_Close");

		Msg(3002011); // [Mio] Even if you say that, money can't buy time.

		// C012 ---------------------------------------------------------------
		Dechu.PlayAnim(0,0.5f).Facial("Idle.Happy").LookAtCamera();
		Mio.PlayAnim(0).Facial("Idle.Normal").LookAtCamera();

		Msg(3002012); // [Detchuanga] ...Oh, it's you! You came at just the right time!

		// C013 ---------------------------------------------------------------
		Dechu.PlayAnim(2,0.3f).Facial("Idle.Sad");

		Msg(3002013); // [Detchuanga] Actually, it seems poison got into my body from the bite wound the other day.

		// C014 ---------------------------------------------------------------
		Dechu.Facial("Idle.Normal");

		Msg(3002014); // [Detchuanga] If it gets any worse, I hear it could be life-threatening.
		Msg(3002015); // [Detchuanga] Could you get me some antidote herbs? Of course, I'll pay you!

		// C017 ---------------------------------------------------------------
		// Protagonist nods.
		Adv.MsgClose();
		Ctrl.ExecSeq(SeqOut(Dechu), SeqOut(Mio));
		Player.PlayAnim(2, 0.f);
		Dechu.PlayAnim(0).Facial("Idle.Happy");
		Ctrl.ExecSeq(SeqIn(Player));
		Player.PlayAnim(0).PlayAnim(4, bLoop: false).WaitAnime();
		Adv.Wait(1.f);

		// Accept quest: Antidote Search
		Adv.QuestOrders(55);

		// C018 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Player));
		Ctrl.ExecSeq(SeqIn(Dechu, Ctrl.LookAtCamera()), SeqIn(Mio, Ctrl.LookAtCamera()));

		Msg(3002016); // [Detchuanga] Oh, you have my thanks!

		// C019 ---------------------------------------------------------------
		Dechu.Facial("Idle.Normal");
		Mio.PlayAnim(2).Facial("Idle.Angry");

		Msg(3002017); // [Mio] Are you a Cave Raider? If so, please hurry as much as you can.
		Msg(3002018); // [Mio] If it's treated right away, there's no problem, but if it turns severe, there's a high chance it will be fatal.

		// * For the specific item name and the number to obtain,
		//  Assumed to be displayed on the game-side UI.

		SetEvVal(EEventValue::SUB_RELIC_COLLECTOR_2, 1);

		// Notebook "Mio"
		ReleaseCharacter(220, 0);

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.OnSaveAndEndEvent();
		Adv.RecallPanel();
	}
	//*************************************************************************
	//	MIA_3_002_20Turn in the medicinal herbs Mio requested
	//
	//	[Condition]: [Red Whistle] (Apprentice) or higher -> can dive as far as the 1st Layer
	//			: State of having the number and types of items required to clear
	//	[Location]: Caravan Fleet
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: Move to the Caravan Fleet, or the Caravan Fleet's
	//	 Talk to Mio and this event occurs.
	//	* For this event, until the player clears it,
	//	 assumed to keep occurring the whole time. If you add a time limit or the like,
	//	 such as Detchuanga dying on a failed clear, the scenario's
	//	 Because maintaining consistency becomes very difficult.
	//	 The interpretation is that they remain in a state of groaning from poison until the protagonist saves them.
	//*************************************************************************
	void Sub300220_Adv()
	{
		Adv.StopBgm(1.5f);
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer(true, -1.f);
		auto Mio	= Ctrl.SpawnActor(220, "0220Mio", true, 1.f);
		Mio.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(0.5f);

		// Create switcher
		Ctrl.CreateSwitcher(1, 25, n"EvPos99");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Mio);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Player.LookAt(Mio, true);
		Mio.LookAt(Player).Facial("Idle.Angry");

		// Event background: Caravan Fleet(Infirmary)
		auto Pic1007 = Ctrl.SpawnPicture(1007).Show();
		Adv.Wait(0.5f);
		Mio.PlayAnim(2);
		pause(); pause(); Adv.FadeIn();

		Msg(3002019); // [Mio] ...It's you! The antidote herbs?

		// C002 ---------------------------------------------------------------
		Adv.MsgClose();
		Player.PlayAnim(9, bLoop: false).WaitAnime();

		// C003 ---------------------------------------------------------------
		Mio.PlayAnim(0).PlayAnim(4, bLoop: false);

		Msg(3002020); // [Mio] Yes, that's it. What a relief.

		// C004 ---------------------------------------------------------------
		Mio.StopAnim().PlayAnim(2);
		Player.Facial("Idle.Sad");
		Adv.PlayBgm(37); // for the sub-eventBGM

		Msg(3002021); // [Mio] I hope there's still time!

		// C005 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut();

		Mio.PlayAnim(0).Facial("Idle.Normal");
		Adv.Wait(1.f);

		// C006 ---------------------------------------------------------------
		pause(); pause(); Adv.FadeIn();

		Msg(3002022); // [Mio] ...For now, I've finished what treatment I can.
		Msg(3002023); // [Mio] The rest depends on Mr. Detchuanga's stamina.

		// C008 ---------------------------------------------------------------
		Mio.Facial("Idle.Sad");

		Msg(3002024); // [Mio] After that, Mr. Detchuanga's condition worsened rapidly.

		// C009 ---------------------------------------------------------------
		Mio.Facial("Idle.Normal");

		Msg(3002025); // [Mio] I think the herbs you retrieved did mitigate the poison.
		Msg(3002026); // [Mio] However, his internal organs are badly damaged. If he doesn't wake up, he might not make it...

		// C011 ---------------------------------------------------------------
		// Protagonist, surprised.

		// C012 ---------------------------------------------------------------
		Player.PlayAnim(14).Facial("Idle.Sad");

		Msg(3002027); // [Mio] It's not your fault. Some people, by their constitution, worsen this rapidly.

		// C013 ---------------------------------------------------------------
		Player.PlayAnim(0).Facial("Idle.Normal");

		Msg(3002028); // [Mio] ...Oh, that's right. I should give you this.

		// C014 ---------------------------------------------------------------
		//	* Here, hand over cash as thanks. As an extremely wealthy person,
		//	 setting, so within a range that does not break the game balance, a considerable
		//	 Set it as a large sum of money.
		//	-> If handing over a large sum of money keeps coming up and the impact
		//	 if it starts to wear thin, such as giving an item, another
		//	 Also consider the process. Decide by play feel.

		// Settle quest: Antidote Search
		Adv.QuestClear(55);

		// C015 ---------------------------------------------------------------
		Msg(3002029); // [Mio] This is the reward Detchuanga asked me to give before he lost consciousness, after his condition worsened.
		Msg(3002030); // [Mio] Now, if you'll excuse me, I have to monitor any change in his condition.

		// Clear "Relic Collector: Part 2"
		EvCleared(EEventValue::SUB_RELIC_COLLECTOR_2);
		EventStatus.EventCleared(220);

		// Update event state
		UpdateEvent();

		// Player control becomes available here, and the series of quests is completed.
		Adv.OnSaveAndEndEvent();
		Adv.RecallPanel();
	}
//*****************************************************************************
//	MIA_3_003 Side Quest arc Relic Collector: Part 3
//*****************************************************************************
	//*************************************************************************
	//	MIA_3_003_10Ask Mio about Detchuanga's situation
	//
	//	[Condition]: [Red Whistle] (Apprentice) or higher -> can dive as far as the 1st Layer
	//			:MIA_3_002Relic Collector: Part 2 cleared
	//	[Location]: Caravan Fleet
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//*************************************************************************
	void Sub300310_Adv()
	{
		Adv.StopBgm(1.5f);
		auto Ctrl = Adv.OnBeginEvent();
		EventStatus.EventOrders(220);

		// Character loading
		auto Mio = Ctrl.SpawnActor(220, "0220Mio");
		Mio.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(0.7f);

		// Create switcher
		Ctrl.CreateSwitcher(1, 25, n"EvPos99");

		// Bind to camera
		Ctrl.BindSwitcher(1, Mio);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);

		// Event background: Caravan Fleet(Infirmary)
		auto Pic1007 = Ctrl.SpawnPicture(1007).Show();

		pause(); pause(); Adv.FadeIn();

		Msg(3003001); // [Mio] Oh, it's you.
		Msg(3003002); // [Mio] Don't worry. Mr. Detchuanga has completely recovered.

		// C003 ---------------------------------------------------------------
		Mio.PlayAnim(5, bLoop: false).Facial("Idle.Sad");
		Adv.PlayBgm(37); // for the sub-eventBGM
		
		Msg(3003003); // [Mio] Honestly, I thought he wouldn't make it, but he recovered overnight like a miracle.

		// C004 ---------------------------------------------------------------
		Mio.Facial("Idle.Normal");

		Msg(3003004); // [Mio] Aftereffects appeared, but it seems they were only a matter of appearance. You were really lucky.
		Msg(3003005); // [Mio] ...Hm? You want to know where Mr. Detchuanga went?
		Msg(3003006); // [Mio] Not on this ship. He said he was going to the Cave Raider Guild headquarters.
		Msg(3003007); // [Mio] He was a passenger who paid a large sum, so I really wanted him to rest more, but...

		// From here on, set both of Detchuanga's eye colors to Tiare's abnormal color
		// the same. Please change them. In terms of scenario settings, it is as follows.
		// - In the series of events so far, was near death from poison
		//  Detchuanga used a Relic (Fruitful Orb) on himself.
		// - Detchuanga used a Relic on both eyes, so both
		//  It becomes the same as the eye color with Tiare's Relic.
		// - As a result, physical ability is enhanced, and at the same time the damaged
		//  Internal organs and the like were also repaired and recovered.
		// - The poison itself had already been removed by the protagonist's antidote, so
		//  Was able to recover.
		// - In Tiare's case, because it is an illness rather than poison or injury,
		//  Cannot be repaired by body enhancement from a Relic.

		SetEvVal(EEventValue::SUB_RELIC_COLLECTOR_3, 1);

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.OnSaveAndEndEvent();
		Adv.RecallPanel();
	}
	//*************************************************************************
	//	MIA_3_003_20Reunion with Detchuanga
	//	[Condition]: [Red Whistle] (Apprentice) or higher -> can dive as far as the 1st Layer
	//			:MIA_3_003_10Ask Mio about Detchuanga's situation already cleared
	//	Place: Orth East District, Cave Raider Guild Headquarters
	//	[Time]: unspecified
	//	[Weather]: unspecified (sunny)
	//
	//	* The Detchuanga graphic displayed in this event has the colors of both eyes
	//	 It is a design that matches Tiare's abnormal color.
	//*************************************************************************
	void Sub300320_Adv()
	{
		Adv.StopBgm(1.5f);
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		// This mob Cave Raider is the same person who appeared in the following quest.
		// MIA_3_001_20"Find the hired Cave Raider"
		auto Player = Ctrl.SpawnPlayer(false, -1.f);
		auto Raider = Ctrl.SpawnActor(420, "0420HiredCaveRaider", true, -1.f);
		auto Dechu  = Ctrl.SpawnActor(370, "0372Dechuanga"		, true,  1.f);
		Raider.PlayAnimNo = 0;
		Dechu.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(0.5f);

		// Create switcher
		Ctrl.CreateSwitcher(1, 41, n"EvPos99");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Raider);
		Ctrl.BindSwitcher(1, Dechu);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Raider.LookAt(Dechu, true);
		Dechu.LookAt(Raider);

		// Event background: Cave Raider Guild Headquarters
		auto Pic1003 = Ctrl.SpawnPicture(1003).Show();
		Adv.Wait(0.5f);

		pause(); pause(); Adv.FadeIn();

		Msg(3003008); // [Detchuanga] ...Well then, I'm counting on you.

		// C002 ---------------------------------------------------------------
		Raider.Facial("Idle.BitterSmile");

		Msg(3003009); // [Hired Cave Raider] Well, if you'll pay twice as much as last time, I'll guard you.
		Msg(3003010); // [Hired Cave Raider] Even so, Mr. Detchuanga. You're an odd one too.

		// C004 ---------------------------------------------------------------
		Adv.PlayBgm(31); // Heroic
		Raider.Facial("Idle.Normal");

		Msg(3003011); // [Hired Cave Raider] You nearly died just the other day, yet you're going to dive into the Abyss again...

		// C005 ---------------------------------------------------------------
		// Detchuanga smiles brightly.
		Dechu.Facial("Idle.Happy");

		Msg(3003012); // [Detchuanga] It's the opposite, you see. Nearly dying made me decide to do what I want, with no regrets.

		// C006 ---------------------------------------------------------------
		Dechu.PlayAnim(1).Facial("Idle.Normal");

		Msg(3003013); // [Detchuanga] For a long time, I have collected Relics, sparing no expense.
		Msg(3003014); // [Detchuanga] But a collection obtainable with money alone is no longer enough.
		Msg(3003015); // [Detchuanga] I want to enrich my collection by being involved in it myself.

		// C009 ---------------------------------------------------------------
		Raider.Facial("Idle.Happy");
		Dechu.PlayAnim(0);

		Msg(3003016); // [Detchuanga] That said... if there is a Relic I like, I will pay any amount of money.
		Msg(3003017); // [Hired Cave Raider] Is that how it is? I don't really get it, though...
		Msg(3003018); // [Hired Cave Raider] Well then, I'll go take care of various preparations.
		Adv.MsgClose();

		// C010 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Raider));
		Adv.Wait(0.5f);
		Dechu.LookAtCamera();
		Adv.Wait(0.5f);

		Msg(3003019); // [Detchuanga] Oh, it’s you.

		// C011 ---------------------------------------------------------------
		Player.Facial("Idle.Happy");
		Ctrl.ExecSeq(SeqIn(Player, Dechu), SeqLookAt(Dechu, Player));

		Msg(3003020); // [Detchuanga] Thanks to you, I was able to stay alive like this.

		// C012 ---------------------------------------------------------------
		Dechu.PlayAnim(9, bLoop: false);

		Msg(3003021); // [Detchuanga] This is just a small token of gratitude. Won't you accept it?

		// C013 ---------------------------------------------------------------
		// * Here, hand over cash as thanks. They are set as extremely wealthy, so
		//  Set it as a fairly large sum of money, within a range that does not break the game balance.
		// -> If handing over a large sum of money keeps coming up and the impact wears thin,
		// Also consider other processes, such as giving an item. Decide by play feel.

		// Note: A reward is also received at the end of the previous event, but here too
		// Give the reward while doing nothing. A structure that gives it twice. This is, every time they meet,
		// A kind person who gives the player something or As a generous person,
		// To improve the impression in the scenario.
		Adv.GI.AddMoney(10000);
		PlaySystemSe(43);
		Msg(9001018); // [Information] You got 10000 Orth from Detchuanga.

		// C014 ---------------------------------------------------------------
		Player.Facial("Idle.Normal");


		Msg(3003022); // [Detchuanga] Since recovering, I've been feeling very well. No particular aftereffects, either.

		// C015 ---------------------------------------------------------------
		Dechu.Facial("Idle.Happy");

		Msg(3003023); // [Detchuanga] ...No, has my eye color changed?

		// C016 ---------------------------------------------------------------
		Dechu.Facial("Idle.Normal");

		Msg(3003024); // [Detchuanga] According to Mio, the poison probably destroyed the pigment in my eyeballs.
		Msg(3003025); // [Detchuanga] Well, I was surprised, but my life was saved, so there's no point in worrying.
		Msg(3003026); // [Detchuanga] That said, I still can't get used to my own face in the mirror...

		// C019 ---------------------------------------------------------------
		Dechu.Facial("Idle.Happy");

		Msg(3003027); // [Detchuanga] Well then, I'll take my leave. We might meet next in the Abyss.

		// Relic Collector: Part 3 cleared
		EvCleared(EEventValue::SUB_RELIC_COLLECTOR_3);
		EventStatus.EventCleared(220);

		// Update event state
		UpdateEvent();

		// Player control becomes available here, and the series of quests is completed.
		Adv.OnSaveAndEndEvent();
		Adv.RecallPanel();
	}
//*****************************************************************************
//	MIA_3_013 Subquest arc: Cave Raider's Pride 2
//*****************************************************************************
	//*************************************************************************
	//	MIA_3_013_20Deliver the entrusted Relic
	//
	//	[Condition]: [Black Whistle] (master) or above -> can dive to the 5th Layer
	//
	//	Place: Orth East District, Cave Raider Guild Headquarters
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: If you move to the Cave Raider Guild headquarters, or talk to a Cave Raider Guild mob character,
	//	 This event occurs.
	//*************************************************************************
	void Sub301320_Adv()
	{
		Adv.StopBgm(1.5f);
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer(false, -1.f);
		auto Habolg = Ctrl.SpawnActor(100, "0100Habolg", false, 0.8f);
		auto Union  = Ctrl.SpawnActor(300, "0300UnionMember");
		Habolg.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(0.5f);

		// Create switcher
		Ctrl.CreateSwitcher(1, 12, n"EvPos99");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Habolg);
		Ctrl.BindSwitcher(1, Union);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);

		// Event background: Cave Raider Guild Headquarters
		auto Pic1003 = Ctrl.SpawnPicture(1003).Show();

		pause(); pause(); Adv.FadeIn();

		Msg(3013012); // [Cave Raider Guild Member] ...I understand the situation. Good work.

		// C002 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Union));

		Adv.PlayBgm(35); // sadness

		Habolg.Facial("Idle.Sad");
		Ctrl.ExecSeq(SeqIn(Player, Habolg), SeqIn(Habolg, Player));

		Msg(3013013); // [Habo] I see...
		Msg(3013014); // [Habo] Were you the one who stayed with that old man at the end?

		// C004 ---------------------------------------------------------------
		Habolg.Facial("Idle.Normal");

		Adv.MsgClose();
		Player.PlayAnim(9, bLoop: false).Facial("Idle.Sad").WaitAnime();

		// Popup: Entrusted Relic
		auto Pic2025 = Ctrl.SpawnPicture(2025, true).In();

		Msg(3013015); // [Habo] So this is the old man's last treasure, huh.

		Pic2025.Out();
		Player.Facial("Idle.Normal");
		Habolg.Facial("Idle.Sad");

		Msg_(3013016);// [Habo] ...

		Habolg.Facial("Idle.Normal");

		Msg(3013017); // [Habo] It is quite a rare Relic.

		Habolg.Facial("Idle.Sad");

		Msg(3013018); // [Habo] If this were left in the Abyss, a Cave Raider would have too much regret to die in peace.

		Habolg.Facial("Idle.Normal");

		Msg(3013019); // [Habo] ...Thanks,\n{NAME}.

		Habolg.Facial("Idle.Sad");

		Msg(3013020); // [Habo] You delivering that will be the greatest memorial offering for that old man.

		Habolg.Facial("Idle.Sleep");

		Msg(3013021); // [Habo] ...Ain’t that right, old man?

		// Settle quest: Entrusted Relic
		Adv.QuestClear(71);
		EventStatus.EventCleared();

		// "Cave Raider's Pride" cleared
		EvCleared(EEventValue::SUB_EXPLORERS_PRIDE);
		// Remove item: Thousand-Men Wedge
		MIAStatus::PlayerDecItem(3039, 1, false);

		// Update event state
		UpdateEvent();

		// Player control becomes available here, and the series of quests is completed.
		Adv.OnSaveAndEndEvent();
		Adv.RecallPanel();
	}
//*****************************************************************************
//	MIA_3_018 Subquest arc: Poison Research
//*****************************************************************************
	//*************************************************************************
	//	MIA_3_018_10Accept request to collect a large amount of samples
	//
	//	[Condition]: [Black Whistle] (master) or above -> can dive to the 5th Layer
	//	[Location]: Cave Raider Guild Headquarters
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: Move to the Cave Raider Guild headquarters, or the Cave Raider Guild's
	//	 When you talk to a mob character, this event occurs.
	//*************************************************************************
	void Sub301810_Adv()
	{
		Adv.StopBgm(1.5f);
		auto Ctrl = Adv.OnBeginEvent();
		EventStatus.EventOrders(300);

		// Character loading
		auto Player = Ctrl.SpawnPlayer(true, -1.f);
		auto Union  = Ctrl.SpawnActor(300, "0300UnionMember", true, 1.f);

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(0.5f);

		Ctrl.CreateSwitcher(1, 25, n"EvPos99");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Union);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Player.LookAt(Union , true);
		Union .LookAt(Player, true);

		// Event background: Cave Raider Guild Headquarters
		auto Pic1003 = Ctrl.SpawnPicture(1003).Show();

		pause(); pause(); Adv.FadeIn();

		Msg(3018001); // [Cave Raider Guild Member] ...Ah, hello.

		Union.PlayAnim(2);

		Msg(3018002); // [Cave Raider Guild Member] There is a rather troublesome request. Would you be willing to take it?

		// C003 ---------------------------------------------------------------
		// Protagonist nods
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C004 ---------------------------------------------------------------
		Union.PlayAnim(0);

		Msg(3018003); // [Cave Raider Guild Member] Thank you very much! This is a great help.

		Union.Facial("Idle.Painful");

		Msg(3018004); // [Cave Raider Guild Member] We were in trouble, since hardly anyone would take the request.

		// C006 ---------------------------------------------------------------
		Union.Facial("Idle.Normal");
		Adv.PlayBgm(32); // Mysterious
		
		Msg(3018005); // [Cave Raider Guild Member] Actually, it is a request from a certain research institute.
		Msg(3018006); // [Cave Raider Guild Member] Apparently, they are developing an antidote that works on every poison confirmed in the Abyss.
		Msg(3018007); // [Cave Raider Guild Member] For that, they want large amounts of samples gathered from each layer of the Abyss up through the 5th Layer.
		Msg(3018008); // [Cave Raider Guild Member] I will give you a list of the samples to collect and the required amounts.

		// Accept quest: Poison Sample Collection
		Adv.QuestOrders(69);

		Msg(3018009); // [Cave Raider Guild Member] Please gather everything on the list and turn it in.

		Union.PlayAnim(1);

		Msg(3018010); // [Cave Raider Guild Member] Well then, please, I am counting on you.

		SetEvVal(EEventValue::SUB_POISON_RESEARCH, 1);

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.OnSaveAndEndEvent();
		Adv.RecallPanel();
	}
	//*************************************************************************
	//	MIA_3_018_20Deliver a large quantity of samples
	//
	//	[Condition]: [Black Whistle] (master) or above -> can dive to the 5th Layer
	//	[Location]: Cave Raider Guild Headquarters
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: When all samples have been collected, move to the Cave Raider Guild headquarters, or
	//	 Or, if you talk to a Cave Raider Guild member, this event occurs.
	//*************************************************************************
	void Sub301820_Adv()
	{
		Adv.StopBgm(1.5f);
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer(true, -1.f);
		auto Union  = Ctrl.SpawnActor(300, "0300UnionMember", true, 1.f);
		auto Habolg = Ctrl.SpawnActor(100, "0100Habolg"		, true, 0.8f);
		Habolg.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(0.5f);

		Ctrl.CreateSwitcher(1, 25, n"EvPos99");
		Ctrl.CreateSwitcher(2, 12, n"EvPos99");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Union);
		Ctrl.BindSwitcher(2, Habolg);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Player.LookAt(Union , true);
		Union .LookAt(Player, true);

		// Event background: Cave Raider Guild Headquarters
		auto Pic1003 = Ctrl.SpawnPicture(1003).Show();

		pause(); pause(); Adv.FadeIn();

		Union.PlayAnim(2);

		Msg(3018011); // [Cave Raider Guild Member] Oh, you gathered all the samples!

		// C002 ---------------------------------------------------------------
		Union.PlayAnim(1).Facial("Idle.Happy_EyeOpen");

		Msg(3018012); // [Cave Raider Guild Member] Thank you! It must have been hard, wasn't it?
		Msg(3018013); // [Guild Member] I think now they can finally make that new antidote. Thank you so much.

		// Settle quest: Gather Poison Samples
		Adv.QuestClear(69);

		// C004 ---------------------------------------------------------------
		// Here, insert a long blackout to show time passing.
		// The intended image is about 1 month after the above.
		// (A structure that presents the epilogue all at once here)
		Adv.MsgClose();
		Adv.BlackFadeOut(1.f);

		// C005 ---------------------------------------------------------------
		Ctrl.BindSwitcher(2, Player);
		Ctrl.SwitchCamera(2, false);

		Ctrl.DestroyPicture(Pic1003);

		// Event background: back alley
		auto Pic1001a = Ctrl.SpawnPicture(1001).Show();


		Player.LookAt(Habolg, true);
		Habolg.LookAt(Player, true);
		Adv.Wait(2.f);
		pause(); pause(); Adv.FadeIn(1.f);

		Msg(3018014); // [Habo] ...Oh!\n{NAME}huh.
		Msg(3018015); // [Habo] Come to think of it, you accepted a request to make a new antidote, right?

		// C007 ---------------------------------------------------------------
		// Protagonist nods
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C008 ---------------------------------------------------------------
		Habolg.Facial("Idle.BitterSmile");
		Adv.PlayBgm(32); // Mysterious
		
		Msg(3018016); // [Habo] I hear the research institute that made that request was shut down.

		// C009 ---------------------------------------------------------------
		Habolg.Facial("Idle.Normal");

		// Protagonist, surprised

		// C010 ---------------------------------------------------------------
		Player.Facial("Idle.Surprise_One");
		Habolg.PlayAnim(10);

		Msg(3018017); // [Habo] A while after you handed over the samples, the researchers started collapsing one after another for unknown reasons.
		Msg(3018018); // [Habo] It's not rare for researchers to succumb to poison, but the symptoms differed from the poison they were handling.

		// C012 ---------------------------------------------------------------
		Player.Facial("Idle.Normal");
		Habolg.Facial("Idle.BitterSmile");

		Msg(3018019); // [Habo] On top of that, for some reason, the chief researcher who looked the most soaked in poison was perfectly fine.

		// C013 ---------------------------------------------------------------
		Habolg.PlayAnim(0).Facial("Idle.Normal");

		Msg(3018020); // [Habo] Only after most of the researchers collapsed was the poison finally identified.

		// C014 ---------------------------------------------------------------
		Habolg.Facial("Idle.Angry");

		Msg(3018021); // [Habo] I hear they meant to make a new antidote, but ended up with a really nasty, powerful poison.

		// C015 ---------------------------------------------------------------
		Habolg.Facial("Idle.Normal");

		Msg(3018022); // [Habo] The chief researcher apparently tested the effects of poison on himself all the time.
		Msg(3018023); // [Habo] Because of that, the punchline was he ended up with an abnormal resistance to poison.

		// C017 ---------------------------------------------------------------
		Habolg.Facial("Idle.BitterSmile");

		Msg(3018024); // [Habo] From the start, an antidote that works on every poison in the Abyss seemed pretty suspicious.

		// C018 ---------------------------------------------------------------
		Habolg.Facial("Idle.Normal");

		Msg(3018025); // [Habo] Once you're a Black Whistle, you get a nose for dangerous requests like that.
		Msg(3018026); // [Habo] That's why there was no one who would take that request.

		// C020 ---------------------------------------------------------------
		// Protagonist, shocked
		Adv.MsgClose();
		Player.PlayAnim(14).Facial("Idle.Surprise_One");
		Adv.Wait(2.f);
		Player.PlayAnim(0).Facial("Idle.Normal");

		// C021 ---------------------------------------------------------------
		Habolg.PlayAnim(10).Facial("Idle.Happy");

		Msg(3018027); // [Habo] Ah ha ha! You only just became a Black Whistle. Can't be helped.

		// C022 ---------------------------------------------------------------
		Habolg.PlayAnim(0).Facial("Idle.Normal");

		Msg(3018028); // [Habo] Once you gain experience, you'll stop taking on odd requests.

		// "Poison Research" cleared
		EvCleared(EEventValue::SUB_POISON_RESEARCH);
		EventStatus.EventCleared(300);

		// Update event state
		UpdateEvent();

		// Player control becomes available here, and the series of quests is completed.
		Adv.OnSaveAndEndEvent();
		Adv.RecallPanel();
	}
//*****************************************************************************
//	MIA_3_022 Subquest arc: Mail Balloon
//*****************************************************************************
	//*************************************************************************
	//	MIA_3_022_20Deliver the Mail Balloon letter to the Cave Raider Guild
	//
	//	[Condition]: [Red Whistle] (Apprentice) or higher -> can dive as far as the 1st Layer
	//	[Location]: Cave Raider Guild Headquarters
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: Move to the Cave Raider Guild headquarters, or the Cave Raider Guild's
	//	 When you talk to a Cave Raider Guild member, this event occurs.
	//*************************************************************************
	void Sub302220_Adv()
	{
		Adv.StopBgm(1.5f);
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer(true, -1.f);
		auto Union  = Ctrl.SpawnActor(300, "0300UnionMember");
		auto Wife   = Ctrl.SpawnActor(500, "0500SeriousCaveRaidesWife", true, 1.f);
		auto Raider = Ctrl.SpawnActor(510, "0510SeriousCaveRaider");
		auto WifeB  = Ctrl.SpawnActor(501, "0500SeriousCaveRaidesWife");
		Wife.PlayAnimNo = 0;
		Raider.PlayAnimNo = 0;
		WifeB.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(0.5f);

		// Create switcher
		Ctrl.CreateSwitcher(1, 25, n"EvPos99");
		Ctrl.CreateSwitcher(2, 25, n"EvPos99");
		Ctrl.CreateSwitcher(3, 11, n"EvPos99");
		Ctrl.CreateSwitcher(4, 11, n"EvPos99");

		// Bind to camera
		Ctrl.BindSwitcher(1, Union);
		Ctrl.BindSwitcher(2, Player);
		Ctrl.BindSwitcher(2, Wife);
		Ctrl.BindSwitcher(3, Raider);
		Ctrl.BindSwitcher(4, WifeB);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);

		// Event background: Cave Raider Guild Headquarters
		auto Pic1003 = Ctrl.SpawnPicture(1003).Show();

		pause(); pause(); Adv.FadeIn();

		Msg(3022004); // [Cave Raider Guild Member] ...I see. So you found the letter left in the Mail Balloon.
		Msg(3022005); // [Cave Raider Guild Member] I see, I see. So that was content addressed to the family.
		Msg(3022006); // [Cave Raider Guild member] Then I'll tell you that Cave Raider's home, so please deliver it yourself.

		// C004 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut(1.f);
		Ctrl.DestroyPicture(Pic1003);

		// C005 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2, false);
		Wife.LookAt(Player);
		Player.LookAt(Wife, true);

		// Event background: back alley
		auto Pic1001a = Ctrl.SpawnPicture(1001).Show();
		Adv.Wait(1.f);

		Adv.PlayBgm(29); // Daily life 2
		pause(); pause(); Adv.FadeIn(1.f);

		Msg(3022007); // [Serious Cave Raider's Wife] ...Is this his letter?
		Msg(3022008); // [Serious Cave Raider's Wife] You're right... This is his handwriting all right.

		Adv.MsgClose();
		Adv.BlackFadeOut(1.5f);
		Ctrl.DestroyPicture(Pic1001a);

		// C007 ---------------------------------------------------------------
		Ctrl.SwitchCamera(3, false);

		// Event background: black fill
		auto Pic1012 = Ctrl.SpawnPicture(1012).Show();
		Adv.Wait(1.f);
		pause(); pause(); Adv.FadeIn(1.f);

		Adv.Wait(1.f);

		Msg(3022009); // [Letter] I'm probably done for. With the last of my strength, I write this.
		Msg(3022010); // [Letter] To my beloved wife and children,
		Msg(3022011); // [Letter] I have not been a good husband or father.
		Msg(3022012); // [Letter] But I will always watch over you. Until that day, someday, when the soul returns.
		Msg(3022013); // [Letter] I pray that this letter will reach the surface.

		Adv.MsgClose();
		Adv.BlackFadeOut();
		Ctrl.DestroyPicture(Pic1012);

		// C012 ---------------------------------------------------------------
		Wife.SetPos(-1.f).Hide();
		Raider.SetPos(1.f).Hide();
		Raider.Hide();
		Ctrl.BindSwitcher(4, Wife);
		Ctrl.BindSwitcher(4, Raider);
		Ctrl.SwitchCamera(4, false);
		WifeB.Facial("Idle.Sad_Close");
		Wife.PlayAnim(1).LookAt(Raider);

		// Event background: back alley
		auto Pic1001b = Ctrl.SpawnPicture(1001, bIsUMG: false).Show();

		pause(); pause(); Adv.FadeIn();

		Msg(3022014, 501); // [Serious Cave Raider's Wife] ...I never knew he had written something like this.
		Msg(3022015, 501); // [Serious Cave Raider's Wife] Thank you. For delivering that person's feelings.

		// C014 ---------------------------------------------------------------
		// Protagonist nods

		// C015 ---------------------------------------------------------------
		WifeB.Facial("Idle.Normal");

		Msg(3022016, 501); // [Serious Cave Raider's Wife] My husband, you see. He's quiet, and all he does is cave raiding.

		// C016 ---------------------------------------------------------------
//		WifeB.Facial("Idle.Sad_Close");

		Msg(3022017, 501); // [Serious Cave Raider's Wife] So I never imagined he truly felt this way...

		// C017 ---------------------------------------------------------------
		WifeB.Facial("Idle.Normal");

		Msg(3022018, 501); // [Serious Cave Raider's Wife] If it weren't for this letter, we would have never known. Thank you.

		// C018 ---------------------------------------------------------------
		//Protagonist shakes head left and right

		// C019 ---------------------------------------------------------------
		Adv.StopBgm(1.5f);
		WifeB.PlayAnim(1);

		Msg(3022019, 501); // [Serious Cave Raider's Wife] ...Hey, you!
		Msg(3022020, 501); // [Serious Cave Raider's Wife] Hey, come over here! A letter from you arrived!

		Ctrl.ExecSeq(SeqOut(WifeB));
		WifeB.PlayAnim(0);
		Raider.PlayAnim(0+25, 0.f); // #1852 Hand-keyed look-at
		Ctrl.ExecSeq(SeqIn(Wife, Raider), SeqIn(Raider)); // #1852

		// C021 ---------------------------------------------------------------
		Adv.PlayBgm(30); // Daily Life 3

		Msg(3022021); // [Serious Cave Raider] Letter?

		// C022 ---------------------------------------------------------------
		Wife.PlayAnim(0);
		Raider.PlayAnim(6).Facial("Idle.Surprise_One"); // #1852 Hand-keyed look-at

		Msg(3022022); // [Serious Cave Raider] Ah! That's...!?

		// C023 ---------------------------------------------------------------
		Raider.PlayAnim(0+25); // #1852 Hand-keyed look-at

		Msg(3022023); // [Serious Cave Raider] Throw that away!

		// C024 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Wife), SeqOut(Raider));
		Ctrl.ExecSeq(SeqIn(WifeB));

		Msg(3022024, 501); // [Serious Cave Raider's Wife] Ah ha ha ha...! The way he panicked!
		Msg(3022025, 501); // [Serious Cave Raider's Wife] You know. A little while ago, my husband got stranded.
		Msg(3022026, 501); // [Serious Cave Raider's Wife] That time, we happened to be saved by another cave raiding party and somehow made it back alive.
		Msg(3022027, 501); // [Serious Cave Raider's Wife] That must be the letter he wrote back then...

		// C028 ---------------------------------------------------------------
		WifeB.Facial("Idle.Happy");

		Msg(3022028, 501); // [Serious Cave Raider's Wife] I plan to treasure this letter for the rest of my life. Thank you!

		// C029 ---------------------------------------------------------------
		// Protagonist nods and smiles

		// Settle quest: Cave Raider's Letter
		Adv.QuestClear(57);
		// Remove item: Mail Balloon letter
		MIAStatus::PlayerDecItem(4906, 1, false);

		// "Mail Balloon" cleared
		EvCleared(EEventValue::SUB_TELEGRAM_SHIP);
		EventStatus.EventCleared();

		// Encyclopedia Serious Cave Raider
		ReleaseCharacter(510, 0);
		// Encyclopedia Serious Cave Raider's Wife
		ReleaseCharacter(500, 0);

		// Update event state
		UpdateEvent();

		// Player control becomes available here, and the series of quests is completed.
		Adv.OnSaveAndEndEvent();
		Adv.RecallPanel();
	}
//*****************************************************************************
//	MIA_3_023 Subquest arc: Move! Gondola
//*****************************************************************************
	//*************************************************************************
	//	MIA_3_023_10Accept request to deliver Big Gondola parts
	//
	//	[Condition]: [Red Whistle] (Apprentice) or higher -> can dive as far as the 1st Layer
	//	[Location]: Cave Raider Guild Headquarters
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: Move to the Cave Raider Guild headquarters, or the Cave Raider Guild's
	//	 When you talk to a mob character, this event occurs.
	//*************************************************************************
	void Sub302310_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();
		EventStatus.EventOrders(300);

		// Character loading
		auto Player = Ctrl.SpawnPlayer(false, -1.f);
		auto Union  = Ctrl.SpawnActor(300, "0300UnionMember", true, 1.f);

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(0.5f);

		// Create switcher
		Ctrl.CreateSwitcher(1, 25, n"EvPos99");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Union);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);

		// Event background: Cave Raider Guild Headquarters
		auto Pic1003 = Ctrl.SpawnPicture(1003).Show();
		pause(); pause(); Adv.FadeIn();

		Msg(3023001); // [Cave Raider Guild Member] Hello.

		// C002 ---------------------------------------------------------------
		Union.PlayAnim(2);
		Ctrl.ExecSeq(SeqIn(Player, Union), SeqLookAt(Union, Player));

		Msg(3023002); // [Cave Raider Guild Member] There is an urgent request right now. Would you take it on?

		// C003 ---------------------------------------------------------------
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C004 ---------------------------------------------------------------
		Union.PlayAnim(0);

		Msg(3023003); // [Cave Raider Guild Member] Do you know the Big Gondola in the 1st Layer?
		Msg(3023004); // [Cave Raider Guild Member] Actually, it's a little broken and won't move.
		Msg(3023005); // [Cave Raider Guild Member] So, for the repairs, the Cave Raiders headed for the Big Gondola, but...

		Union.PlayAnim(5, bLoop: false);

		Msg(3023006); // [Cave Raider Guild Member] It seems the parts needed for the repair weren't enough.

		// Popup: gondola parts(4900)
		auto Pic2032 = Ctrl.SpawnPicture(2032, true).In();

		Union.StopAnim().PlayAnim(1);

		Msg(3023007); // [Cave Raider Guild Member] Please urgently deliver this part to the Big Gondola. I am counting on you.

		Adv.MsgClose();
		Pic2032.Out().WaitAnime();
		Ctrl.DestroyPicture(Pic2032);

		// Accept quest: Parts Delivery
		Adv.QuestOrders(56);
		// Add item: gondola parts
		MIAStatus::PlayerAddItem(4900, 1, false);

		// *** No voice *** (game guidance by the system / delete if unnecessary)
//		Msg(3023008); // [Information] Received a Big Gondola Part. Let's hurry and deliver it.

		SetEvVal(EEventValue::SUB_MOVE_GONDOLA, 1);

		// Encyclopedia Cave Raider Guild member
		ReleaseCharacter(300, 0);

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.OnSaveAndEndEvent();
		Adv.RecallPanel();
	}
//*****************************************************************************
//	MIA_3_024 Subquest arc: Ecology Survey
//*****************************************************************************
	//*************************************************************************
	//	MIA_3_024_10Requested to survey the unexplored area
	//
	//	[Condition]: [Blue Whistle] (full-fledged) or higher -> can dive as far as the 2nd Layer
	//	[Location]: Cave Raider Guild Headquarters
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: Move to the Cave Raider Guild headquarters, or the Cave Raider Guild's
	//	 When you talk to a mob character, this event occurs.
	//*************************************************************************
	void Sub302410_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer(true, -1.f);
		auto Union  = Ctrl.SpawnActor(300, "0300UnionMember", true, 1.f);

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(0.5f);

		// Create switcher
		Ctrl.CreateSwitcher(1, 25, n"EvPos99");

		// Bind to camera
		Ctrl.BindSwitcher(1, Union);
		Ctrl.BindSwitcher(1, Player);

		Player.LookAt(Union, true);
		Union.LookAt(Player, true);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Adv.PlayBgm(32); // Mysterious
		Union.PlayAnim(2, 0.f);

		// Event background: Cave Raider Guild Headquarters
		auto Pic1003 = Ctrl.SpawnPicture(1003).Show();

		pause(); pause(); Adv.FadeIn();

		Msg(3024001); // [Cave Raider Guild Member] ...Thank you for responding to the summons.

		Union.PlayAnim(0, 0.5f);

		Msg(3024002); // [Cave Raider Guild Member] You were nominated by a certain Cave Raider, and we would like you to survey an unexplored region.

		int sel = Choice(
			// [Choice 1] If I was appointed, I'll do my best!
			3024003,
			// [Choice 2] Why was I chosen?
			3024004
		);

		// C003 ---------------------------------------------------------------
		// [Choice 1] If I was appointed, I'll do my best!
		if(sel == 0)
		{
			Adv.MsgClose();
			Player.PlayAnim(4, bLoop: false).WaitAnime();
			Union.PlayAnim(1);

			Msg(3024005); // [Cave Raider Guild Member] Well then, to explain in detail...
			Msg(3024006); // [Cave Raider Guild Member] An "unexplored region" was discovered around "*Undecided*" on the *th Layer.


			Msg(3024007); // [Cave Raider Guild Member] The request is to survey the primeval creatures living in this unexplored region.

			// Accept quest: Ecology Survey
			Adv.QuestOrders(58);

			Msg(3024008); // [Cave Raider Guild Member] In unexplored sections, you may be able to discover unknown primeval creatures.

			Union.PlayAnim(2, 0.5f);

			Msg(3024009); // [Cave Raider Guild Member] But please do not push yourself. Bringing the information back is more important.
			Msg(3024010); // [Cave Raider Guild member] Also, this client asked that their name be kept secret, so I cannot tell you.
			Msg(3024011); // [Cave Raider Guild Member] Well then, please take care of the survey.

			// Here, player control becomes available.
			// This means this request has been accepted.
			SetEvVal(EEventValue::SUB_BIOLOGICAL_RESEARCH, 1);

			EventStatus.EventOrders(300);

			// Update event state
			UpdateEvent();

			Adv.OnSaveAndEndEvent();
		}
		// C011 ---------------------------------------------------------------
		// [Choice 2] Why was I chosen?
		else
		{
			Union.Facial("Idle.Painful");

			Msg(3024012); // [Cave Raider Guild Member] As to why you were the one who was chosen...

			Union.Facial("Idle.Normal");

			Msg(3024013); // [Cave Raider Guild member] Now then, please consider carefully whether to accept the request.

			// Player control becomes available as is.
			// -> Does not count as having accepted the request, and to the Cave Raider Guild
			//  When you come, it starts again from the first process of this event.

			Adv.OnEndEvent();
		}

		Adv.RecallPanel();
	}
	//*************************************************************************
	//	MIA_3_024_30Report on the ecological survey of the unexplored region
	//
	//	[Condition]: [Blue Whistle] (full-fledged) or higher -> can dive as far as the 2nd Layer
	//	[Location]: Cave Raider Guild Headquarters
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: For the ecology survey quest, after the clear condition is met,
	//	 Move to the Cave Raider Guild headquarters, or the Cave Raider Guild's
	//	 When you talk to a mob character, this event occurs.
	//*************************************************************************
	void Sub302430_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer(true, -1.f);
		auto Habolg = Ctrl.SpawnActor(100, "0100Habolg"		, true, 0.8f);
		auto Union  = Ctrl.SpawnActor(300, "0300UnionMember", true, 1.f);
		Habolg.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(0.5f);

		// Create switcher
		Ctrl.CreateSwitcher(1, 25, n"EvPos99");
		Ctrl.CreateSwitcher(2, 12, n"EvPos99");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(2, Habolg);
		Ctrl.BindSwitcher(1, Union);

		Player.LookAt(Union, true);
		Union.LookAt(Player, true);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Union.PlayAnim(2, 0.f);

		// Event background: Cave Raider Guild Headquarters
		auto Pic1003a = Ctrl.SpawnPicture(1003).Show();

		pause(); pause(); Adv.FadeIn();

		Msg(3024016); // [Cave Raider Guild Member] Good work.

		Union.PlayAnim(0);

		Msg(3024017); // [Cave Raider Guild Member] I see, I see. This survey report is very well done.
		Msg(3024018); // [Cave Raider Guild Member] With this, the client should be satisfied as well.

		Union.PlayAnim(1);

		Msg(3024019); // [Cave Raider Guild Member] Then please take your reward, and then head home.

		// Settle quest: Ecology Survey
		Adv.QuestClear(58);

		// C005 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut(1.f);
		Ctrl.DestroyPicture(Pic1003a);
		Player.Hide();

		// C006 ---------------------------------------------------------------
		Union.SetPos(-1.2f);
		Ctrl.BindSwitcher(2, Union);
		Ctrl.SwitchCamera(2, false);

		Union.LookAt(Habolg, true).PlayAnim(0, 0.f);
		Habolg.LookAt(Union, true);

		// Event background: Cave Raider Guild Headquarters
		auto Pic1003b = Ctrl.SpawnPicture(1003).Show();
		Adv.Wait(1.f);
		pause(); pause(); Adv.FadeIn(1.f);

		Adv.Wait(0.4f);

		Msg(3024020); // [Habo] ...Apparently, it might have been easy for that kid.
		Msg(3024021); // [Cave Raider Guild Member] You seem quite concerned about that child.

		Habolg.PlayAnim(10);

		Msg(3024022); // [Habo] Yeah. That guy's got, how do I put it, a certain air about him.

		Habolg.PlayAnim(0).Facial("Idle.Happy_EyeOpen");

		Msg(3024023); // [Habo] Yes...

		Habolg.Facial("Idle.Normal");

		Msg(3024024); // [Habo] There's an air like they'll end up going somewhere outrageous someday.

		// "Ecology Survey" cleared
		EvCleared(EEventValue::SUB_BIOLOGICAL_RESEARCH);
		EventStatus.EventCleared(300);

		// Update event state
		UpdateEvent();

		// Player control becomes available here, and the series of quests is completed.
		Adv.OnSaveAndEndEvent();
		Adv.RecallPanel();
	}
//*****************************************************************************
//	MIA_3_026 Subquest arc: Legendary Recipe
//*****************************************************************************
	//*************************************************************************
	//	MIA_3_026_10Legendary recipe
	//
	//	[Condition]: [Black Whistle] (master) or above -> can dive to the 5th Layer
	//	[Location]: Cave Raider Guild Headquarters
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: By accepting this quest on the quest board,
	//	 Going to the Cave Raider Guild Headquarters triggers the following event.
	//*************************************************************************
	void Sub302610_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();
		EventStatus.EventOrders(300);

		// Character loading
		auto Player = Ctrl.SpawnPlayer(true, -1.f);
		auto Union  = Ctrl.SpawnActor(300, "0300UnionMember", true, 1.f);

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(0.5f);

		// Create switcher
		Ctrl.CreateSwitcher(1, 25, n"EvPos99");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Union);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Player.LookAt(Union, true);
		Union.LookAt(Player, true);

		// Event background: Cave Raider Guild Headquarters
		auto Pic1003 = Ctrl.SpawnPicture(1003).Show();
		pause(); pause(); Adv.FadeIn();

		Msg(3026001); // [Cave Raider Guild Member] Are you the Cave Raider who accepted the request?

		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		Union.PlayAnim(2);

		Msg(3026002); // [Cave Raider Guild Member] I see. Please take care of this.

		Union.PlayAnim(0);

		Msg(3026003); // [Cave Raider Guild member] Now then, as for the contents of the request... A little while ago, while organizing the archives, I found an interesting document.
		Msg(3026004); // [Cave Raider Guild Member] That text was a cooking recipe. When I deciphered it, I found it was left by a legendary Black Whistle.
		Msg(3026005); // [Cave Raider Guild member] A Cave Raider who mastered only cooking and, despite never finding even one Relic of Grade-3 or higher, rose all the way to Black Whistle.
		Msg(3026006); // [Cave Raider Guild member] The dish from that recipe, they said, has a super fatigue-recovery effect: just one bite relieves fatigue throughout the whole body.
		Msg(3026007); // [Cave Raider Guild member] The contents were far too unrealistic, but since it was a recipe made by a legendary Black Whistle, we decided to verify that document.

		Union.PlayAnim(1);

		Msg(3026008); // [Cave Raider Guild Member] So, I would like you to bring the ingredients and seasonings needed for that dish.
		Msg(3026009); // [Cave Raider Guild Member] Of course, once the dish is finished, we would like you to taste it as well.

		Union.PlayAnim(0);

		Msg(3026010); // [Cave Raider Guild Member] This is a memo of what is needed. Please take care of gathering the materials.

		// Accept quest: Legendary Recipe
		Adv.QuestOrders(70);

		SetEvVal(EEventValue::SUB_LEGENDARY_RECIPE, 2);

		// Update event state
		UpdateEvent();

		// TownMAPReturned there, and you can play from here.
		// Check the memo on the menu's quest screen. Display the owned count and the required count.
		Adv.OnSaveAndEndEvent();
		Adv.RecallPanel();
	}
	//*************************************************************************
	//	MIA_3_026_20Legendary recipe tasting
	//
	//	[Condition]: [Black Whistle] (master) or above -> can dive to the 5th Layer
	//	[Location]: Cave Raider Guild Headquarters
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Once all materials are gathered and you go to the Cave Raider Guild Headquarters, the following event occurs.
	//*************************************************************************
	void Sub302620_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer(true, -1.f);
		auto Union  = Ctrl.SpawnActor(300, "0300UnionMember", true, 1.f);

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(0.5f);

		// Create switcher
		Ctrl.CreateSwitcher(1, 25, n"EvPos99");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Union);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Player.LookAt(Union, true);
		Union.LookAt(Player, true);

		// Event background: Cave Raider Guild Headquarters
		auto Pic1003 = Ctrl.SpawnPicture(1003).Show();
		pause(); pause(); Adv.FadeIn();

		Msg(3026011); // [Cave Raider Guild Member] It seems you gathered all the materials we requested.

		Union.PlayAnim(2);

		Msg(3026012); // [Cave Raider Guild Member] Let me check just to be sure.

		// C003 ---------------------------------------------------------------
		// Popup: Rare Fish Meat
		auto Pic2056 = Ctrl.SpawnPicture(2056, true).In(true);

		Union.PlayAnim(0);

		Msg_(3026013);// [Cave Raider Guild Member] ......

		Pic2056.Out();
		Union.PlayAnim(4, bLoop: false);

		Msg(3026014); // [Cave Raider Guild Member] Yes, certainly. I have confirmed that everything is complete.
		Msg(3026015); // [Cave Raider Guild Member] Well then, we will start cooking now, so please wait a moment.

		Adv.MsgClose();
		Adv.BlackFadeOut(1.f);

		Union.StopAnim(0.f);

		// C006 ---------------------------------------------------------------
		// Knife sound (tap tap)SE
		// Stir-fry sound (sizzle)SE
		int Food = 6250; // Salted Rare Fish Roast
		// CookingSEof play
		PlayCookingSE(Food);
		Adv.Wait(3.f);

		// C008 ---------------------------------------------------------------
		pause(); pause(); Adv.FadeIn(1.f);

		// Food popup
		PrintLog("GetFoodPopup(Food): " + GetFoodPopup(Food));
		auto FoodPopup = Ctrl.SpawnPicture(GetFoodPopup(Food), true).In(true);
		Adv.PlayBgm(108, 1.f); // Cooking rating: average

		// [Information] "{ITEM}is ready!
		auto MsgInfo = MIADatabase::GetEventMessage(9001032);
		MsgInfo.Message = Adv.GI.FTextReplaceItemName(MsgInfo.Message, Food);
		Adv.Msg(9001032, MsgInfo, LogParam: Food);

		Adv.PlayBgm(7);
		Union.PlayAnim(1);

		Msg(3026016); // [Cave Raider Guild Member] ...Sorry to keep you waiting.
		Msg(3026017); // [Cave Raider Guild Member] This is the dish recreated from the documents. Please, have a taste.

		Player.PlayAnim(22).Facial("Idle.Eat");

		Msg(3026018); // [Narration]{NAME}nervously tried one bite. Then...

		Player.PlayAnim(0).Facial("Idle.Yummy");

		Msg(3026019); // [Narration] Your fatigue vanished, making you feel lighter!

		FoodPopup.Out();
		Player.Facial("Idle.Happy_EyeOpen");
		Union.PlayAnim(2);

		Msg(3026020); // [Cave Raider Guild Member] How is it?

		Player.Facial("Idle.Normal");
		Union.PlayAnim(0).Facial("Idle.Happy");

		Msg(3026021); // [Cave Raider Guild Member] I see. You also felt your fatigue lift, you say.
		Msg(3026022); // [Cave Raider Guild Member] I see, this appears to be genuine. As expected of a recipe left by the legendary Black Whistle.
		Msg(3026023); // [Cave Raider Guild member] I also sampled a bite a moment ago, and like you, I felt as if my fatigue had lifted.

		Union.Facial("Idle.Normal");

		Msg(3026024); // [Cave Raider Guild member] However, every ingredient used was expensive, so gathering them will be quite difficult.

		Union.PlayAnim(5, bLoop: false);

		Msg(3026025); // [Cave Raider Guild Member] Unfortunately... it seems commercialization is difficult.
		Msg(3026026); // [Cave Raider Guild Member] It may not be much of a thanks, but I will give you a copy of this recipe.
		Msg(3026027); // [Cave Raider Guild member] If you could gather the ingredients, you should be able to make it again.

		// Settle quest: Legendary Recipe
		Adv.QuestClear(70);
		// Unlock recipe: Salted Rare Fish Roast
		FlagManReleaseRecipe(Food);

		// [Information] "{ITEM}"'s recipe obtained!
		MsgInfo = MIADatabase::GetEventMessage(9001033);
		MsgInfo.Message = Adv.GI.FTextReplaceItemName(MsgInfo.Message, Food);
		Adv.Msg(9001033, MsgInfo, LogParam: Food);

		Union.StopAnim().PlayAnim(1).Facial("Idle.Happy_EyeOpen");

		Msg(3026028); // [Cave Raider Guild Member] Thank you very much for today.

		// "Legendary Recipe" cleared
		EvCleared(EEventValue::SUB_LEGENDARY_RECIPE);
		EventStatus.EventCleared(300);

		// Update event state
		UpdateEvent();

		Adv.OnSaveAndEndEvent();
		Adv.RecallPanel();
	}
//*****************************************************************************
//	MIA_4_027 Character Quest arc: Black Whistle Habo
//*****************************************************************************
	//*************************************************************************
	//	MIA_4_027_10Hear about White Whistles from Habo
	//
	//	[Condition]: [Blue Whistle] (full-fledged) or higher -> can dive as far as the 2nd Layer
	//			:MIA_2_007_11Decide to search for Tiare cleared
	//	[Place]: Laffi's house
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: The event occurs when you go to Laffi's house.
	//*************************************************************************
	void Chr402710_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();
		EventStatus.EventOrders(110);

		// Character loading
		auto Player = Ctrl.SpawnPlayer(false, -1.f);
		auto Habolg = Ctrl.SpawnActor(100, "0100Habolg", false, 0.8f);
		Habolg.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(0.7f);

		// Create switcher
		Ctrl.CreateSwitcher(1, 12, n"EvPos99");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Habolg);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);

		// Event background: Laffi's shop
		auto Pic1014 = Ctrl.SpawnPicture(1014).Show();

		// Door opensSE
		// Bell sound (chime)
		Adv.PlaySe(EEventSE::Store_Visit);
		pause(); pause(); Adv.FadeIn();
		Adv.Wait(1.f);

		// Show Habo
		Habolg.Facial("Idle.Happy_EyeOpen");
		Ctrl.ExecSeq(SeqIn(Habolg, Ctrl.LookAtCamera()));

		Msg(4027001); // [Habo] ...Oh,{NAME}huh!

		// C002 ---------------------------------------------------------------
		Habolg.Facial("Idle.Normal");

		// Protagonist, surprised
		Player.PlayAnim(6,0.3f).Facial("Idle.Surprise_One");
		Ctrl.ExecSeq(SeqIn(Player, Habolg), SeqLookAt(Habolg, Player));

		// C003 ---------------------------------------------------------------
		Msg(4027002); // [Habo] What are you so surprised about?

		Player.PlayAnim(0).Facial("Idle.Normal");

		Msg(4027003); // [Habo] ...Hm? You're asking why I'm here?
		Msg(4027004); // [Habo] Come to think of it, I usually meet you inside the Abyss.
		Msg(4027005); // [Habo] I guess it's the first time we've met up here...

		// C007 ---------------------------------------------------------------
		// Protagonist nods.
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C008 ---------------------------------------------------------------
		Msg(4027006); // [Habo] This is my house, you know? Me being here isn't strange, right?
		Msg(4027007); // [Habo] Once in a while, instead of cave raiding, how about we talk at ease over Laffi's cooking?

		// C010 ---------------------------------------------------------------
		Adv.StopBgm();
		Adv.TimeElapsed();

		// C011 ---------------------------------------------------------------
		Msg(4027008); // [Habo] ...White Whistles are the equivalent to state secrets.

		Habolg.PlayAnim(2);

		Adv.PlayBgm(32); // Mysterious
		Msg(4027009); // [Habo] So even I don't know accurate information about White Whistles.
		Msg(4027010); // [Habo] Anything other than what I have actually seen and heard in person is nothing more than rumor.

		Habolg.PlayAnim(0);

		Msg(4027011); // [Habo] In particular, we get almost no information about the Relics White Whistles have.

		Adv.MsgClose();
		Player.PlayAnim(15);
		Adv.Wait(2.f);
		Player.PlayAnim(0);
		Habolg.PlayAnim(2);

		Msg(4027012); // [Habo] In principle, White Whistles are only allowed to possess up to Grade-1 Relics, but...
		Msg(4027013); // [Habo] You really think they follow that rule?
		Msg(4027014); // [Habo] What Relics a White Whistle has hidden away, and what they're equipped with, is beyond imagining.

		Habolg.PlayAnim(0);

		Msg(4027015); // [Habo] That's how incredible White Whistles are.

		Adv.MsgClose();
		Player.PlayAnim(2);
		Adv.Wait(2.f);
		Player.PlayAnim(0);
		Habolg.PlayAnim(10);

		Msg(4027016); // [Habo] Well, I don't plan to end as a Black Whistle either.

		Habolg.PlayAnim(0);

		Msg(4027017); // [Habo] Just between us, to become a White Whistle, you have to go to the 5th Layer.

		Habolg.Facial("Idle.Angry");

		Msg(4027018); // [Habo] But a Black Whistle is only allowed to cave raid alone as far as the 4th Layer.

		Player.Facial("Idle.Angry");

		Msg(4027019); // [Habo] Do you understand what this means? In short, to become a White Whistle...

		Player.Facial("Idle.Normal");
		Habolg.Facial("Idle.Normal");

		Msg(4027020); // [Habo] It means either joining under some White Whistle, or diving into the 5th Layer on your own.

		Player.Facial("Idle.Angry");

		Msg(4027021); // [Habo] Speaking of which, of those who do become White Whistles...

		Habolg.PlayAnim(10).Facial("Idle.Happy_EyeOpen");

		Msg(4027022); // [Habo] Word is, most of them dove down on their own. Ah ha ha ha!

		Adv.MsgClose();
		Player.PlayAnim(3).Facial("Idle.BitterSmile").NoLook();
		Adv.Wait(2.f);

		// C026 ---------------------------------------------------------------
//		Msg(4027023); // [Information]{NAME}'s skill went up a little!

		// * This quest has no reward, so provisionally the skill-up
		//  I tried adding the process. Delete it if unnecessary.

		// "Black Whistle Habo" cleared
		EvCleared(EEventValue::CHR_HABOLG_BLACK_WHISTLE);
		EventStatus.EventCleared(110);

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.OnSaveAndEndEvent();
		Adv.RecallPanel();
	}
//*****************************************************************************
//	MIA_4_028 Character quest arc: White Whistle Enthusiast
//*****************************************************************************
	//*************************************************************************
	//	MIA_4_028_10 Hear about White Whistles from Habo again
	//
	//	[Condition]: [Blue Whistle] (full-fledged) or higher -> can dive as far as the 2nd Layer
	//			:MIA_4_027_10"Hear about White Whistles from Hablog" already cleared
	//	[Place]: Laffi's house
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	* However, if it occurs consecutively after clearing the quest above,
	//	 There is a chance it will be annoying, so I want to add a condition to avoid that.
	//	 For example, something like the following.
	//	- After the quest above, in-game time became the next day.
	//	- After the quest above, has dived into the Abyss at least once.
	//
	//	Note: The event occurs when you go to Laffi's house.
	//*************************************************************************
	void Chr402810_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();
		EventStatus.EventOrders(110);

		// Character loading
		auto Player   = Ctrl.SpawnPlayer(false, -1.f);
		auto Habolg   = Ctrl.SpawnActor(100, "0100Habolg", false,  0.8f);
		auto Shiggy   = Ctrl.SpawnActor(150, "0150Shiggy", false, -1.f);
		auto Nat      = Ctrl.SpawnActor(160, "0160Nat"   , false,  1.f);
		auto Bondrewd = Ctrl.SpawnActor( 50, "0050Bondrewd");
		Habolg.PlayAnimNo = 0;
		Bondrewd.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(0.7f);

		// Create switcher
		Ctrl.CreateSwitcher(1, 12, n"EvPos99");
		Ctrl.CreateSwitcher(2, 14, n"EvPos99");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Habolg);
		Ctrl.BindSwitcher(1, Shiggy);
		Ctrl.BindSwitcher(1, Nat);
		Ctrl.BindSwitcher(2, Bondrewd);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);

		// Event background: Laffi's shop
		auto Pic1014 = Ctrl.SpawnPicture(1014).Show();

		// Door opensSE
		// Bell sound (chime)
		Adv.PlaySe(EEventSE::Store_Visit);
		pause(); pause(); Adv.FadeIn();
		Adv.Wait(1.f);

		Habolg.PlayAnim(10).Facial("Idle.Happy_EyeOpen");
		Ctrl.ExecSeq(SeqIn(Habolg, Ctrl.LookAtCamera()));

		Msg(4028001); // [Habo] Welcome!

		// C002 ---------------------------------------------------------------
		Habolg.PlayAnim(0).Facial("Idle.Normal");
		Adv.StopBgm();
		Ctrl.ExecSeq(SeqIn(Player, Habolg), SeqLookAt(Habolg, Player));

		Msg(4028002); // [Habo] Right now, Nat and Shiggy happen to be here too.

		// C003 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Player), SeqOut(Habolg));

		Ctrl.ExecSeq(SeqIn(Shiggy, Ctrl.LookAtCamera()), SeqIn(Nat, Ctrl.LookAtCamera()));

		Msg(4028003); // [Nat] Yo! You got some business too?
		Msg(4028004); // [Shiggy] We came to see Habo while we were out delivering letters.

		// C005 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Shiggy), SeqOut(Nat));
		Habolg.Facial("Idle.Happy_EyeOpen");
		Ctrl.ExecSeq(SeqIn(Player, Habolg), SeqIn(Habolg, Player));

		Msg(4028005); // [Habo] Well then, let's all talk while we eat Laffi's cooking.

		// C006 ---------------------------------------------------------------
		Habolg.Facial("Idle.Normal");
		// Protagonist nods
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C007 ---------------------------------------------------------------
		Adv.BlackFadeOut();
		Player.Hide();
		Habolg.SetPos(0.f).LookAtCamera(true);
		Habolg.Facial("Idle.Angry");
		Adv.TimeElapsed();

		// C008 ---------------------------------------------------------------
		Adv.PlayBgm(32); // Mysterious
		Msg(4028006); // [Habo] ...White Whistle Bondrewd. That guy's dangerous. A monster.

		Habolg.Facial("Idle.BitterSmile");

		Msg(4028007); // [Habo] In a mere 10 years or so, he pulled off one thing after another that no one else could.

		Habolg.Facial("Idle.Normal");

		Msg(4028008); // [Habo] He pioneered routes which were previously impenetrable.
		Msg(4028009); // [Habo] Secured a base that can operate even in the deep layers...
		Msg(4028010); // [Habo] He pushed the stalled cave raiding technology ahead by two leaps.
		Msg(4028011); // [Habo] Come to think of it, there was that time a swarm of winged insects filled the whole pit, right?
		Msg(4028012); // [Habo] Bondrewd was the one who wiped that out, too.

		// C015 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Habolg), SeqIn(Shiggy), SeqIn(Nat, Ctrl.LookAtCamera()));

		Shiggy.PlayAnim(15).Facial("Idle.BitterSmile");

		Msg(4028013); // [Shiggy] Somehow, you sound like a good person...

		Shiggy.PlayAnim(0).Facial("Idle.Normal").LookAtCamera();
		Nat.PlayAnim(3);

		Msg(4028014); // [Nat] What’s so dangerous about him?

		// C015 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Shiggy), SeqOut(Nat), SeqIn(Habolg, Ctrl.LookAtCamera()));

		Msg(4028015); // [Habo] His methods are unprecedented.
		Msg(4028016); // [Habo] He illegally sells Relics and information about the Depths to whoever he wishes.
		Msg(4028017); // [Habo] With medicines found through human experimentation, he gained a huge sum of foreign money and used it as the basis for his development.

		Habolg.PlayAnim(2).Facial("Idle.Angry");

		Msg(4028018); // [Habo] If they find the winged insects' source is water, they pour in deadly poison...
		Msg(4028019); // [Habo] They set fire to plants and animals that get in the way of securing the route...

		Habolg.Facial("Idle.Normal");

		Msg(4028020); // [Habo] Doesn't care who's around. Wipes out the whole surrounding area.

		Habolg.PlayAnim(0).Facial("Idle.Happy");

		Msg(4028021); // [Habo] They trample good tradition and Cave Raider pride entirely, and bring the dawn.

		Habolg.PlayAnim(10).Facial("Idle.Happy_EyeOpen");

		Msg(4028022); // [Habo] Hence why he is known as the Sovereign of Dawn!

		// C025 ---------------------------------------------------------------
		Nat.PlayAnim(0, 0.f).Facial("Idle.Angry");
		Ctrl.ExecSeq(SeqOut(Habolg), SeqIn(Shiggy, Ctrl.LookAtCamera()), SeqIn(Nat));
		Nat.PlayAnim(3);

		Msg(4028023); // [Nat] I can't believe how excited you sound about this.

		Shiggy.Facial("Idle.BitterSmile").LookAt(Nat);

		Msg(4028024); // [Shiggy] It's because he's a White Whistle enthusiast...

		// C026 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Shiggy), SeqOut(Nat), SeqIn(Habolg, Ctrl.LookAtCamera()));
		Habolg.PlayAnim(0).Facial("Idle.Normal");

		Msg(4028025); // [Habo] Come to think of it, whatever he did, he's also wanted overseas on unspecified charges.
		Msg(4028026); // [Habo] Countless people approached for the bounty, but every one of them went missing.
		Msg(4028027); // [Habo] Now they're scared, and nobody goes near.

		Habolg.PlayAnim(10);

		Msg(4028028); // [Habo] I've run into mind-blowing primeval creatures and Cave Raiders touched by madness before, but...

		Habolg.PlayAnim(0);

		Msg(4028029); // [Habo] The impression when I met Bondrewd was different from any of them.

		// C031 ---------------------------------------------------------------
		// Here, display Bondrewd as an image scene.
		// Fade to black, set the background to somewhere on the 5th Layer, and display Bondrewd's character.
		Adv.MsgClose();
		Adv.BlackFadeOut(1.f);
		Ctrl.DestroyPicture(Pic1014);

		Ctrl.SwitchCamera(2, false);

		auto Pic1012 = Ctrl.SpawnPicture(1012).Show();

		pause(); pause(); Adv.FadeIn(1.f);

		Msg(4028030); // [Habo] Something unidentifiable is wearing a mask and playing at being human.
		Msg(4028031); // [Habo] If monsters do lurk in the Abyss...
		Msg(4028032); // [Habo] He is one of them.

		// C035 ---------------------------------------------------------------
//		Msg(4028033); // [Information]{NAME}'s skill went up a little!

		// * This quest has no reward, so
		//  Provisionally tried adding a skill-up process.
		//  If unnecessary, please delete it.

		// "White Whistle Enthusiast" cleared
		EvCleared(EEventValue::CHR_HABOLG_WHITE_WHISTLE);
		EventStatus.EventCleared(110);

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.OnSaveAndEndEvent();
		Adv.RecallPanel();
	}
//*****************************************************************************
//	MIA_4_029 Character Quest arc Letter to Laffi
//*****************************************************************************
	//*************************************************************************
	//	MIA_4_029_20Deliver Habo's letter to Laffi
	//
	// [Condition]: [Blue Whistle] (full-fledged) or higher -> can dive as far as the 2nd Layer
	// [Place]: Laffi's house
	// [Time]: day
	// [Weather]: unspecified (sunny)
	//
	// Note: After receiving the letter from Hablog to Laffi,
	// An event occurs when you go to Laffi's house.
	//*************************************************************************
	void Chr402920_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer(false, -1.f);
		auto Laffy  = Ctrl.SpawnActor(110, "0110Laffy" , false, 1.f);
		auto Habolg = Ctrl.SpawnActor(100, "0100Habolg", true);
		auto LaffyB = Ctrl.SpawnActor(111, "0110Laffy" , false);
		Laffy.PlayAnimNo = 0;
		Habolg.PlayAnimNo = 0;
		LaffyB.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(0.7f);

		// Create switcher
		Ctrl.CreateSwitcher(1, 25, n"EvPos99");
		Ctrl.CreateSwitcher(2, 12, n"EvPos99");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Laffy);
		Ctrl.BindSwitcher(2, Habolg);
		Ctrl.BindSwitcher(1, LaffyB);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Laffy.LookAt(Player).Facial("Idle.Happy_EyeOpen");

		// Event background: Laffi's shop
		auto Pic1014 = Ctrl.SpawnPicture(1014).Show();

		// Door opensSE
		// Bell sound (chime)
		Adv.PlaySe(EEventSE::Store_Visit);
		pause(); pause(); Adv.FadeIn();
		Adv.Wait(1.f);

		LaffyB.Facial("Idle.Happy_EyeOpen");
		Ctrl.ExecSeq(SeqIn(LaffyB));

		Msg(4029007, 111); // [Laffi] Oh, welcome. What brings you here today?

		Adv.MsgClose();
		Ctrl.ExecSeq(SeqOut(LaffyB));
		Ctrl.ExecSeq(SeqIn(Player, Laffy), SeqIn(Laffy, Player));
		Player.PlayAnim(9, bLoop: false).WaitAnime();

		Laffy.Facial("Idle.Normal");

		Msg(4029008); // [Laffi] A letter from my Habo?

		Laffy.PlayAnim(1).Facial("Idle.Happy");

		Msg(4029009); // [Laffi] Thanks for going out of your way to deliver it.

		// Settle quest: Letter to Laffi
		Adv.QuestClear(79);
		// Remove item: Habo's letter
		MIAStatus::PlayerDecItem(4903, 1, false);

		Laffy.PlayAnim(0).Facial("Idle.Normal");

		Msg(4029010); // [Laffi] Let's see... I wonder what it says...

		Adv.MsgClose();
		Adv.BlackFadeOut(1.f);

		// C005 ---------------------------------------------------------------
		Pic1014.Hide();
		Ctrl.SwitchCamera(2, false);

		// Event background: black fill
		auto Pic1012a = Ctrl.SpawnPicture(1012).Show();
		Adv.Wait(1.f);

		Adv.PlayBgm(32);	// Mysterious
		pause(); pause(); Adv.FadeIn(1.f);

		Msg(4029011); // [Letter] Laffi, how are you? I'm doing just fine!

		Habolg.PlayAnim(10).Facial("Idle.Happy");

		Msg(4029012); // [Letter] Today, I found a Grade-1 Relic. Amazing, right!

		Habolg.Facial("Idle.Happy_EyeOpen");

		Msg(4029013); // [Letter] I can sense that more treasures are hidden nearby, so I've decided to keep digging around in the 3rd Layer.

		Habolg.PlayAnim(0).Facial("Idle.Normal");

		Msg(4029014); // [Letter] I was just starting to miss your spicy stew, but it can't be helped.

		Habolg.PlayAnim(1);

		Msg(4029015); // [Letter] I want to become a White Whistle soon and give you a good life. Bear with it just a little longer.

		Habolg.PlayAnim(2).Facial("Idle.Happy_EyeOpen");

		Msg(4029016); // [Letter] Bye for now!
		Msg(4029017); // [Letter] From your future White Whistle Habo.
		Msg(4029018); // [Laffi] Oh, Habo...

		Adv.MsgClose();
		Adv.BlackFadeOut(1.f);
		// C013 ---------------------------------------------------------------
		Ctrl.DestroyPicture(Pic1012a);

		Ctrl.SwitchCamera(1, false);
		Pic1014.Show();
		Laffy.Facial("Idle.BitterSmile");
		Adv.Wait(1.f);
		pause(); pause(); Adv.FadeIn(1.f);

		Msg(4029019); // [Laffi] No matter how much time passes, the letters are still like a child's.

		Player.Facial("Idle.BitterSmile");
		Laffy.PlayAnim(5, bLoop: false).Facial("Idle.Normal");

		Msg(4029020); // [Laffi] Honestly, no one should become a Cave Raider's wife.

		Player.Facial("Idle.Normal");
		Laffy.StopAnim().PlayAnim(1).Facial("Idle.Happy");

		Msg(4029021); // [Laffi] Then, as thanks for the letter, I'll treat you to my cooking. Don't hold back, eat up.

		// C016 ---------------------------------------------------------------
		Laffy.Facial("Idle.Normal");
		// Protagonist nods.
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).Facial("Idle.Happy").WaitAnime();

		// C017 ---------------------------------------------------------------
		// Event background: black fill
		auto Pic1012b = Ctrl.SpawnPicture(1012, true).In().WaitAnime();

		// tap tap tapSE
		int Food = 6040; // Mustard Steamed Bun
		// CookingSEof play
		PlayCookingSE(Food);
		Adv.Wait(3.f);

		// 0017a ---------------------------------------------------------------
		pause(); pause(); Adv.FadeIn(1.f);

		// Food popup
		PrintLog("GetFoodPopup(Food): " + GetFoodPopup(Food));
		auto FoodPopup = Ctrl.SpawnPicture(GetFoodPopup(Food), true).In(true);
		Adv.PlayBgm(109, 1.f); // High cooking rating

		// [Information] "{ITEM}is ready!
		auto MsgInfo = MIADatabase::GetEventMessage(9001032);
		MsgInfo.Message = Adv.GI.FTextReplaceItemName(MsgInfo.Message, Food);
		Adv.Msg(9001032, MsgInfo, LogParam: Food);

		Msg(4029022); // [Narration] Laffi's cooking was very delicious. It tasted just a little of tears.

		FoodPopup.Out();

		// * There is no reward, so it would be good if a recipe can be obtained here.
		// Unlock recipe: Steamed Mustard Bun
		FlagManReleaseRecipe(Food);

		// [Information] "{ITEM}"'s recipe obtained!
		MsgInfo = MIADatabase::GetEventMessage(9001033);
		MsgInfo.Message = Adv.GI.FTextReplaceItemName(MsgInfo.Message, Food);
		Adv.Msg(9001033, MsgInfo, LogParam: Food);

		// "Letter to Laffi" cleared
		EvCleared(EEventValue::CHR_HABOLG_LETTER);
		EventStatus.EventCleared();

		// Update event state
		UpdateEvent();

		// Player control becomes available here, and the series of quests is completed.
		Adv.OnSaveAndEndEvent();
		Adv.RecallPanel();
	}
//*****************************************************************************
//	MIA_4_030 Character quest arc: Laffi 1
//*****************************************************************************
	//*************************************************************************
	//	MIA_4_030_10Opening10Anniversary celebration preparations
	//
	//	[Condition]: [Red Whistle] (Apprentice) or higher -> can dive as far as the 1st Layer
	//	[Place]: Laffi's house
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: The event occurs when you go to Laffi's house.
	//*************************************************************************
	void Chr403010_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();
		EventStatus.EventOrders(110);

		// Character loading
		auto Player = Ctrl.SpawnPlayer(false, 0.f);
		auto Laffy  = Ctrl.SpawnActor(110, "0110Laffy" , false);
		auto Nat    = Ctrl.SpawnActor(160, "0160Nat"   , false, -1.f);
		auto Shiggy = Ctrl.SpawnActor(150, "0150Shiggy", false,  1.f);
		Laffy.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(0.7f);

		// Create switcher
		Ctrl.CreateSwitcher(1, 25, n"EvPos99");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Laffy);
		Ctrl.BindSwitcher(1, Nat);
		Ctrl.BindSwitcher(1, Shiggy);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Adv.PlayBgm(28); // Daily life 1

		// Event background: Laffi's shop
		auto Pic1014 = Ctrl.SpawnPicture(1014).Show();

		// Door opensSE
		// Bell sound (chime)
		Adv.PlaySe(EEventSE::Store_Visit);
		pause(); pause(); Adv.FadeIn();
		Adv.Wait(1.f);

		// C002 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqIn(Laffy));

		Msg(4030001); // [Laffi] ...Welcome.

		// C003 ---------------------------------------------------------------
		Laffy.PlayAnim(1).Facial("Idle.Happy_EyeOpen");

		Msg(4030002); // [Laffi] Oh my, if it isn't some little customers.

		// C004 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Laffy));
		Ctrl.ExecSeq(SeqIn(Nat, Ctrl.LookAtCamera()), SeqIn(Player, Ctrl.LookAtCamera()), SeqIn(Shiggy, Ctrl.LookAtCamera()));

		Msg(4030003); // [Shiggy] Hello, Laffi. I brought the package you asked for.

		// C005 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Shiggy), SeqOut(Player), SeqOut(Nat));
		Laffy.Facial("Idle.Normal");
		Ctrl.ExecSeq(SeqIn(Laffy));
		Laffy.PlayAnim(0);

		Msg(4030004); // [Laffi] Oh, thank you. Then just leave it there, would you?

		// C006 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Laffy));
		Shiggy.SetPos(0.f);
		Ctrl.ExecSeq(SeqIn(Shiggy));

		Msg(4030005); // [Shiggy] Yes.

		// C007 ---------------------------------------------------------------
		// Put down luggageSE

		Msg(4030006); // [Shiggy] Still, this many orders... Is something going on?

		// C008 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Shiggy), SeqIn(Laffy));

		Msg(4030007); // [Laffi] I'm thinking of holding this shop's 10th opening anniversary soon.

		// C009 ---------------------------------------------------------------
		Laffy.PlayAnim(7);

		Msg(4030008); // [Laffi] Come by and I'll treat you.

		// C010 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Laffy));
		Shiggy.SetPos(1.f);
		Ctrl.ExecSeq(SeqIn(Nat, Ctrl.LookAtCamera()), SeqIn(Player, Ctrl.LookAtCamera()), SeqIn(Shiggy, Ctrl.LookAtCamera()));

		Msg(4030009); // [Nat] Really!?!? Alright!

		// C011 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Nat), SeqOut(Player), SeqOut(Shiggy));
		Ctrl.ExecSeq(SeqIn(Laffy));
		Laffy.PlayAnim(1);

		Msg(4030010); // [Laffi] So, you see. I want to serve a dish I don't usually make, as a limited item.

		// C012 ---------------------------------------------------------------
		Laffy.PlayAnim(5, bLoop: false).Facial("Idle.Painful");

		Msg(4030011); // [Laffi] It's just that nothing in particular comes to mind.

		// C013 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Laffy));
		Shiggy.Facial("Idle.Painful");
		Laffy.StopAnim();
		Ctrl.ExecSeq(SeqIn(Nat, Ctrl.LookAtCamera()), SeqIn(Player, Ctrl.LookAtCamera()), SeqIn(Shiggy));
		Shiggy.PlayAnim(15);

		Msg(4030012); // [Shiggy] That's right...

		// C014 ---------------------------------------------------------------
		Shiggy.PlayAnim(1).Facial("Idle.Normal").LookAtCamera();

		Msg(4030013); // [Shiggy] For example, how about smoked food using various spices?

		// C015 ---------------------------------------------------------------
		Shiggy.PlayAnim(0).Facial("Idle.Happy");

		Msg(4030014); // [Shiggy] You can enjoy the aroma of the spices, and they will keep for longer too.

		// C016 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Nat), SeqOut(Player), SeqOut(Shiggy));
		Ctrl.ExecSeq(SeqIn(Laffy));
		Laffy.PlayAnim(15);

		Msg(4030015); // [Laffi] I see, smoked food...

		// C017 ---------------------------------------------------------------
		Laffy.PlayAnim(0).Facial("Idle.Happy");

		Msg(4030016); // [Laffi] Got it! Let's give it a shot.

		// C018 ---------------------------------------------------------------
		Laffy.PlayAnim(8).Facial("Idle.Normal");

		Msg(4030017); // [Laffi] If I cook with all kinds of spices, it can double as a spice tasting, and sales might go up too.

		// C019 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Laffy));
		Nat.Facial("Idle.Happy");
		Shiggy.Facial("Idle.Normal");

		Ctrl.ExecSeq(SeqIn(Nat, Shiggy), SeqIn(Player, Nat), SeqIn(Shiggy, Nat));

		Msg(4030018); // [Nat] Then... next is what to smoke.

		// C020 ---------------------------------------------------------------
		Nat.Facial("Idle.Normal").LookAtCamera();

		Msg(4030019); // [Nat] Laffi, have you ever made smoked food?

		// C021 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Nat), SeqOut(Player), SeqOut(Shiggy));

		Laffy.Facial("Idle.Painful");
		Ctrl.ExecSeq(SeqIn(Laffy));
		Laffy.PlayAnim(15);

		Msg(4030020); // [Laffi] I did a little of it long ago, but I wonder what to do...

		// C022 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Laffy));

		Ctrl.ExecSeq(SeqIn(Nat, Shiggy), SeqIn(Player, Nat), SeqIn(Shiggy, Nat));

		Msg(4030021); // [Nat] Come to think of it, I've seen Riko make smoked fish guts.
		Msg(4030022); // [Shiggy] That's more about making preserved food, but I think that kind of thing is fine too.

		// C023 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Nat), SeqOut(Player), SeqOut(Shiggy));

		Laffy.Facial("Idle.Normal");
		Ctrl.ExecSeq(SeqIn(Laffy));
		Laffy.PlayAnim(0);

		Msg(4030023); // [Laffi] Right. Fish guts are relatively easy to gather in quantity.
		Msg(4030024); // [Laffi] We should try it.

		// C024 ---------------------------------------------------------------
		Laffy.PlayAnim(15).Facial("Idle.Sad_Close");

		Msg(4030025); // [Laffi] But if we start stocking up now, we won't make it in time for the opening anniversary. What should we do...

		// C025 ---------------------------------------------------------------
		// Protagonist nods.
		Adv.MsgClose();
		Ctrl.ExecSeq(SeqOut(Laffy));
		Ctrl.ExecSeq(SeqIn(Nat, Player), SeqIn(Player, Ctrl.LookAtCamera()), SeqIn(Shiggy, Player));
		Player.PlayAnim(4, bLoop: false).WaitAnime();
		Adv.Wait(0.2f);

		// C026 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Nat), SeqOut(Player), SeqOut(Shiggy));
		Laffy.Facial("Idle.Normal");
		Ctrl.ExecSeq(SeqIn(Laffy));
		Laffy.PlayAnim(0);

		Msg(4030026); // [Laffi] ...Huh!?\nWill you go get it for me?

		// C027 ---------------------------------------------------------------
		Laffy.PlayAnim(6);

		Msg(4030027); // [Laffi] But you still have work left, don't you?

		// C028 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Laffy));
		Ctrl.ExecSeq(SeqIn(Nat, Ctrl.LookAtCamera()), SeqIn(Player, Ctrl.LookAtCamera()), SeqIn(Shiggy, Ctrl.LookAtCamera()));

		Msg(4030028); // [Nat] It's all right. We'll be fine on our own from here.

		// C029 ---------------------------------------------------------------
		Nat.LookAt(Shiggy);
		Shiggy.LookAt(Nat);

		Msg(4030029); // [Nat] ...Hey! Shiggy.
		Msg(4030030); // [Shiggy] Yeah. We can handle the rest of the work ourselves, so I'll leave gathering the ingredients to you.

		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();
		Adv.Wait(0.2f);

		// C030 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Nat), SeqOut(Player), SeqOut(Shiggy));
		Ctrl.ExecSeq(SeqIn(Laffy));
		Laffy.PlayAnim(8);

		Msg(4030031); // [Laffi] Thank you all. Sorry for dragging you into this. It means so much to have your help.

/* Unused
		Laffy.PlayAnim(0);
		Msg(4030032); // [Laffi] Well then... let's see... Could I ask for about 10 more fish guts?
*/

		// Accept quest: 10th Anniversary of Opening
		Adv.QuestOrders(72);

		// C030 ---------------------------------------------------------------
		Laffy.PlayAnim(1).Facial("Idle.Happy");

		Msg(4030033); // [Laffi] I'm counting on you,{NAME}.

		SetEvVal(EEventValue::CHR_LAFFY_1, 1);

		// Encyclopedia Laffi
		ReleaseCharacter(110, 0);

		// Update event state
		UpdateEvent();

		// Player control becomes possible.
		Adv.OnSaveAndEndEvent();
		Adv.RecallPanel();
	}
	//*************************************************************************
	//	MIA_4_030_20Opening10Anniversary celebration
	//
	//	[Condition]: [Red Whistle] (Apprentice) or higher -> can dive as far as the 1st Layer
	//	[Place]: Laffi's house
	//	[Time]: Evening
	//	[Weather]: unspecified (sunny)
	//
	//	Note: fish guts10Go to Laffi's house holding some and an event occurs.
	//*************************************************************************
	void Chr403020_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer(false, -1.f);
		auto Laffy = Ctrl.SpawnActor(110, "0110Laffy", false);
		Laffy.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(0.7f);

		// Create switcher
		Ctrl.CreateSwitcher(1, 25, n"EvPos99");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Laffy);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);

		// Event background: Laffi's shop
		auto Pic1014 = Ctrl.SpawnPicture(1014).Show();

		// Door opensSE
		// Bell sound (chime)
		Adv.PlaySe(EEventSE::Store_Visit);
		pause(); pause(); Adv.FadeIn();
		Adv.Wait(1.f);

		// C002 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqIn(Laffy));

		Msg(4030034); // [Laffi] ...Yeees. Oh my, welcome back.

		// C003 ---------------------------------------------------------------
		Laffy.PlayAnim(1);

		Msg(4030035); // [Laffi] You've already gathered them? Thank you. That helps.

		// Settle quest: Shop's 10th Opening Anniversary
		Adv.QuestClear(72);

		// C004 ---------------------------------------------------------------
		Laffy.PlayAnim(0).Facial("Idle.Normal");

		Msg(4030036); // [Laffi] With this, I can prepare the limited item. I'd better start cooking right away.

		// C005 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut();
		Laffy.SetPos(1.f);
		Player.Show();
		Player.LookAt(Laffy, true);
		Laffy.LookAt(Player, true);

		int Food = 6200; // Laffi's special homemade dish
		// CookingSEof play
		PlayCookingSE(Food);
		Adv.Wait(3.f);
		pause(); pause(); Adv.FadeIn(1.f);

		// Food popup
		PrintLog("GetFoodPopup(Food): " + GetFoodPopup(Food));
		auto FoodPopup = Ctrl.SpawnPicture(GetFoodPopup(Food), true).In(true);
		Adv.PlayBgm(108, 1.f); // Cooking rating: average

		// [Information] "{ITEM}is ready!
		auto MsgInfo = MIADatabase::GetEventMessage(9001032);
		MsgInfo.Message = Adv.GI.FTextReplaceItemName(MsgInfo.Message, Food);
		Adv.Msg(9001032, MsgInfo, LogParam: Food);

		Adv.PlayBgm(7);
		Adv.MsgClose();
		FoodPopup.Out();
		Player.PlayAnim(1).Facial("Idle.Happy");
		Adv.Wait(2.f);

		Laffy.PlayAnim(1).Facial("Idle.Happy");

		Msg(4030037); // [Laffi] Thanks again.

		// Unlock recipe: Laffi's Special Lunch
		FlagManReleaseRecipe(Food);

		// [Information] "{ITEM}"'s recipe obtained!
		MsgInfo = MIADatabase::GetEventMessage(9001033);
		MsgInfo.Message = Adv.GI.FTextReplaceItemName(MsgInfo.Message, Food);
		Adv.Msg(9001033, MsgInfo, LogParam: Food);

		// "Laffi 1" cleared
		EvCleared(EEventValue::CHR_LAFFY_1);
		EventStatus.EventCleared(110);

		// Update event state
		UpdateEvent();

		// Player control becomes possible.
		Adv.OnSaveAndEndEvent();
		Adv.RecallPanel();
	}
//*****************************************************************************
//	MIA_4_031 Character Quest arc: Laffi 2
//*****************************************************************************
	//*************************************************************************
	//	MIA_4_031_10Letter to Uncle Habo
	//
	//	[Condition]: [Blue Whistle] (full-fledged) or higher -> can dive as far as the 2nd Layer
	//			:MIA_4_030Laffi 1 cleared
	//			:MIA_4_023Seeker Camp 5 cleared
	//	[Place]: Laffi's house
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: The event occurs when you go to Laffi's house.
	//*************************************************************************
	void Chr403110_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();
		EventStatus.EventOrders(110);

		// Character loading
		auto Player = Ctrl.SpawnPlayer(false, -1.f);
		auto Laffy  = Ctrl.SpawnActor(110, "0110Laffy", false, 1.f);
		auto LaffyB = Ctrl.SpawnActor(111, "0110Laffy", false);
		Laffy.PlayAnimNo = 0;
		LaffyB.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(0.7f);

		// Create switcher
		Ctrl.CreateSwitcher(1, 25, n"EvPos99");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Laffy);
		Ctrl.BindSwitcher(1, LaffyB);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Laffy.LookAt(Player);

		Adv.PlayBgm(28); // daily life1
		
		// Event background: Laffi's shop
		auto Pic1014 = Ctrl.SpawnPicture(1014).Show();

		// Door opensSE
		// Bell sound (chime)
		Adv.PlaySe(EEventSE::Store_Visit);
		pause(); pause(); Adv.FadeIn();
		Adv.Wait(1.f);

		// C002 ---------------------------------------------------------------
		LaffyB.PlayAnim(1).Facial("Idle.Happy");
		Ctrl.ExecSeq(SeqIn(LaffyB));

		Msg(4031001, 111); // [Laffi] Welcome.

		Ctrl.ExecSeq(SeqOut(LaffyB));
		Laffy.PlayAnim(8);
		Ctrl.ExecSeq(SeqIn(Player, Laffy), SeqIn(Laffy, Player));

		Msg(4031002); // [Laffi] You came at the right time.

		Laffy.PlayAnim(0);

		Msg(4031003); // [Laffi] I have a little favor to ask. Is that all right?

		// C005 ---------------------------------------------------------------
		// Protagonist nods
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C006 ---------------------------------------------------------------
		// Popup: Laffi's letter(4904)
		auto Pic2035 = Ctrl.SpawnPicture(2035, true).In();

		Msg(4031004); // [Laffi] Thank you. I'd like you to deliver this letter to my Habo.

		Pic2035.WaitAnime().Out();

		Laffy.PlayAnim(7);
		Msg(4031005); // [Laffi] By now, they've probably reached the Seeker Camp, haven't they?

		Adv.MsgClose();
		Pic2035.WaitAnime();
		Ctrl.DestroyPicture(Pic2035);

		// Accept quest: Letter to Habo
		Adv.QuestOrders(78);
		// Add item: Laffi's letter
		MIAStatus::PlayerAddItem(4904, 1, false);

		Laffy.PlayAnim(1).Facial("Idle.Happy");

		Msg(4031006); // [Laffi] I'm counting on you.

		SetEvVal(EEventValue::CHR_LAFFY_2, 1);

		// Update event state
		UpdateEvent();

		// Player control becomes possible.
		Adv.OnSaveAndEndEvent();
		Adv.RecallPanel();
	}
//*****************************************************************************
//	MIA_4_032 Character quest arc: Laffi 3
//*****************************************************************************
	//*************************************************************************
	//	MIA_4_032_10Spice delivery
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//			:MIA_4_031Laffi 2 cleared
	//	[Place]: Laffi's house
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: The event occurs when you go to Laffi's house.
	//*************************************************************************
	void Chr403210_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();
		EventStatus.EventOrders(110);

		// Character loading
		auto Player = Ctrl.SpawnPlayer(false, -1.f);
		auto Laffy  = Ctrl.SpawnActor(110, "0110Laffy", false, 1.f);
		auto LaffyB = Ctrl.SpawnActor(111, "0110Laffy", false);
		Laffy.PlayAnimNo = 0;
		LaffyB.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(0.7f);

		// Create switcher
		Ctrl.CreateSwitcher(1, 25, n"EvPos99");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Laffy);
		Ctrl.BindSwitcher(1, LaffyB);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Laffy.LookAt(Player);

		Adv.PlayBgm(28); // daily life1

		// Event background: Laffi's shop
		auto Pic1014 = Ctrl.SpawnPicture(1014).Show();

		// Door opensSE
		// Ding-a-ling
		Adv.PlaySe(EEventSE::Store_Visit);
		pause(); pause(); Adv.FadeIn();
		Adv.Wait(1.f);

		// C002 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqIn(LaffyB));

		Msg(4032001, 111); // [Laffi] Welcome.

		// C003 ---------------------------------------------------------------
		LaffyB.PlayAnim(8).Facial("Idle.Happy");

		Msg(4032002, 111); // [Laffi] Oh my, you came at the right time again.

		// C004 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(LaffyB));
		Ctrl.ExecSeq(SeqIn(Player, Laffy), SeqIn(Laffy, Player));

		Msg(4032003); // [Laffi] I have a little favor to ask. Is that all right?

		// C005 ---------------------------------------------------------------
		// Protagonist nods
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C006 ---------------------------------------------------------------
		Laffy.PlayAnim(8).Facial("Idle.Happy");

		Msg(4032004); // [Laffi] Thanks.

		// C007 ---------------------------------------------------------------
		// Popup: 3 kinds of spices(4908)
		auto Pic2036 = Ctrl.SpawnPicture(2036, true).In();

		Laffy.Facial("Idle.Normal");

		Msg(4032005); // [Laffi] I want you to deliver these 3 kinds of spices to Seeker Camp.

		Pic2036.WaitAnime().Out();
		Laffy.PlayAnim(3).Facial("Idle.BitterSmile");
		Msg(4032006); // [Laffi] They said it has to be express delivery, but everywhere has their hands full and no one will take it, so I was stuck.

		Adv.MsgClose();
		Pic2036.WaitAnime();
		Ctrl.DestroyPicture(Pic2036);

		// Accept quest: Spice Delivery
		Adv.QuestOrders(101);
		// Add item: 3 kinds of spices
		MIAStatus::PlayerAddItem(4908, 1, false);

		// C009 ---------------------------------------------------------------
		Laffy.PlayAnim(1).Facial("Idle.Happy");

		Msg(4032007); // [Laffi] You saved me. Well then, I'm counting on you.

		SetEvVal(EEventValue::CHR_LAFFY_3, 1);

		// Update event state
		UpdateEvent();

		// Player control becomes possible.
		Adv.OnSaveAndEndEvent();
		Adv.RecallPanel();
	}
//*****************************************************************************
//	MIA_4_033 Character quest arc: Laffi 4
//*****************************************************************************
	//*************************************************************************
	//	Spec consideration: time limit for urgent quests
	//
	//	*** There is a proposal about a specification like the following.
	//	- For an urgent request, until the quest is cleared
	//	 Should we add something like a time limit?
	//*************************************************************************
	//*************************************************************************
	//	MIA_4_033_10Trouble occurs
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//			:MIA_4_032Laffi 3 cleared
	//	[Place]: Laffi's house
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: The event occurs when you go to Laffi's house.
	//*************************************************************************
	void Chr403310_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();
		EventStatus.EventOrders(110);

		// Character loading
		auto Player   = Ctrl.SpawnPlayer(false, -1.f);
		auto Laffy    = Ctrl.SpawnActor(110, "0110Laffy",    false);
		auto Dorothea = Ctrl.SpawnActor(390, "0391Dorothea", false, 1.f);
		Laffy.PlayAnimNo = 0;
		Dorothea.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(0.7f);

		// Create switcher
		Ctrl.CreateSwitcher(1, 25, n"EvPos99");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Laffy);
		Ctrl.BindSwitcher(1, Dorothea);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Dorothea.LookAtCamera();

		// Event background: Laffi's shop
		auto Pic1014 = Ctrl.SpawnPicture(1014).Show();

		// Door opensSE
		// Ding-a-ling
		Adv.PlaySe(EEventSE::Store_Visit);
		pause(); pause(); Adv.FadeIn();
		Adv.Wait(1.f);

		// C002 ---------------------------------------------------------------
		// Laffi is off-screen
		Adv.PlayBgm(28); // Daily life 1

		Msg(4033001); // [Laffi] ...I'm sorry.
		Msg(4033002); // [Laffi] I'm a bit busy right now, so could you come back later?

		// C004 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqIn(Player, Ctrl.LookAtCamera()), SeqIn(Dorothea, Ctrl.LookAtCamera()));

		Msg(4033003); // [Dorothea] ...Huh? Laffi, did something happen?

		// C005 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Player), SeqOut(Dorothea), SeqIn(Laffy));
		Laffy.PlayAnim(3);

		Msg(4033004); // [Laffi] Oh, it’s you guys.

		// C006 ---------------------------------------------------------------
		Laffy.Facial("Idle.BitterSmile");
		Laffy.PlayAnim(2);

		Msg(4033005); // [Laffi] The thing is, it's turned into a bit of a mess right now...

		// C007 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Laffy), SeqIn(Player, Ctrl.LookAtCamera()), SeqIn(Dorothea, Ctrl.LookAtCamera()));

		Msg(4033006); // [Dorothea] What happened?

		// C008 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Player), SeqOut(Dorothea));
		Laffy.Facial("Idle.Painful");
		Ctrl.ExecSeq(SeqIn(Laffy));

		Msg(4033007); // [Laffi] The other day I was asked for a custom-order spice, but I couldn't order the ingredients, so I don't have them all.

		// C009 ---------------------------------------------------------------
		Laffy.PlayAnim(3);

		Msg(4033008); // [Laffi] So, in a rush, I've been checking with places that carry the ingredients to see if they have any in stock...

		// C010 ---------------------------------------------------------------
		Laffy.PlayAnim(3).Facial("Idle.BitterSmile");

		Msg(4033009); // [Laffi] They're very rare, so no supplier has them in stock right now, and I was wondering what to do.

		// C011 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Laffy), SeqIn(Player, Ctrl.LookAtCamera()), SeqIn(Dorothea, Ctrl.LookAtCamera()));

		Msg(4033010); // [Dorothea] Is that so. That has turned into quite a serious problem...
		Msg(4033011); // [Dorothea] By the way, what is that missing material?

		// C013 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Player), SeqOut(Dorothea));
		Laffy.Facial("Idle.Normal");
		Dorothea.LookAt(Player);
		Ctrl.ExecSeq(SeqIn(Laffy));
		Laffy.PlayAnim(0);
		
		// Popup: 3 kinds of spices(4908) Shayoukoube
		auto Pic2036 = Ctrl.SpawnPicture(2054, true).In();

		Msg(4033012); // [Laffi] This ingredient. It isn't cultivated in Orth, so we have no choice but to go gather it in the Abyss.

		Pic2036.WaitAnime().Out();

		// C014 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Laffy), SeqIn(Player, Dorothea), SeqIn(Dorothea, Player));

		Msg(4033013); // [Dorothea] Hey,{NAME}. Can't you do something?

		// C015 ---------------------------------------------------------------
		// Protagonist nods
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();
		Adv.Wait(0.2f);

		// C016 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Player), SeqOut(Dorothea), SeqIn(Laffy));
		Laffy.PlayAnim(8);

		Msg(4033014); // [Laffi] Really?

		// C017 ---------------------------------------------------------------
		Laffy.Facial("Idle.Painful");
		Laffy.PlayAnim(2);

		Msg(4033015); // [Laffi] I'll end up troubling you again, but right now I have no choice but to rely on you...

		// C018 ---------------------------------------------------------------
		Laffy.Facial("Idle.Normal");

		Msg(4033016); // [Laffi] I think I've heard that this material grows naturally in the 4th Layer.
		Laffy.PlayAnim(3);
		Msg(4033017); // [Laffi] But... the 4th Layer, of all places. Will you really be all right?

		// C020 ---------------------------------------------------------------
		// Protagonist nods again.
		Adv.MsgClose();
		Ctrl.ExecSeq(SeqOut(Laffy), SeqIn(Player, Ctrl.LookAtCamera()), SeqIn(Dorothea, Player));
		Player.PlayAnim(4, bLoop: false).WaitAnime();
		Adv.Wait(0.2f);

		// C021 ---------------------------------------------------------------
		Player.LookAt(Dorothea);
		Dorothea.PlayAnim(1);

		Msg(4033018); // [Dorothea] As expected,{NAME}you know!

		// C022 ---------------------------------------------------------------
		Dorothea.Facial("Idle.Happy");

		Msg(4033019); // [Dorothea] I'm still a Red Whistle, so I can't go, but do your best for Laffi!

		// Accept quest: Custom-Order Spice Ingredients
		Adv.QuestOrders(102);

		SetEvVal(EEventValue::CHR_LAFFY_4, 1);

		// Update event state
		UpdateEvent();

		// Player control becomes possible.
		Adv.OnSaveAndEndEvent();
		Adv.RecallPanel();
	}
	//*************************************************************************
	//	MIA_4_033_20Trouble resolved
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//	[Location]: Seeker Camp
	//	[time]: night?
	//	[Weather]: unspecified (sunny)
	//
	//	Note: The event occurs when you go to Laffi's house with the specified materials.
	//*************************************************************************
	void Chr403320_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player   = Ctrl.SpawnPlayer(false, -1.f);
		auto Laffy    = Ctrl.SpawnActor(110, "0110Laffy",    false, 1.f);
		auto Dorothea = Ctrl.SpawnActor(390, "0391Dorothea", false);
		Laffy.PlayAnimNo = 0;
		Dorothea.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(0.7f);

		// Create switcher
		Ctrl.CreateSwitcher(1, 25, n"EvPos99");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Laffy);
		Ctrl.BindSwitcher(1, Dorothea);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Laffy.LookAt(Player);

		// Event background: Laffi's shop
		auto Pic1014 = Ctrl.SpawnPicture(1014).Show();

		// Door opensSE
		// Ding-a-ling
		Adv.PlaySe(EEventSE::Store_Visit);
		pause(); pause(); Adv.FadeIn();
		Adv.Wait(1.f);

		Dorothea.PlayAnim(1);
		Adv.PlayBgm(28); // Daily life 1
		Ctrl.ExecSeq(SeqIn(Dorothea));

		// C002 ---------------------------------------------------------------
		Msg(4033020); // [Dorothea] Oh! Laffi! Look who's back!

		// C003 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Dorothea), SeqIn(Player, Laffy), SeqIn(Laffy, Player));
		Dorothea.PlayAnim(0).Facial("Idle.Happy");

		Msg(4033021); // [Laffi] Good work. You didn't get hurt, did you?

		// C004 ---------------------------------------------------------------
		// Protagonist nods
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C005 ---------------------------------------------------------------
		Laffy.PlayAnim(1).Facial("Idle.Happy");

		Msg(4033022); // [Laffi] That’s a relief.

		// C006 ---------------------------------------------------------------
		Laffy.PlayAnim(8).Facial("Idle.Normal");

		Msg(4033023); // [Laffi] So you really did find it.

		// C007 ---------------------------------------------------------------
		// Protagonist puts a hand forward.
		Adv.MsgClose();
		Laffy.PlayAnim(1);
		Player.PlayAnim(9, bLoop: false).WaitAnime();

		// C008 ---------------------------------------------------------------
		Msg(4033024); // [Laffi] Thank you. Now I can make the spice I was requested to.

		// C009 ---------------------------------------------------------------
		Laffy.PlayAnim(1).Facial("Idle.Happy");

		Msg(4033025); // [Laffi] You've helped me again. Thank you, truly.

		// Settle quest: Special-Order Spice Ingredients
		Adv.QuestClear(102);

		// C010 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Player), SeqOut(Laffy), SeqIn(Dorothea));
		Dorothea.PlayAnim(7);

		Msg(4033026); // [Dorothea] As expected, the number one rising star of our classmates!

		// C010 ---------------------------------------------------------------
		Dorothea.Facial("Idle.Normal");

		Msg(4033027); // [Dorothea] I have to do my best so I can catch up soon too!

		// "Laffi 4" cleared
		EvCleared(EEventValue::CHR_LAFFY_4);
		EventStatus.EventCleared(110);

		// Update event state
		UpdateEvent();

		Adv.OnSaveAndEndEvent();
		Adv.RecallPanel();
	}
//*****************************************************************************
//	MIA_4_034 Character quest arc: Laffi 5
//*****************************************************************************
	//*************************************************************************
	//	MIA_4_034_10Spirit of hospitality
	//
	//	[Condition]: [Black Whistle] (master) or above -> can dive to the 5th Layer
	//			:MIA_4_033Laffi 4 cleared
	//	[Place]: Laffi's house
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: The event occurs when you go to Laffi's house.
	//*************************************************************************
	void Chr403410_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();
		EventStatus.EventOrders(110);

		// Character loading
		auto Player   = Ctrl.SpawnPlayer(false, -1.f);
		auto Laffy    = Ctrl.SpawnActor(110, "0110Laffy",    false);
		auto Dorothea = Ctrl.SpawnActor(390, "0391Dorothea", false, 1.f);
		Laffy.PlayAnimNo = 0;
		Dorothea.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(0.7f);

		// Create switcher
		Ctrl.CreateSwitcher(1, 25, n"EvPos99");
		Adv.PlayBgm(28); // daily life1


		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Laffy);
		Ctrl.BindSwitcher(1, Dorothea);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Dorothea.LookAtCamera();

		// Event background: Laffi's shop
		auto Pic1014 = Ctrl.SpawnPicture(1014).Show();

		// Bell sound (chime)
		// Door opensSE
		Adv.PlaySe(EEventSE::Store_Visit);
		pause(); pause(); Adv.FadeIn();
		Adv.Wait(1.f);

		// C002 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqIn(Laffy));
		Dorothea.PlayAnim(10,0.3f);

		Msg(4034001); // [Laffi] Welcome.

		// C003 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Laffy), SeqIn(Player, Ctrl.LookAtCamera()), SeqIn(Dorothea, Ctrl.LookAtCamera()));

		Msg(4034002); // [Dorothea] Hello, Laffi. I've come to use the telescope again.

		// C004 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Player), SeqOut(Dorothea), SeqIn(Laffy));
		Laffy.PlayAnim(7).Facial("Idle.Happy");
		Dorothea.PlayAnim(0,0.3f);

		Msg(4034003); // [Laffi] Yes, go ahead. Look as much as you like.

		// C005 ---------------------------------------------------------------
		Adv.PlayBgm(30); // Daily Life 3
		Ctrl.ExecSeq(SeqOut(Laffy), SeqIn(Player, Ctrl.LookAtCamera()), SeqIn(Dorothea, Ctrl.LookAtCamera()));

		Dorothea.PlayAnim(8).Facial("Idle.Happy");

		Msg(4034004); // [Dorothea] Yay! Thank you very much!

		// C006 ---------------------------------------------------------------
		Dorothea.PlayAnim(0).Facial("Idle.Normal");

		Msg(4034005); // [Dorothea] Oh, that reminds me... Riko often got to use the telescope here too, right?

		// C007 ---------------------------------------------------------------
		Laffy.PlayAnim(4, bLoop: false).Facial("Idle.Happy_EyeOpen");
		Ctrl.ExecSeq(SeqOut(Player), SeqOut(Dorothea), SeqIn(Laffy));
		Dorothea.NoLook();

		Msg(4034006); // [Laffi] That's right. Every time Riko came to deliver, she peered into the Abyss too.

		// C008 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Laffy), SeqIn(Player, Ctrl.LookAtCamera()), SeqIn(Dorothea));
		Dorothea.PlayAnim(15).Facial("Idle.Sleep");

		Msg(4034007); // [Dorothea] I wonder what kind of scenery Senior Riko was looking at...?

		// C009 ---------------------------------------------------------------
		Dorothea.PlayAnim(1).Facial("Idle.Normal").LookAtCamera();

		Msg(4034008); // [Dorothea] Every time I come, I see all kinds of different things, so I never get bored!

		// C010 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Player), SeqOut(Dorothea), SeqIn(Laffy));
		Laffy.PlayAnim(8,0.3f	).Facial("Idle.Happy");

		Msg(4034009); // [Laffi] Is that so? I never get tired of watching Riko and you.

		// C011 ---------------------------------------------------------------
		Dorothea.PlayAnim(8,0.3f).Facial("Idle.Happy");
		Ctrl.ExecSeq(SeqOut(Laffy), SeqIn(Player, Ctrl.LookAtCamera()), SeqIn(Dorothea, Ctrl.LookAtCamera()));

		Msg(4034010); // [Dorothea] Geez, Laffi!

		// C012 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Player), SeqOut(Dorothea), SeqIn(Laffy));
		Laffy.PlayAnim(7);

		Msg(4034011); // [Laffi] Hehehe.

		// C013 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut(1.5f);

		// C014 ---------------------------------------------------------------
		Player.Hide();
		Dorothea.SetPos(-1.f).Show();
		Laffy.SetPos(1.f);
		Dorothea.LookAt(Laffy).PlayAnim(0);
		Laffy.LookAt(Dorothea).PlayAnim(0).Facial("Idle.Normal");
		Adv.StopBgm();
		Adv.Wait(2.f);
		pause(); pause(); Adv.FadeIn(1.f);
		Dorothea.PlayAnim(1);
		Adv.PlayBgm(28); // Daily life 1

		Msg(4034012); // [Dorothea] Laffi, thank you again for today.

		// C015 ---------------------------------------------------------------
		Dorothea.PlayAnim(0).Facial("Idle.Normal");
		Laffy.PlayAnim(7);
		Msg(4034013); // [Laffi] Come back anytime.

		// C016 ---------------------------------------------------------------
		Dorothea.PlayAnim(1).PlayAnim(4, bLoop: false).Facial("Idle.Happy");

		Msg(4034014); // [Dorothea] Yes! Thank you very much!

		// C017 ---------------------------------------------------------------
		Dorothea.StopAnim().PlayAnim(0).Facial("Idle.Normal");

		Msg(4034015); // [Dorothea] By the way, Laffi. What have you been reading this whole time?
		Msg(4034016); // [Laffi] Oh, this? It's a cookbook full of recipes.

		// C019 ---------------------------------------------------------------
		Dorothea.PlayAnim(15);

		Msg(4034017); // [Dorothea] Huh. Are you adding some new menu?

		// C020 ---------------------------------------------------------------
		Adv.PlayBgm(7);	// city of Orth
		Dorothea.PlayAnim(0);
		Laffy.PlayAnim(5, bLoop: false);

		Msg(4034018); // [Laffi] No. Not quite.
		Msg(4034019); // [Laffi] There's a regular who comes often, but they only ever order the same thing.
		Laffy.PlayAnim(6,0.5f);
		Msg(4034020); // [Laffi] So I thought I'd make you a dish unlike anything you've eaten before.

		// C023 ---------------------------------------------------------------
//		Laffy.StopAnim().PlayAnim(15);

		Msg(4034021); // [Laffi] But there just isn't a good one.

		// C024 ---------------------------------------------------------------
		Laffy.PlayAnim(0);

		Msg(4034022); // [Dorothea] Hey, could you show it to me too?

		// C025 ---------------------------------------------------------------
		Laffy.PlayAnim(4, bLoop: false);

		Msg(4034023); // [Laffi] Please, go ahead.

		// C026 ---------------------------------------------------------------
		Dorothea.PlayAnim(6);

		Msg(4034024); // [Dorothea] Oh, there are so many!

		// C027 ---------------------------------------------------------------
		Dorothea.PlayAnim(15);

		Msg(4034025); // [Dorothea] Hmm...

		// C028 ---------------------------------------------------------------
		Dorothea.PlayAnim(16);

		Msg(4034026); // [Dorothea] Ah! How about this?

		// C029 ---------------------------------------------------------------
		Dorothea.PlayAnim(0);

		Msg(4034027); // [Dorothea] It's a dish using a fish that lives only in the 5th Layer, but...

		// C030 ---------------------------------------------------------------
		Dorothea.PlayAnim(6);

		Msg(4034028); // [Dorothea] It says it has a flavor never tasted before, and that once you eat this, you won't be able to eat any other fish dishes.

		// C031 ---------------------------------------------------------------
		Dorothea.PlayAnim(0);
		Laffy.StopAnim().PlayAnim(4, bLoop: false).Facial("Idle.Happy");

		Msg(4034029); // [Laffi] That...sounds intense. I suppose we could try it.

		// C032 ---------------------------------------------------------------
		Laffy.PlayAnim(15).Facial("Idle.Painful");

		Msg(4034030); // [Laffi] Ah, but this... is a fish that isn't on the market.

		// C033 ---------------------------------------------------------------
		Dorothea.PlayAnim(15);
		Laffy.PlayAnim(0).Facial("Idle.Normal");

		Msg(4034031); // [Laffi] We'll have to make a request directly to the Cave Raider Guild.

		// C034 ---------------------------------------------------------------
		Dorothea.StopAnim().PlayAnim(0).PlayAnim(4, bLoop: false);

		Msg(4034032); // [Dorothea] Then please leave it to me!
		Dorothea.PlayAnim(10);
		Msg(4034033); // [Dorothea] The rising star of Belchero Orphanage will go get it for you.

		// C036 ---------------------------------------------------------------
		Dorothea.StopAnim().LookAtCamera();

		Msg(4034034); // [Dorothea] Right! {NAME}?

		// C037 ---------------------------------------------------------------
		// Protagonist is surprised
		Adv.MsgClose();
		Player.SetPos(0.f).Facial("Idle.Surprise_One");
		Ctrl.ExecSeq(SeqOut(Dorothea), SeqOut(Laffy), SeqIn(Player));
		Laffy.LookAtCamera();
		Player.PlayAnim(15).PlayAnim(6, bLoop: false).WaitAnime();

		// C038 ---------------------------------------------------------------
		// Think after that
		Player.Facial("Idle.Normal");
		Adv.Wait(2.f);

		// C039 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Player), SeqIn(Dorothea, Ctrl.LookAtCamera()), SeqIn(Laffy, Ctrl.LookAtCamera()));

		Dorothea.PlayAnim(1).Facial("Idle.Happy");;

		Msg(4034035); // [Dorothea] Right?! Right?!

		// C040 ---------------------------------------------------------------
		// Then nods.
		Adv.MsgClose();
		Player.PlayAnim(0, 0.f);
		Ctrl.ExecSeq(SeqOut(Dorothea), SeqOut(Laffy), SeqIn(Player));
		Dorothea.PlayAnim(0).Facial("Idle.Normal");
		Player.PlayAnim(4, bLoop: false).WaitAnime();
		Adv.Wait(0.2f);

		// C041 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Player), SeqIn(Dorothea, Ctrl.LookAtCamera()), SeqIn(Laffy, Ctrl.LookAtCamera()));

		Msg(4034036); // [Laffi] Are you sure?
		Msg(4034037); // [Laffi] Thank you. I'm always causing you trouble.

		// C043 ---------------------------------------------------------------
		Laffy.PlayAnim(8).Facial("Idle.Happy");
		Msg(4034038); // [Laffi] Again I find myself in need of your kindness.

		// C044 ---------------------------------------------------------------
		// Protagonist nods.
		Adv.MsgClose();
		Ctrl.ExecSeq(SeqOut(Dorothea), SeqOut(Laffy), SeqIn(Player));
		Player.PlayAnim(4, bLoop: false).WaitAnime();
		Adv.Wait(1.f);

		// Accept quest: New Menu Challenge
		Adv.QuestOrders(103);

		SetEvVal(EEventValue::CHR_LAFFY_5, 1);

		// Update event state
		UpdateEvent();

		// Player control becomes possible.
		Adv.OnSaveAndEndEvent();
		Adv.RecallPanel();
	}
	//*************************************************************************
	//	Game control: fish obtained here
	//
	//	*** For the fish obtained here, if it is a Hamashirama the content may overlap
	//	so please set the item as some other fish.
	//*************************************************************************
	//*************************************************************************
	//	MIA_4_034_20Mio visits the shop
	//
	//	[Condition]: [Black Whistle] (master) or above -> can dive to the 5th Layer
	//
	//	[Place]: Laffi's house
	//	[Time]: Evening
	//	[Weather]: unspecified (sunny)
	//
	//	Note: The event occurs when you go to Laffi's house with the specified materials.
	//*************************************************************************
	void Chr403420_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer(false, -1.f);
		auto Laffy  = Ctrl.SpawnActor(110, "0110Laffy", false,  1.f);
		auto Mio    = Ctrl.SpawnActor(220, "0220Mio",   false, -1.f);
		auto LaffyB = Ctrl.SpawnActor(111, "0110Laffy", false);
		Laffy.PlayAnimNo = 0;
		Mio.PlayAnimNo = 0;
		LaffyB.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(0.7f);

		// Create switcher
		Ctrl.CreateSwitcher(1, 25, n"EvPos99");
		Ctrl.CreateSwitcher(2, 19, n"EvPos99");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Laffy);
		Ctrl.BindSwitcher(1, Mio);
		Ctrl.BindSwitcher(1, LaffyB);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Laffy.LookAt(Player);

		Adv.PlayBgm(28); // daily life1

		// Event background: Laffi's shop
		auto Pic1014a = Ctrl.SpawnPicture(1014).Show();

		// Bell sound (chime)
		// Door opensSE
		Adv.PlaySe(EEventSE::Store_Visit);
		pause(); pause(); Adv.FadeIn();
		Adv.Wait(1.f);

		// C002 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqIn(LaffyB));

		Msg(4034039, 111); // [Laffi] Yeees. Oh, welcome back.

		// C003 ---------------------------------------------------------------
		// Protagonist motion extending a hand forward
		Adv.MsgClose();
		Ctrl.ExecSeq(SeqOut(LaffyB));
		Ctrl.ExecSeq(SeqIn(Player, Laffy), SeqIn(Laffy, Player));
		Player.PlayAnim(9, bLoop: false).WaitAnime();
		// Popup: Rare Fish Meat
		auto Pic2055 = Ctrl.SpawnPicture(2055, true).In(true);

		// C004 ---------------------------------------------------------------
		Laffy.Facial("Idle.Happy").PlayAnim(8);

		Msg(4034040); // [Laffi] Impressive. To finish such a difficult request so easily.

		// C005 ---------------------------------------------------------------
		Pic2055.Out();
		Laffy.Facial("Idle.Normal");

		Msg(4034041); // [Laffi] I got word that the customer is coming to the shop today, so I have to prepare right away.

		// Settle quest: New Menu Challenge
		Adv.QuestClear(103);

		// C006 ---------------------------------------------------------------
		Laffy.PlayAnim(1);

		Msg(4034042); // [Laffi] Oh, I know!

		// C007 ---------------------------------------------------------------
		Laffy.Facial("Idle.Happy").PlayAnim(7);

		Msg(4034043); // [Laffi] Have some too. I'll treat you, as thanks as well.

		// C008 ---------------------------------------------------------------
		Laffy.Facial("Idle.Normal");

		// Protagonist nods
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C009 ---------------------------------------------------------------
		Laffy.StopAnim().Facial("Idle.Happy");

		Msg(4034044); // [Laffi] Now, let's start cooking.

		// C010 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut();

		// tap tap tapSE
		int Food = 6180; // Hamashirama Pot
		// CookingSEof play
		PlayCookingSE(Food);
		Player.Hide();
		Laffy.Hide();
		Adv.Wait(2.f);
		Adv.FadeIn();

		// Food popup
		PrintLog("GetFoodPopup(Food): " + GetFoodPopup(Food));
		auto FoodPopup = Ctrl.SpawnPicture(GetFoodPopup(Food), true).In(true);
		Adv.PlayBgm(109, 1.f); // High cooking rating

		// [Information] "{ITEM}is ready!
		auto MsgInfo = MIADatabase::GetEventMessage(9001032);
		MsgInfo.Message = Adv.GI.FTextReplaceItemName(MsgInfo.Message, Food);
		Adv.Msg(9001032, MsgInfo, LogParam: Food);

		// C011 ---------------------------------------------------------------
		Laffy.PlayAnim(1);
		Mio.LookAt(Laffy);
		FoodPopup.Out();
		Adv.MsgClose();

		// Bell sound (chime)
		// Door opensSE
		Adv.Wait(1.f);
		Adv.PlaySe(EEventSE::Store_Visit);
		Adv.Wait(1.f);
		Ctrl.ExecSeq(SeqIn(Laffy));

		Msg(4034045); // [Laffi] Welcome.

		// C012 ---------------------------------------------------------------
		Laffy.Facial("Idle.Normal");
		Ctrl.ExecSeq(SeqIn(Mio, Laffy), SeqLookAt(Laffy, Mio));

		Msg(4034046); // [Mio] Hello, shopkeeper.
		Mio.PlayAnim(1, 0.5f);
		Msg(4034047); // [Mio] Can I get the usual?

		// C014 ---------------------------------------------------------------
		Laffy.Facial("Idle.Happy").PlayAnim(1);

		Mio.PlayAnim(0, 0.5f);
		Msg(4034048); // [Laffi] Today, I've prepared a special menu.

		// C015 ---------------------------------------------------------------
		Mio.Facial("Idle.Painful").PlayAnim(5, bLoop: false);
		Laffy.Facial("Idle.Normal");

		Msg(4034049); // [Mio] Eh... no... the usual is fine.

		// C016 ---------------------------------------------------------------
		Mio.Facial("Idle.Normal");
		Laffy.Facial("Idle.Happy").PlayAnim(7,0.5f);

		Msg(4034050); // [Laffi] Don't say that. Today's dish has fish with a firm bite, and it's sweet too. It's really delicious.

		// C017 ---------------------------------------------------------------
		Laffy.Facial("Idle.Normal").PlayAnim(1).LookAtCamera();

		Msg(4034051); // [Laffi] Besides, the ingredients used in that dish were brought back by this child, who went all the way to the 5th Layer.

		// C018 ---------------------------------------------------------------
		// Protagonist nods
		Adv.MsgClose();
		Player.SetPos(0.f);
		Ctrl.ExecSeq(SeqOut(Mio), SeqOut(Laffy), SeqIn(Player));
		Mio.SetPos(0.f).PlayAnim(6).NoLook();
		Player.PlayAnim(4, bLoop: false).WaitAnime();
		Adv.Wait(0.2f);

		// C019 ---------------------------------------------------------------
		Mio.Facial("Idle.Painful");
		Ctrl.ExecSeq(SeqOut(Player), SeqIn(Mio));

		Msg(4034052); // [Mio] Oh, but...
		Laffy.PlayAnim(7);
		Mio.PlayAnim(2,0.5f);
		Msg(4034053); // [Laffi] Just give it a try.

		// C021 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut(1.f);
		Ctrl.DestroyPicture(Pic1014a);

		Ctrl.BindSwitcher(2, Mio);
		Ctrl.SwitchCamera(2, false);

		// Event background: Laffi's shop
		auto Pic1014b = Ctrl.SpawnPicture(1014).Show();

		Mio.PlayAnim(0).Facial("Idle.Normal");
		pause(); pause(); Adv.FadeIn();

		Msg(4034054); // [Mio] Fine, maybe just one bite...

		// C022 ---------------------------------------------------------------
		Adv.MsgClose();
		Mio.PlayAnim(17, bLoop: false).Facial("Idle.Eat");
		Adv.Wait(0.5f);

		// EatSE
		Adv.PlaySe(EEventSE::Meals);
		Mio.WaitAnime();

		Msg_(4034055);// [Mio] ...

		// C023 ---------------------------------------------------------------
		Mio.StopAnim().PlayAnim(19).Facial("Idle.Yummy");

		Msg(4034056); // [Mio] It's delicious...

		// C024 ---------------------------------------------------------------
		Mio.PlayAnim(1).Facial("Idle.Normal");

		Msg(4034057); // [Mio] This is really delicious. I've never eaten anything like this before.
		Laffy.PlayAnim(8);
		Msg(4034058); // [Laffi] Right, right?

		// C026 ---------------------------------------------------------------
		// Short blackout
		Adv.MsgClose();
		Adv.BlackFadeOut(1.f);
		Ctrl.DestroyPicture(Pic1014b);

		Mio.SetPos(-1.f);
		Ctrl.BindSwitcher(1, Mio);
		Ctrl.SwitchCamera(1, false);

		Mio.Hide();
		Player.SetPos(-1.f).Show();

		Laffy.PlayAnim(1).Facial("Idle.Happy");
		Laffy.Show().LookAt(Player);

		Player.LookAt(Laffy, true);

		// Event background: Laffi's shop
		auto Pic1014c = Ctrl.SpawnPicture(1014).Show();
		Adv.Wait(1.f);
		pause(); pause(); Adv.FadeIn();

		// C027 ---------------------------------------------------------------
		Laffy.PlayAnim(0);

		Msg(4034059); // [Laffi] Here. This is your share. Eat plenty.

		// C028 ---------------------------------------------------------------
		Laffy.Facial("Idle.Normal");

		// Protagonist nods
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).Facial("Idle.Happy").WaitAnime();
		Adv.Wait(1.f);

		// C029 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut(1.5f);

		// C030 ---------------------------------------------------------------
		Player.Hide();
		Mio.Show();
		Mio.LookAt(Laffy).PlayAnim(0).Facial("Idle.Happy");
		Laffy.LookAt(Mio);
		Adv.Wait(2.f);
		pause(); pause(); Adv.FadeIn();
		Mio.PlayAnim(1);

		Msg(4034060); // [Mio] That meal was amazing!

		// C031 ---------------------------------------------------------------
		Laffy.PlayAnim(4, bLoop: false).Facial("Idle.Happy");

		Msg(4034061); // [Laffi] It was good, wasn't it? There's plenty more delicious food, you know.

		// C032 ---------------------------------------------------------------
		Mio.PlayAnim(0).Facial("Idle.Normal");
		Laffy.PlayAnim(7);

		Msg(4034062); // [Laffi] It's a waste to keep eating only the same dish.

		// C033 ---------------------------------------------------------------
		Mio.PlayAnim(8).Facial("Idle.Happy");
		Laffy.StopAnim().Facial("Idle.Normal");
		Adv.PlayBgm(30); // Daily Life 3

		Msg(4034063); // [Mio] That's right. If something this delicious exists, I'll always order this from now on.

		// C034 ---------------------------------------------------------------
		Laffy.Facial("Idle.Painful").PlayAnim(2);

		Msg(4034064); // [Laffi] Huh?
		Laffy.PlayAnim(3);

		Msg(4034065); // [Laffi] Um... well...
		Msg(4034066); // [Mio] Shopkeeper. Please make this again the next time I come.
		Msg(4034067); // [Mio] It's so delicious, I feel like I won't be able to eat anything else.
		Msg(4034068); // [Mio] Well then, thank you for the meal. I'll come again.

		// C039 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut();

		// Bell sound (chime)
		// Door opensSE
		Adv.PlaySe(EEventSE::Store_Visit);

		// C040 ---------------------------------------------------------------
		Mio.Hide();
		Laffy.SetPos(0.f).Facial("Idle.BitterSmile").NoLook();
		Adv.Wait(1.f);
		pause(); pause(); Adv.FadeIn();
		Adv.Wait(1.f);

		Laffy.PlayAnim(6);

		Msg(4034069); // [Laffi] Oh, what should I do?

		// C041 ---------------------------------------------------------------
		Laffy.Facial("Idle.Painful").PlayAnim(3);

		Msg(4034070); // [Laffi] Just as the recipe said, to think I really can't eat anything but this anymore...
		Msg_(4034071);// [Laffi] ......

		// C043 ---------------------------------------------------------------
		Laffy.PlayAnim(0).Facial("Idle.BitterSmile");

		Msg(4034072); // [Laffi] ...Hey. Will you go get it for me again?

		// C044 ---------------------------------------------------------------
		Adv.MsgClose();
		Player.SetPos(0.f).StopAnim(0.f).Facial("Idle.Amazed");
		Ctrl.ExecSeq(SeqOut(Laffy), SeqIn(Player));
		Player.PlayAnim(15);
		Adv.Wait(2.f);

		// C045 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut();

		// Bell sound (chime)
		// Door opensSE
		Adv.PlaySe(EEventSE::Store_Visit);

		// C046 ---------------------------------------------------------------
		Player.Hide();
		Laffy.Show();
		Adv.Wait(1.f);
		pause(); pause(); Adv.FadeIn();
		Adv.Wait(1.f);

		Laffy.PlayAnim(3);

		Msg_(4034073);// [Laffi] ......

		// C047 ---------------------------------------------------------------
		Laffy.Facial("Idle.Painful");

		Msg(4034074); // [Laffi] Right, I suppose not...

		// "Laffi 5" cleared
		EvCleared(EEventValue::CHR_LAFFY_5);
		EventStatus.EventCleared(110);

		// Unlock recipe: Hamashirama Pot
		FlagManReleaseRecipe(Food);
		// [Information] "{ITEM}"'s recipe obtained!
		MsgInfo = MIADatabase::GetEventMessage(9001033);
		MsgInfo.Message = Adv.GI.FTextReplaceItemName(MsgInfo.Message, Food);
		Adv.Msg(9001033, MsgInfo, LogParam: Food);


		// Update event state
		UpdateEvent();

		Adv.OnSaveAndEndEvent();
		Adv.RecallPanel();
	}
//*****************************************************************************
//	MIA_4_049 Character Quest arc: Caravan Fleet 1
//*****************************************************************************
	//*************************************************************************
	//	MIA_4_049_10Tell heroic tales to Mio
	//
	//	[Condition]: [Red Whistle] (Apprentice) or higher -> can dive as far as the 1st Layer
	//	[Location]: Caravan Fleet
	//	[Time]: Not specified (anytime OK)
	//	[Weather]: unspecified (sunny)
	//
	//	Note: Move to the Caravan Fleet, or the Caravan Fleet's
	//	 Talk to Mio and this event occurs.
	//
	//	* For this event, each time the gameplay conditions are met,
	//	 It is assumed to occur many times in a random (?) way.
	//	 So the same event can be reused in any situation
	//	 The quest structure has been established.
	//*************************************************************************
	void Chr404910_Adv()
	{
		Adv.StopBgm(1.5f);
		auto Ctrl = Adv.OnBeginEvent();
		EventStatus.EventOrders(220);

		// Character loading
		auto Player = Ctrl.SpawnPlayer(true, -1.f);
		auto Mio    = Ctrl.SpawnActor(220, "0220Mio", true, 1.f);
		Mio.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(0.7f);

		// Create switcher
		Ctrl.CreateSwitcher(1, 25, n"EvPos99");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Mio);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Player.LookAt(Mio, true);
		Mio.LookAt(Player);

		// Event background: Caravan Fleet(Infirmary)
		auto Pic1007 = Ctrl.SpawnPicture(1007).Show();
		Adv.Wait(0.5f);
		pause(); pause(); Adv.FadeIn();

		Msg(4049001); // [Mio] Oh? So you're a Cave Raider.

		// C002 ---------------------------------------------------------------
		Mio.PlayAnim(15);

		Msg(4049002); // [Mio] Won't you tell me what kind of adventures you usually have?

		// C003 ---------------------------------------------------------------
		Adv.PlayBgm(31); // Heroic

		// Here, display the protagonist's character and have them perform a nod.
		// After that, act as if saying something to Mio.
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C004 ---------------------------------------------------------------
		// After that, act as if saying something to Mio.
		Player.PlayAnim(10).Facial("Idle.Talk");
		Adv.Wait(3.f);

		// C005 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut();
		Player.PlayAnim(0, 0.f).Facial("Idle.Normal");
		Adv.TimeElapsed();
		Adv.StopBgm();

		// Which layer they have progressed to
		int OpenFloor = 1;
		for(int i = 5 ; i >= 1 ; -- i)
		{
			if(Adv.GI.GetFlagManager().IsEnteredFloor(i))
			{
				OpenFloor = i;
				break;
			}
		}

		// C006 ---------------------------------------------------------------
		// (1) If the protagonist's deepest reached layer is the 1st Layer
		if(OpenFloor == 1)
		{
			Msg(4049003); // [Mio] ...I see. Even just the 1st Layer of the Abyss is pretty tough.
		}
		// C007 ---------------------------------------------------------------
		// (2) If the protagonist's deepest reached layer is the 2nd Layer
		else if(OpenFloor == 2)
		{
			Msg(4049004); // [Mio] ...I see. To think you'd have an experience like that even on the 2nd Layer of the Abyss.
		}
		// C008 ---------------------------------------------------------------
		// (3) If the protagonist's deepest reached layer is the 3rd Layer
		else if(OpenFloor == 3)
		{
			Msg(4049005); // [Mio] ...I see. The 3rd Layer of the Abyss is quite a special place.
		}
		// C009 ---------------------------------------------------------------
		// (4) If the protagonist's deepest reached layer is the 4th Layer
		else if(OpenFloor == 4)
		{
			Mio.PlayAnim(15);

			Msg(4049006); // [Mio] ...I see. So you nearly died on the 4th Layer of the Abyss too.
		}
		// C010 ---------------------------------------------------------------
		// (5) If the protagonist's deepest reached layer is the 5th Layer
		else if(OpenFloor == 5)
		{
			Mio.PlayAnim(15);

			Msg(4049007); // [Mio] ...I see. Stories of the 5th Layer of the Abyss are hard to come by, and quite interesting.
		}

		// C011 ---------------------------------------------------------------
		Adv.StopBgm();

		Mio.PlayAnim(0).Facial("Idle.Happy");
		Msg(4049008); // [Mio] No, no, thank you. Hearing a Cave Raider's talk firsthand was educational.

//		Msg(4049009); // [Information]{NAME}'s skill went up a little!

		// "Caravan Fleet 1" cleared
		EvCleared(EEventValue::CHR_MIO_1);
		EventStatus.EventCleared(220);

		// Notebook "Mio"
		ReleaseCharacter(220, 0);

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.OnSaveAndEndEvent();
		Adv.RecallPanel();
	}
//*****************************************************************************
//	MIA_4_050 Character Quest arc: Caravan Fleet 2
//*****************************************************************************
	//*************************************************************************
	//	MIA_4_050_10Teach Mio Abyss cooking
	//
	//	[Condition]: [Red Whistle] (Apprentice) or higher -> can dive as far as the 1st Layer
	//	[Location]: Caravan Fleet
	//	[Time]: Not specified (anytime OK)
	//	[Weather]: unspecified (sunny)
	//
	//	Note: Move to the Caravan Fleet, or the Caravan Fleet's
	//	 Talk to Mio and this event occurs.
	//
	//	* For this event, separately, a condition that allows it to occur in-game
	//	 Please add.
	//*************************************************************************
	void Chr405010_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();
		EventStatus.EventOrders(220, 4);

		// Character loading
		auto Mio = Ctrl.SpawnActor(220, "0220Mio");
		Mio.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(0.7f);

		// Create switcher
		Ctrl.CreateSwitcher(1, 25, n"EvPos99");

		// Bind to camera
		Ctrl.BindSwitcher(1, Mio);

		// C001 ---------------------------------------------------------------
		Adv.PlayBgm(28); // Daily life 1
		Ctrl.SwitchCamera(1, false);
		// Event background: Caravan Fleet(Infirmary)
		auto Pic1007 = Ctrl.SpawnPicture(1007).Show();
		pause(); pause(); Adv.FadeIn();

		Msg(4050001); // [Mio] Hey, you. I have a small favor to ask.

		// C002 ---------------------------------------------------------------
		Mio.PlayAnim(15);

		Msg(4050002); // [Mio] I want to taste a dish not meant for tourists, one only Cave Raiders can eat.

		// C002 ---------------------------------------------------------------
		Mio.PlayAnim(0);

		Msg(4050003); // [Mio] Do you know a dish like that?

		int sel = -1;
		TArray<int> Items;

		// Has a meal
		if(HasItem(EItemKind::IK_Cuisine, false, 2))
		{
			sel = Choice(
				// [Choice 1] Teach Mio a dish.
				4050004,
				// [Choice 2] Don't teach a dish (For now).
				4050005
			);
		}
		// Does not have a meal
		else
		{
			Choice(
				// [Choice 2] Don't teach a dish (For now).
				4050005
			);
		}

		// [Choice 1] Teach Mio a dish.
		if(sel == 0)
		{
			//	* Here, transition to the item list screen.
			//	 Select Cooking or Recipe under player control.
			//	-> If item selection is canceled after the transition,
			//	 Run the Choice 2 process (= same process as not teaching)
			sel = Adv.SelectPresent(EItemKind::IK_Cuisine, 2);
		}

		// Note: The following process branches by condition and displays only one of the two.
		FMIACookingRecipeInfo RecipeInfo;
		if(sel > 0 && GetRecipeInfo(sel, RecipeInfo))
		{
			FMIAEventMessage Evaluate;
			Evaluate.CharaID = 220;
			Evaluate.Message = RecipeInfo.MioEvaluateText;
			Evaluate.Voice   = RecipeInfo.MioEvaluateVoice;

			// C003 -----------------------------------------------------------
			// (1) The selected Cooking or Recipe is compared to the specified value
			//    If it was a not-tasty setting (= a bad setting)
			if(RecipeInfo.MioEvaluation == 0)
			{
				Mio.PlayAnim(4, bLoop: false);

				Msg(4050006); // [Mio] I see. This really does seem like a dish only a Cave Raider could eat.

				// C003 -------------------------------------------------------
				Mio.StopAnim().PlayAnim(2).Facial("Idle.Painful");

				Msg(4050007); // [Mio] ...But it doesn't look very tasty.

				// C004 -------------------------------------------------------
//				Adv.PlayBgm(107, 1.f); // Low cooking rating
				Mio.PlayAnim(3);

				Adv.Msg(9001029, Evaluate, LogParam: sel); // Mio evaluation message

				Msg(4050008); // [Mio] Sorry, but could you tell me a dish that looks a little tastier?

				// In this case, this does not count as clearing the event.
				// If the trigger conditions are met, this event is shown again from the start.
			}
			// //--------------------------------------------------------------
			// Cooking rating: average
			else if(RecipeInfo.MioEvaluation == 1)
			{
				MIAStatus::PlayerDecItem(sel, 1, false);

				Items.Add(4369); // Paralysis medicine
				Items.Add(4367); // Red Antidote
				Items.Add(4368); // Blue Antidote

				Mio.PlayAnim(4, bLoop: false);

				Msg(4050006); // [Mio] I see. This really does seem like a dish only a Cave Raider could eat.

//				Adv.PlayBgm(107, 1.f); // Cooking rating: average

				Adv.Msg(9001029, Evaluate, LogParam: sel); // Mio evaluation message

				Msg(4050011); // [Mio] Thank you. It's not much to call thanks, but I'll give you this.
			}
			// C006 -----------------------------------------------------------
			// (2) The selected Cooking or Recipe is compared to the specified value
			//    If it was a tasty setting
			else
			{
				MIAStatus::PlayerDecItem(sel, 1, false);

				Items.Add(6210); // Overseas baked sweets
				Items.Add(6190); // Overseas portable food
				Items.Add(6220); // Various bottled goods

				Mio.PlayAnim(4, bLoop: false);

				Msg(4050009); // [Mio] I see. This looks quite delicious.
				Msg(4050010); // [Mio] What's more, it looks like a dish only a Cave Raider could possibly taste.

				// C008 -------------------------------------------------------
				Mio.StopAnim().PlayAnim(1).Facial("Idle.Happy");

//				Adv.PlayBgm(109, 1.f); // High cooking rating

				Adv.Msg(9001029, Evaluate, LogParam: sel); // Mio evaluation message

				Msg(4050011); // [Mio] Thank you. It's not much to call thanks, but I'll give you this.

				// ***No voice*** (situation explanation by the system)

//				Msg(4050012); // [Information]{NAME}received an overseas "item" from Mio.

				// In this case, this event counts as cleared.
			}

			// reward
			if(Items.Num() >= 1) GetRewardItem(Ctrl, Items, 4050012);
		}
		// C011 ---------------------------------------------------------------
		// [Choice 2] Don't teach a dish (For now).
		// * Also if the selection is canceled on the item list screen,
		//  Run this Choice 2 process.
		else
		{
			Mio.PlayAnim(0);

			Msg(4050013); // [Mio] I see, that's a shame. I really wanted you to try a dish you can only get here...

			// In this case, this does not count as clearing the event.
			// If the trigger conditions are met, this event is shown again from the start.
		}

		EventStatus.EventCleared(220);

		// Notebook "Mio"
		ReleaseCharacter(220, 0);

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.OnEndEvent();
		Adv.RecallPanel();
	}

}; // class DeepEvent60
