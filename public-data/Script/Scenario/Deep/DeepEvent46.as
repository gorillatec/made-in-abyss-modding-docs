//*****************************************************************************
//	Map46 5th Layer / Sandy Ice Area1
//
//	MIA_3_004 Side Quest arc Relic Collector: Hidden Event
//*****************************************************************************
import Scenario.Deep.DeepEventBase;
import Core.ASBossFieldActor;

class DeepEvent46 : DeepEventBase
{
//*****************************************************************************
//	Common process
//*****************************************************************************
	//*************************************************************************
	//	variable
	//*************************************************************************
	// MIA_3_004_50Showdown with Detchuanga
	private		UASPreloadActor		TalkDechuanga;	// Detchuanga
	//*************************************************************************
	//	Setup at level start
	//*************************************************************************
	void OnLevelSetup(const int EvNo) override
	{
		// MIA_3_004_50Showdown with Detchuanga
		if(Sub3004_ExActive(0))
		{
			TalkDechuanga = Adv.PreloadTalkActor("0371Dechuanga", "EV", n"EvPos_S300450");

			// Random placement prohibited
			Adv.bStopRandomSpawn = true;

			// Add enemy sublevel loading
			LoadEnemiesLevel("_S300451");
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
		// MIA_3_004_50Showdown with Detchuanga
		if(TalkDechuanga != nullptr) TalkDechuanga.Show();

		Adv.StoreTalkActorShowFlag();

		Super::UpdateEvent();
	}
	//*************************************************************************
	//	Exclamation mark and collision settings
	//*************************************************************************
	void UpdateCautionAndCollision()
	{
		// Detchuanga ! mark settings
		if(TalkDechuanga != nullptr) TalkDechuanga.ShowCaution(EventStatus.GetCautionType(46, 370), false);

		// MIA_3_004_50Showdown with Detchuanga
		if(Sub3004_ExActive(0)) EnableCollisionFromFindTag(n"EvOverlap_S300450");
	}
	//*************************************************************************
	//	Overlap event
	//*************************************************************************
	bool OverlapEvent(const int EvNo, const int CallEvNo) override
	{
		// MIA_3_004_50Showdown with Detchuanga
		if(Sub3004_ExActive(0) && CallEvNo == 300450) OnExecEvent(n"Sub300450_C001_Adv");

		// Call parent function
		return Super::OverlapEvent(EvNo, CallEvNo);
	}
	//*************************************************************************
	//	End sequence play
	//*************************************************************************
	void OnEndSequence(const int EvNo, const int SeqNo) override
	{
		// MIA_3_004_50Showdown with Detchuanga
			 if(SeqNo == 300450) OnExecEvent(n"Sub300450_BattleStart");
		// MIA_3_004_60Battle with Detchuanga ended
		else if(SeqNo == 300460) OnExecEvent(n"Sub300460_BattleEnd");
	}
	//*************************************************************************
	//	Enemy death in territory
	//*************************************************************************
	void OnEnemyDeathEvent(const int EvNo, const FName Tag, const int EnemyID) override
	{
		// MIA_3_004_60Battle with Detchuanga ended
		if(Tag == n"Sub300450") OnExecEvent(n"Sub300460_Seq");
	}
//*****************************************************************************
//	MIA_3_004 Side Quest arc Relic Collector: Hidden Event
//*****************************************************************************
	//*************************************************************************
	//	MIA_3_004_50Showdown with Detchuanga
	//
	//	[Condition]: [Black Whistle] (master) or above -> can dive to the 5th Layer
	//			: Play state from the 2nd playthrough onward
	//			:MIA_2_009"Best Friend 8" already cleared
	//			:MIA_3_004Relic Collector: Part 4 cleared
	//	[Location]: Abyss 5th Layer, *Undecided* (a place not very far from the Front Base)
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	* The Detchuanga graphic displayed in this event
	//	 both eye colors the same as Tiare's abnormal color
	//	 is the resulting design.
	//
	//	Note: Show Detchuanga on this map, and when you talk to him,
	//	 This event is expected to occur.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	C001~(ADV)
	//-------------------------------------------------------------------------
	void Sub300450_C001_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer();
		auto Mio    = Ctrl.SpawnActor(220, "0220Mio");
		auto Dechu  = Ctrl.SpawnActor(370, "0371Dechuanga");
		auto Raider = Ctrl.SpawnActor(420, "0420HiredCaveRaider");
		Mio.PlayAnimNo = 0;
		Dechu.PlayAnimNo = 0;
		Raider.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 55, n"EvCam_S300450_C1");
		Ctrl.CreateSwitcher(2, 10, n"EvCam_S300450_C2");
		Ctrl.CreateSwitcher(3, 25, n"EvPos99");
		Ctrl.CreateSwitcher(4, 12, n"EvPos99");
		Ctrl.CreateSwitcher(5, 52, n"EvCam_S300450_C1");		//Dedicated camera filming Detchuanga(Start)
		Ctrl.CreateSwitcher(6, 53, n"EvCam_S300450_C1");		//Detchuanga monologue camera 1
		Ctrl.CreateSwitcher(7, 54, n"EvCam_S300450_C1");		//Detchuanga monologue camera 2
		Ctrl.CreateSwitcher(8, 56, n"EvCam_S300450_C1");		//Detchuanga monologue camera 2 animation


		// Bind to camera
		Ctrl.BindSwitcher(5, Dechu);
		Ctrl.BindSwitcher(2, Player);
		Ctrl.BindSwitcher(3, Mio);
		Ctrl.BindSwitcher(4, Raider);

		// C001 ---------------------------------------------------------------
		Adv.PlayBgm(43); // For field 3

		Ctrl.SwitchCamera(5, false);							//Dedicated camera filming Detchuanga(Start)
		Ctrl.BindSwitcher(1, Dechu);
		Ctrl.SwitchCamera(1, false, 5.f);						//Camera animation

		Player.PlayAnim(2, 0.f).Facial("Idle.Angry");
		pause(); pause(); Adv.FadeIn();
		Dechu.PlayAnim(1).Facial("Idle.Happy");

		Msg(3004100); // [Detchuanga] ...Hey,{NAME}.

		// C002 ---------------------------------------------------------------
		Dechu.PlayAnim(16).Facial("Idle.Normal");

		Msg(3004101); // [Detchuanga] Won't you show it to me?
		Msg(3004102); // [Detchuanga] Your White Whistle... No, Tiare's form...

		// C004 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2);

		Msg(3004103); // [Detchuanga] So this is... the mystery of the Abyss...
		Msg(3004104); // [Detchuanga] That a person's body could change like this is very hard to believe.

		// C006 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);
		Dechu.PlayAnim(0).Facial("Idle.Happy");
		Player.PlayAnim(0, 0.f);

		Msg(3004105); // [Detchuanga] Well then, I'll receive that White Whistle.

		// C006 ---------------------------------------------------------------
		Dechu.Facial("Idle.Normal");

		Msg(3004106); // [Detchuanga] Ah, don't worry. I'll be sure to reward you properly.
		Msg(3004107); // [Detchuanga] Let's see. Would about 100 million Orth meet your hopes?

		// C009 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2);
		Adv.MsgHide();
		Player.PlayAnim(5, bLoop: false).WaitAnime();
		Adv.Wait(1.f);

		// C010 ---------------------------------------------------------------
		Ctrl.BindSwitcher(6, Dechu);
		Ctrl.SwitchCamera(6);					//Detchuanga monologue camera 1
		Player.PlayAnim(2, 0.f);

		Msg(3004108); // [Detchuanga] I see, it's not enough...
		Msg(3004109); // [Detchuanga] Then, whether 1 billion or 10 billion, just name the amount you want.

		int sel = Choice(
			// [Choice 1] Are you kidding me?
			3004110,
			// [Choice 2] I don't want your money!
			3004111
		);

		// [Choice 1] Are you kidding me?
		if(sel == 0)
		{
			Msg(3004112); // [Detchuanga] I have absolutely no intention of joking, but...
		}
		// [Choice 2] I don't want your money!
		else if(sel == 1)
		{
			Dechu.PlayAnim(16);

			Msg(3004113); // [Detchuanga] If not money, I'd like you to tell me what you want...
		}

		// C014 ---------------------------------------------------------------
		Ctrl.BindSwitcher(1, Dechu);

		Ctrl.SwitchCamera(1);
		Dechu.PlayAnim(0);

		Msg(3004114); // [Detchuanga] To begin with, why are you so angry?
		Msg(3004115); // [Detchuanga] ...Ah, come to think of it, you didn't know about my relationship with Tiare.

		// C016 ---------------------------------------------------------------
		Adv.StopBgm(2.f);
		Ctrl.SwitchCamera(1);

		Msg(3004116); // [Detchuanga] Then if you hear me out, you should be convinced.

		Ctrl.BindSwitcher(7, Player);
		Ctrl.BindSwitcher(7, Dechu);
		Player.SetPos(-1.f, true);
		Dechu.SetPos( 1.f, true);
		Ctrl.SwitchCamera(7);				//Detchuanga special camera 2

		Ctrl.BindSwitcher(8, Player);
		Ctrl.BindSwitcher(8, Dechu);
		Player.SetPos(-1.f, true);
		Dechu.SetPos( 1.f, true);
		Adv.PlayBgm(37); // for the sub-eventBGM
		Ctrl.SwitchCamera(8, false, 10.f);						//Camera animation

		Msg(3004117); // [Detchuanga] Listen. Tiare was once afflicted with an incurable disease and waiting to die.

		// C018 ---------------------------------------------------------------
		Dechu.PlayAnim(16);

		Msg(3004118); // [Detchuanga] His parents sold him to me just to get rid of a nuisance.5,000" Orth or so.

		// C019 ---------------------------------------------------------------
		Dechu.PlayAnim(0);

		Msg(3004119); // [Detchuanga] That is why ownership of Tiare belongs to me.

		// C020 ---------------------------------------------------------------
		Dechu.PlayAnim(16);

		Msg(3004120); // [Detchuanga] If so, ownership of the White Whistle he transformed into should naturally be mine as well.

		// C021 ---------------------------------------------------------------
		Ctrl.BindSwitcher(2, Player);
		Ctrl.BindSwitcher(6, Dechu);
		Player.SetPos(0.f, true);
		Dechu.SetPos(0.f, true);
		Ctrl.SwitchCamera(2);
		Adv.MsgHide();
		Adv.Wait(2.f);

		// C022 ---------------------------------------------------------------
		Ctrl.SwitchCamera(6);					//Detchuanga monologue camera 1
		Dechu.PlayAnim(0);

		Msg(3004121); // [Detchuanga] That is not all. Why do you think Tiare, who had a terminal illness, was able to become a Cave Raider?
		Msg(3004122); // [Detchuanga] That, you see. My collection...
		Msg(3004123); // [Detchuanga] Because I gave him the Fruitful Orb (Poinheart).

		// C025 ---------------------------------------------------------------
		Dechu.PlayAnim(16);

		Msg(3004124); // [Detchuanga] That's right... the Relics in both my eyes right now.

		// C026 ---------------------------------------------------------------
		Dechu.PlayAnim(0);

		Msg(3004125); // [Detchuanga] I never thought I'd end up implanting a Relic in myself, though.

		// C027 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.MuteEnvSound();
		Adv.BlackFadeOut();
		Ctrl.SwitchCamera(3, false);

		// Set to daytime
		int AbyssTime = GetAbyssTime();
		Adv.SetAbyssTimeAndReset(11, 0);

		// Event background: black fill
		auto Pic1073 = Ctrl.SpawnPicture(1073).Show();
		Ctrl.SetLightColorToAllActor(FLinearColor(0.9f, 0.6f, 0.3f, 1.f));
		pause(); pause(); Adv.FadeIn();

		Msg(3003001); // [Mio] Oh, it's you.
		Msg(3003002); // [Mio] Don't worry. Mr. Detchuanga has completely recovered.

		Mio.PlayAnim(5, bLoop: false).Facial("Idle.Sad");

		Msg(3003003); // [Mio] Honestly, I thought he wouldn't make it, but he recovered overnight like a miracle.
		Msg(3003004); // [Mio] Aftereffects appeared, but it seems they were only a matter of appearance. You were really lucky.

		// C031 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut();
		Ctrl.DestroyPicture(Pic1073);

		// C032 ---------------------------------------------------------------
		Ctrl.SwitchCamera(4, false);
		auto Pic1070 = Ctrl.SpawnPicture(1070).Show();
		Ctrl.SetLightColorToAllActor(FLinearColor(0.9f, 0.6f, 0.3f, 1.f));
		pause(); pause(); Adv.FadeIn();

		Msg(3004010); // [Hired Cave Raider] ...What? You're asking why I'm diving this deep?
		Msg(3004011); // [Hired Cave Raider] Can't be helped. It's the client's request.

		// C034 ---------------------------------------------------------------
		Raider.PlayAnim(7).Facial("Idle.Amazed");

		Msg(3004012); // [Hired Cave Raider] I did say to turn back right away if it was impossible, but...

		// C035 ---------------------------------------------------------------
		Raider.Facial("Idle.Normal");

		Msg(3004013); // [Hired Cave Raider] For now, I'm managing somehow.

		// C036 ---------------------------------------------------------------
		Raider.PlayAnim(0);

		Msg(3004014); // [Hired Cave Raider] Sure, he doesn't have any knowledge as a Cave Raider, and he's definitely an amateur, but his movements are something else.

		// C037 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut();
		Ctrl.DestroyPicture(Pic1070);

		// Restore the time
		Adv.SetAbyssTimeAndReset(AbyssTime / 100, AbyssTime % 10);

		// C038 ---------------------------------------------------------------
		Ctrl.BindSwitcher(1, Dechu);
		Ctrl.SwitchCamera(1, false);
		Adv.ResumeEnvSound();
		pause(); pause(); Adv.FadeIn();

		Msg(3004126); // [Detchuanga] In exchange for my aid to Tiare, the promise was that when he obtained a White Whistle as a Cave Raider, he would give it to me.
		Msg(3004127); // [Detchuanga] However... it seems I was being deceived.
		Msg(3004128); // [Detchuanga] It seems Tiare hated having his White Whistle made part of a collection. It might be that thing called a Cave Raider's pride.

		// C041 ---------------------------------------------------------------
		Dechu.PlayAnim(15);

		Msg(3004129); // [Detchuanga] ...Hm? So that's how it is.

		// C042 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2);

		Msg(3004130); // [Detchuanga] So you, too, as a Cave Raider, don't want to give me a White Whistle.

		// C043 ---------------------------------------------------------------
		Adv.MsgClose();
		Player.PlayAnim(0).PlayAnim(5, bLoop: false).WaitAnime();
		Adv.Wait(1.f);

		// C044 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);
		Dechu.PlayAnim(1);

		Msg(3004131); // [Detchuanga] Hehehe... Hearing that only made me want it even more.

		// C045 ---------------------------------------------------------------
		Dechu.PlayAnim(0);

		Msg(3004132); // [Detchuanga] What satisfies me now is no longer a mere Relic.
		Msg(3004133); // [Detchuanga] I require the life of those who use Relics.
		Msg(3004134); // [Detchuanga] And I am moved by nothing but the way they die...
		Msg(3004135); // [Detchuanga] I'd been thinking all along about how I'd display a White Whistle once I obtained one...

		// C049 ---------------------------------------------------------------
		Ctrl.BindSwitcher(6, Dechu);
		Ctrl.SwitchCamera(6);					//Detchuanga monologue camera 1
		Dechu.PlayAnim(15);

		Msg(3004136); // [Detchuanga] As I thought, a White Whistle is beautiful when it is with a Cave Raider.

		// C050 ---------------------------------------------------------------
		Dechu.PlayAnim(0);

		Msg(3004137); // [Detchuanga] I'm convinced it will look its best displayed together with you.

		// C051 ---------------------------------------------------------------
		Dechu.PlayAnim(1);

		Msg(3004138); // [Detchuanga] I'll ask the finest craftsman to finish you as a wonderful taxidermy.

		// C052 ---------------------------------------------------------------
		Dechu.PlayAnim(16);

		Msg(3004139); // [Detchuanga] And then, I will adorn that neck with Tiare's White Whistle.

		Adv.OnEndEvent(true, true);

		// C053~(Play sequence)
		Sub300450_C053_Seq();
	}
	//-------------------------------------------------------------------------
	//	C053~(Play sequence)
	//-------------------------------------------------------------------------
	void Sub300450_C053_Seq()
	{
/*
		Msg(3004140); // [Detchuanga] ...Ah! There is no doubt this will become the supreme treasure even among my collection!
		Msg(3004141); // [Detchuanga] It will surely move me like nothing ever has!
		Msg(3004142); // [Detchuanga] Come! Now is the time I'll obtain it!
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklogs(3004140, 3004142);

		Adv.SequenceSetup();
		Adv.DirectPlaySequence("SEQ_MIA_3_004_50", 300450);

		// After sequence play Sub300450_BattleStart to
	}
	//*************************************************************************
	//	Scenario control: confine to the map
	//
	//	If needed, seal the map so you cannot leave this area.
	//*************************************************************************
	void Sub300450_BattleStart()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Player-attacking enemies disabled
		SetRaidEnable(false);
		// Mail Balloon save prohibited
		Adv.bNotSaveInEvent = true;

		Adv.ReplayGameBgm(12); //For the final battle

		// Delete Detchuanga for the event
		Adv.DestroyPreloadActor(TalkDechuanga);
		TalkDechuanga = nullptr;

		// Sublevel loading
		SubLevelList.Empty();
		LoadEnemiesLevel("_S300450");
		Adv.LoadSubLevels(SubLevelList);
		Adv.WaitSubLevelLoading();

		SetEvVal(EEventValue::SUB_RELIC_COLLECTOR_S, 1);

		// Update event state
		UpdateEvent();

		ShowBossWall(n"BossField_S300450");
		Adv.WarpPlayer(n"EvPlayer_S300450");

		Adv.OnEndEvent();
	}
	//*************************************************************************
	//	MIA_3_004_60Battle with Detchuanga ended
	//
	//	[Condition]: [Black Whistle] (master) or above -> can dive to the 5th Layer
	//
	//	[Location]: Abyss 5th Layer, *Undecided* (a place not very far from the Front Base)
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: When the battle with Detchuanga ends, it fades straight to black, and
	//	 This event occurs.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Play sequence
	//-------------------------------------------------------------------------
	void Sub300460_Seq()
	{
		if(!IsAliveAndIdle()) return;

		Adv.SequenceSetup(FadeOutSpeed: 0.25f);

		// Unload sublevel
		UnloadEnemiesLevel("_S300450");
/*
		Msg(3004143); // [Detchuanga] G-Give it to me!
		Msg(3004144); // [Detchuanga] It's mine... that...
		Msg(3004145); // [Detchuanga] My collection... you... as taxidermy...
		Msg(3004146); // [Detchuanga] My...White...Whistle...
		Msg(3004147); // [Detchuanga] ...My...
		Msg(3004148); // [Information] But Detchuanga has already died.
		Msg(3004149); // [Information]{NAME}for the Last Dive...
		Msg(3004150); // [Information] Heading for the Altar of the Absolute Boundary at the center of the Front Base (Ido Front), quietly left that place...
		Msg(3004151); // [Information] Detchuanga's corpse, controlled by the Fruitful Orb (Poinheart), vanished somewhere into the Abyss...
		Msg(3004152); // [Information] It will likely keep wandering until it completely decays...
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklogs(3004143, 3004152);

		Adv.DirectPlaySequence("SEQ_MIA_3_004_60", 300460);

		// After sequence play Sub300460_BattleEnd to
	}
	//-------------------------------------------------------------------------
	//	Battle end
	//-------------------------------------------------------------------------
	void Sub300460_BattleEnd()
	{
		auto Ctrl = Adv.OnBeginEvent(false, false, true);

		// Create switcher
		Ctrl.CreateSwitcher(1, 11, n"EvPos99");
		Ctrl.SwitchCamera(1, false);

		// Event background: black fill
		auto Pic1012 = Ctrl.SpawnPicture(1012, true).Show();
		pause(); pause(); Adv.FadeIn(0.f);

		// "Relic Collector: Hidden Event" cleared
		EvCleared(EEventValue::SUB_RELIC_COLLECTOR_S);

		// Set progress
		Adv.GI.EventProgress = 2;

		// No.10 My... White Whistle... [Defeated Detchuanga]
		ULibUtilities::UnlockAchievement(10);

		auto Popup = Ctrl.SpawnPicture(2003, true);
		PlaySystemSe(49);
		Popup.In(true);

		MIAStatus::PlayerAddItem(3003, 1, true);
		auto MsgInfo = MIADatabase::GetEventMessage(9001035);
		MsgInfo.Message = Adv.GI.FTextReplaceItemName(MsgInfo.Message, 3003);
		Adv.Msg(9001035, MsgInfo, LogParam: 3003);

		Popup.Out();
		Adv.MsgClose();
		Adv.BlackFadeOut();

		Adv.WarpPlayer(n"EvPlayer_S300460");

		// Item encyclopedia(Fruitful True Sphere)
		Adv.GI.GetFlagManager().ObtainItemFlagOn(3043);

		// Update event state
		UpdateEvent();

		// Player-attacking enemies enabled
		SetRaidEnable(true);
		// Mail Balloon save allowed
		Adv.bNotSaveInEvent = false;

		// Free play
		Adv.PlayGameBgm(GetMapBgm());
		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	Scenario control: remove Detchuanga
	//
	//	From here on, do not display Detchuanga.
	//*************************************************************************
	//*************************************************************************
	//	Game control: add a Relic item description
	//
	//	To present the Fruitful Orb (Poinheart) setting through indirect expression,
	//	Once the event above is cleared, add an explanation on the game system side.
	//
	//	As for the content, it will be something like the following. However, character limits and the like
	//	It is unknown, so the text is unfinished. The image is like an encyclopedia.
	//
	//	"Fruitful True Sphere" (Poor in Heart)
	//
	//	Parasitizes a corpse's eye socket and can move the corpse. Grade-3 Relic.
	//
	//	Each is a small sphere the size of an eyeball, but when not parasitizing a corpse,
	//	Can be stored in the pedestal that is the main body.
	//
	//	When an eyeball is pulled from a parasitized corpse, an amorphous tentacle extends from the other side,
	//	This is thought to connect to the brain's nerves and control the corpse.
	//
	//	When the corpse completely rots away or it is separated from the corpse, the original true sphere's
	//	Returns to its shape.
	//
	//	It is found parasitizing a corpse, but it could not be made to parasitize a corpse.
	//	Later, by Detchuanga's hand, the property of parasitizing only dying creatures
	//	Was elucidated.
	//
	//	While the parasitized creature is alive, physical functions improve greatly, and damage such as injuries also
	//	become easier to recover. However, physical illness cannot be cured.
	//*************************************************************************

}; // class DeepEvent46
