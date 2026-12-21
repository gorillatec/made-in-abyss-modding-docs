//*****************************************************************************
//	Map11 2nd Layer / Corpse-Weeper Den
//
//	MIA_3_006 Subquest arc: Mysterious Cave Raiding Party 2
//	MIA_2_007 "Deep" arc: Best Friend 6
//*****************************************************************************
import Scenario.Deep.DeepEventBase;
import Core.ASBossFieldActor;

class DeepEvent11 : DeepEventBase
{
//*****************************************************************************
//	Common process
//*****************************************************************************
	//*************************************************************************
	//	variable
	//*************************************************************************
	// MIA_3_006_10Find the requested recovery Relic
	private		int					KillCount = 0;		// Number of enemies defeated
	//*************************************************************************
	//	Setup at level start
	//*************************************************************************
	void OnLevelSetup(const int EvNo) override
	{
		// MIA_2_007_20"Discover a dangerous primeval creature"
		// MIA_2_007_30Attacked by dangerous primeval creatures
		// MIA_3_006_10Find the requested recovery Relic
		// Event occurring
		if(EvNo == 200720 || EvNo == 200730 || Sub3005_IsActive(1))
		{
			SetEvFlag(EEventFlag::LOAD_ENEMY_LEVEL, false);
			// Random placement prohibited
			Adv.bStopRandomSpawn = true;
		}
		else if(GetEvFlag(EEventFlag::LOAD_ENEMY_LEVEL))
		{
			// Add enemy sublevel loading
			LoadEnemiesLevel("_D");
		}

		// Sublevel loading
		SubLevelList.Add("/Game/MadeInAbyss/Maps/11/M11_BurntTree");
		Adv.LoadSubLevels(SubLevelList);
	}
	//*************************************************************************
	//	Exclamation mark and collision settings
	//*************************************************************************
	void UpdateCautionAndCollision()
	{
		const int EvNo = GetEventNo();

		// MIA_2_007_20"Discover a dangerous primeval creature"
		if(EvNo == 200720) EnableCollisionFromFindTag(n"EvOverlap_D200720", true, EMIACautionEnum::Main);

		// MIA_3_006_10Find the requested recovery Relic
		if(Sub3005_IsActive(1)) EnableCollisionFromFindTag(n"EvOverlap_S300610", true, EMIACautionEnum::Sub);

		// Pass-through prevention collision
		EnableCollisionFromFindTag(
			n"Blocking_NakikabaneEvent", EvNo == 200720, bSetHidden:true
		);
	}
	//*************************************************************************
	//	Overlap event
	//*************************************************************************
	bool OverlapEvent(const int EvNo, const int CallEvNo) override
	{
		// MIA_2_007_20"Discover a dangerous primeval creature"
			 if(EvNo == 200720 && CallEvNo == 200720) OnExecEvent(n"Deep200720_Seq");
		// MIA_3_006_10Find the requested recovery Relic
		else if(Sub3005_IsActive(1) && CallEvNo == 300610) OnExecEvent(n"Sub300610_Seq");

		// Call parent function
		return Super::OverlapEvent(EvNo, CallEvNo);
	}
	//*************************************************************************
	//	End sequence play
	//*************************************************************************
	void OnEndSequence(const int EvNo, const int SeqNo) override
	{
		// MIA_2_007_20"Discover a dangerous primeval creature"
		if(EvNo == 200720)
		{
			// MIA_2_007_30 to
			SetEventNo(200730);

			Deep200730_C001_Seq();
		}
		// MIA_2_007_30Attacked by dangerous primeval creatures
		else if(EvNo == 200730)
		{
			OnExecEvent(n"Deep200730_C011_Adv");
		}
		// MIA_3_006_10Find the requested recovery Relic
		else if(SeqNo == 300610)
		{
			OnExecEvent(n"Sub300610_Adv");
		}
	}
	//*************************************************************************
	//	Enemy death in territory
	//*************************************************************************
	void OnEnemyDeathEvent(const int EvNo, const FName Tag, const int EnemyID) override
	{
		// MIA_3_006"Mysterious Cave Raiding Party 2"
		if(Tag == n"Sub3006")
		{
			++ KillCount;
			if(KillCount >= 2) OnExecEvent(n"Sub300620_BattleEnd");
		}
	}
//*****************************************************************************
//	MIA_2_007 "Deep" arc: Best Friend 6
//*****************************************************************************
	//*************************************************************************
	//	MIA_2_007_20"Discover a dangerous primeval creature"
	//
	//	[Condition]: [Blue Whistle] (full-fledged) or higher -> can dive as far as the 2nd Layer
	//	[Location]: Somewhere in the Abyss 2nd Layer (assumed not very deep)
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: There is some kind of in-game destination display, and up to there
	//	 When the PC is moved under player control, this event
	//	 It is assumed that it will occur.
	//*************************************************************************
	void Deep200720_Seq()
	{
/*
		Msg(2007029); // [Information] It seems the target primeval creature has been discovered.
		Msg(2007030); // [Information]{NAME}decided to start the ecology survey as is.
		Msg(2007031); // [Information] After continuing the ecology survey for a while,\n{NAME}decided to leave this place.
		Msg(2007032); // [Information] However, you're suddenly surrounded!
		Msg(2007033); // [Information] You must somehow escape the area!
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklogs(2007029, 2007033);

		// Play sequence
		Adv.SequenceSetup(EnvVolume: 0.1f);
		Adv.DirectPlaySequence("SEQ_MIA_2_007_20");

		// After sequence play Deep200730_C001_Seq to
	}
	//*************************************************************************
	//	MIA_2_007_30Attacked by dangerous primeval creatures
	//
	//	[Condition]: [Blue Whistle] (full-fledged) or higher -> can dive as far as the 2nd Layer
	//	[Location]: Somewhere in the Abyss 2nd Layer (assumed not very deep)
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: This event occurs when the PC arrives at the destination.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	C001~(Play sequence)
	//-------------------------------------------------------------------------
	void Deep200730_C001_Seq()
	{
		// Quest achieved: 2nd Layer Survey
		Adv.QuestAchieved(44);
/*
		// C001 ---------------------------------------------------------------
		Msg(2007034); // [Tiare] ...Now's our chance! Let's run,{NAME}!
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklog(2007034);

		// Play sequence
		Adv.SequenceSetup(EnvVolume: 0.1f);
		Adv.DirectPlaySequence("SEQ_MIA_2_007_30");

		// After sequence play Deep200730_C011_Adv to
	}
	//-------------------------------------------------------------------------
	//	C011~(ADV)
	//
	//	* From here on, for Tiare's face, with a bandage wrapped over one eye
	//	 assume the graphic. Into their own remaining eyeball, one more,
	//	 assumed the Relic "true sphere" was transplanted. Not yet adapted
	//	 has not settled in, so the wound has not healed and they wear a bandage. However,
	//	 Already in a state where the effect of improved physical ability is showing.
	//-------------------------------------------------------------------------
	void Deep200730_C011_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer(false, -1.f);
		auto Tiare  = Ctrl.SpawnActor(383, "0383Tiare", false, 1.f);
		auto Tiare0 = Ctrl.SpawnActor(380, "0380Tiare");
		auto TiareB = Ctrl.SpawnActor(384, "0383Tiare");
		Tiare.PlayAnimNo = 0;
		Tiare0.PlayAnimNo = 2;
		TiareB.PlayAnimNo = 11;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam_D200730_C1");
		Ctrl.CreateSwitcher(2, 10, n"EvPos99");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Tiare);
		Ctrl.BindSwitcher(2, Tiare0);
		Ctrl.BindSwitcher(1, TiareB);

		// C011 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		TiareB.Facial("Idle.Angry");
		Tiare.LookAt(Player);
		Adv.Wait(2.f);
		pause(); pause(); Adv.FadeIn(3.f);

		Msg(2007035, 384); // [Tiare] ...Are you all right?

		// C012 ---------------------------------------------------------------
		TiareB.PlayAnim(2,0.6f).Facial("Idle.Normal");
		Adv.PlayBgm(31); // Heroic
		
		Msg(2007036, 384); // [Tiare] I'm glad we made it in time. That was close,{NAME}.

		// C013 ---------------------------------------------------------------
		// Here, display the protagonist's character and have them act surprised.
		Adv.MsgClose();
		Ctrl.ExecSeq(SeqOut(TiareB));
		Player.PlayAnim(6,0.3f).Facial("Idle.Surprise_One");
		Ctrl.ExecSeq(SeqIn(Player, Tiare), SeqIn(Tiare, Player));
		Adv.Wait(0.5f);
		Player.PlayAnim(0,0.5f);

		// C014 ---------------------------------------------------------------
		Tiare.PlayAnim(14,0.6f).Facial("Idle.Painful");

		Msg(2007037, 383); // [Tiare] To get a reaction like that when we meet after so long...

		Player.PlayAnim(0).Facial("Idle.Normal");

		Msg(2007038, 383); // [Tiare] What a shame. I thought you'd be happy to see me again.

		int sel = Choice(
			// [Choice 1] I've been so worried about you!
			2007039,
			// [Choice 2] What have you been doing all this time?
			2007040
		);

		// C015 ---------------------------------------------------------------
		// [Choice 1] I've been so worried about you!
		if(sel == 0)
		{
			Tiare.PlayAnim(14).Facial("Idle.Painful");

			Msg(2007041, 383); // [Tiare] Sorry. I made you worry.
		}
		// C016 ---------------------------------------------------------------
		// [Choice 2] What have you been doing all this time?
		else
		{
			Tiare.PlayAnim(18,0.8f).Facial("Idle.Normal");

			Msg(2007042, 383); // [Tiare] I was cave raiding in the Abyss.
		}

		// C017 ---------------------------------------------------------------
		// Here, a performance of the protagonist talking to someone.
		// If possible, gesture around one's own eyes,
		// Give the impression of pointing out Tiare's bandage.
		Adv.MsgClose();
		Player.PlayAnim(10).Facial("Idle.Talk");
		Adv.Wait(3.f);
		Player.PlayAnim(0).Facial("Idle.Normal");

		// C018 ---------------------------------------------------------------
		Tiare.PlayAnim(2).Facial("Idle.Normal");
		Adv.StopBgm(2.f);

		Msg(2007043, 383); // [Tiare] Hm? You mean these bandages?

		// C019 ---------------------------------------------------------------
		Tiare.PlayAnim(4,0.3f, bLoop: false);
		Msg(2007044, 383); // [Tiare] Ah, this is nothing major. I needed it no matter what.

		// C020 ---------------------------------------------------------------
		// Tiare, a performance like shaking her head left and right.
		Tiare.PlayAnim(5, bLoop: false).WaitAnime();
		Tiare.PlayAnim(3,0.5f);
		Adv.PlayBgm(32); // Mysterious

		Msg(2007045, 383); // [Tiare] You know,{NAME}. I have to apologize to you. That promise with you...

		Adv.MsgClose();
		Adv.MuteEnvSound();
		Adv.BlackFadeOut(1.f);

		// C021 ---------------------------------------------------------------
		// MIA_2_003_80Flashback of Return to the Orphanage
		// Still image
		Ctrl.SwitchCamera(2, false);

		// Set to daytime
		int AbyssTime = GetAbyssTime();
		Adv.SetAbyssTimeAndReset(11, 0);
		Ctrl.SetLightColorToAllActor(FLinearColor(0.4f, 0.3f, 0.2f, 1.f));


		auto Pic1069 = Ctrl.SpawnPicture(1069).Show();
		Tiare0.Facial("Idle.Angry");
		Tiare.PlayAnim(0).Facial("Idle.Painful");
		Adv.Wait(1.f);
		pause(); pause(); Adv.FadeIn(1.f);

		Msg(2003156); // [Tiare] Let's do our best to become White Whistles together!

		Tiare0.PlayAnim(0).Facial("Idle.Happy");

		Msg(2003157); // [Tiare] Okay? This is a special promise just between the two of us, right?

		// C023 ---------------------------------------------------------------
		// Still picture: the same picture continues, so switch back to another picture
		Adv.MsgClose();
		Adv.Wait(2.f);
		Tiare0.PlayAnim(0).Facial("Idle.Normal");

		Msg(2003160); // [Tiare] Thanks! This promise...

		Tiare0.PlayAnim(1).Facial("Idle.Happy");

		Msg(2003161); // [Tiare] It'll be something I'll never forget!

		// Flashback end
		Adv.MsgClose();
		Adv.BlackFadeOut(1.f);

		Ctrl.DestroyPicture(Pic1069);

		// Restore the time
		Adv.SetAbyssTimeAndReset(AbyssTime / 100, AbyssTime % 10);

		// C025 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);

		Player.PlayAnim(0, 0.f).Facial("Idle.Sad");

		Adv.ResumeEnvSound();
		pause(); pause(); Adv.FadeIn(1.f);

		Tiare.PlayAnim(14, 0.6f).NoLook();
		Msg(2007046, 383); // [Tiare] I don't think I can protect them anymore...
		Tiare.PlayAnim(18, 0.6f).NoLook();
		Msg(2007047, 383); // [Tiare] I wanted to keep cave raiding with you, if I could.
		Tiare.PlayAnim(5, bLoop: false).WaitAnime();
		Tiare.PlayAnim(2, 0.8f);
		Msg(2007048, 383); // [Tiare] But... I... don't have time... so...

		// C028 ---------------------------------------------------------------
		// Tiare, a serious expression here. Until then she was looking down,
		// image of her raising her face and looking at the protagonist.
		Tiare.PlayAnim(0).Facial("Idle.Angry").LookAt(Player);

		// C029 ---------------------------------------------------------------
		Tiare.PlayAnim(1, 0.6f);
		Msg(2007049, 383); // [Tiare] Even if I break my promise with you, I'll aim for the bottom of the Abyss alone.

		// C030 ---------------------------------------------------------------
		// Here, the protagonist shakes their head side to side and such, Tiare
		// Acting as if trying to stop Tiare.
		Adv.MsgClose();
		Tiare.Facial("Idle.Normal");
		Player.PlayAnim(5, bLoop: false).Facial("Idle.Sad").WaitAnime();
		Player.PlayAnim(3);

		// C031 ---------------------------------------------------------------
		Tiare.PlayAnim(25).Facial("Idle.Sad").LookAt(Player);
		Msg(2007050, 383); // [Tiare] Don't tell me to stop. That's too cruel...
		Tiare.PlayAnim(26).LookAt(Player);
		Msg(2007051, 383); // [Tiare] Are you going to tell me to go back?
		Tiare.PlayAnim(27).NoLook();
		Msg(2007052, 383); // [Tiare] To that life of just lying in bed, only longing for cave-raiding tales of the Abyss...!

		// C034 ---------------------------------------------------------------
		Tiare.PlayAnim(2).PlayAnim(5, 1.f,bLoop: false).Facial("Idle.Sad").LookAt(Player);

		Msg(2007053, 383); // [Tiare] No way... I don't want to die!

		// C035 ---------------------------------------------------------------
		// Here, Tiare acts out pressing the back of her hand to her eyes.
		Player.Facial("Idle.Painful");
		Tiare.StopAnim().PlayAnim(20, bLoop: false).Facial("Idle.Normal");

		Msg(2007054, 383); // [Tiare] I... am a Cave Raider...

		// C036 ---------------------------------------------------------------
		Tiare.PlayAnim(26).LookAt(Player);

		Player.Facial("Idle.Sad");

		Msg(2007055, 383); // [Tiare] No matter what happens from here on, I won't regret a thing.

		// C037 ---------------------------------------------------------------
		Tiare.PlayAnim(2).Facial("Idle.Sad");

		Msg(2007056, 383); // [Tiare] If I had just one regret...

		// C038 ---------------------------------------------------------------
		Tiare.StopAnim().PlayAnim(14);

		Msg(2007057, 383); // [Tiare] I wanted to aim for White Whistle together, just the two of us...

		// C039 ---------------------------------------------------------------
		Tiare.PlayAnim(2).Facial("Idle.Painful");
		Player.Facial("Idle.Normal");

		Msg(2007058, 383); // [Tiare] I'll go on ahead. If you keep aiming to become a White Whistle...

		// C040 ---------------------------------------------------------------
		Tiare.PlayAnim(0).Facial("Idle.Normal");

		Msg(2007059, 383); // [Tiare] We might meet again. That's all I'm looking forward to...
		Msg(2007060, 383); // [Tiare] Goodbye,{NAME}.

		// C042 ---------------------------------------------------------------
		// Remove Tiare's character
		Adv.MsgClose();
		Ctrl.ExecSeq(SeqOut(Tiare));
		Adv.Wait(1.5f);

		// C043 ---------------------------------------------------------------
		Adv.BlackFadeOut();

		// Event background: black fill
		auto Pic1012b = Ctrl.SpawnPicture(1012, true).Show();
		pause(); pause(); Adv.FadeIn();

		Msg(2007061); // [Information] And with that, Tiare leaves.
		Msg(2007062); // [Information] Judged it would be difficult to keep chasing{NAME}decided to return to the surface for now.

		// MIA_2_007_40 to
		SetEventNo(200740);

		// To Belchero Orphanage
		Adv.OnChangeMap(80);
	}
//*****************************************************************************
//	MIA_3_006 Subquest arc: Mysterious Cave Raiding Party 2
//*****************************************************************************
	//*************************************************************************
	//	MIA_3_006_10Find the requested recovery Relic
	//
	//	[Condition]: [Blue Whistle] (full-fledged) or higher -> can dive as far as the 2nd Layer
	//	[Location]: Abyss 1st Layer, *Undecided* (inner area at least 1/3 in from the entrance)
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: If you examine a specific point on the map, this event occurs.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	C001~(Play sequence)
	//-------------------------------------------------------------------------
	void Sub300610_Seq()
	{
/*
		Msg(3006001); // [Information] The spot where the Relic you were asked to recover was left seems to be around here.
		Msg(3006002); // [Information] Searching the surroundings, you found the hidden Relic.
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklogs(3006001, 3006002);

		// Play sequence
		Adv.SequenceSetup();
		Adv.DirectPlaySequence("SEQ_MIA_3_006_10", 300610);

		// After sequence play Sub300610_Adv to
	}
	//-------------------------------------------------------------------------
	//	C003~(ADV)
	//-------------------------------------------------------------------------
	void Sub300610_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player  = Ctrl.SpawnPlayer(true, -1.f);
		auto RaiderF = Ctrl.SpawnActor(430, "0430ExoticCaveRaider1", true, 1.f);
		RaiderF.PlayAnimNo = 2;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 12, n"EvCam_S300610_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, RaiderF);

		// C003 ---------------------------------------------------------------
		Adv.PlayBgm(31); // Heroic
		Ctrl.SwitchCamera(1, false);
		Player.LookAt(RaiderF, true).PlayAnim(2, 0.f).Facial("Idle.Angry");
		RaiderF.LookAt(Player, true);
		pause(); pause(); Adv.FadeIn();

		Msg(3006003); // [???] That...belongs to us.
		Msg(3006004); // [Foreign Cave Raider] In this country, you cannot claim ownership just by finding a Relic.
		Msg(3006005); // [Foreign Cave Raider] I've heard that, in the end, ownership belongs to whoever secures the Relic.

		// Here, hide the protagonist and also display Foreign Cave Raider 2.
		Msg(3006006); // [Foreign Cave Raider] Leave here quietly, and all is well. Otherwise...

		RaiderF.PlayAnim(8);

		Msg(3006007); // [Foreign Cave Raider] I'll secure that Relic by force!

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// Sublevel loading
		SubLevelList.Empty();
		LoadEnemiesLevel("_S3006");
		Adv.LoadSubLevels(SubLevelList);
		Adv.WaitSubLevelLoading();

		Adv.WarpPlayer(n"EvPos_S300611");

		ShowBossWall(n"BossField_S3006");

		SetEvVal(EEventValue::SUB_CAVE_RAIDER, 2);

		// Update event state
		UpdateEvent();

		// Encyclopedia Foreign Cave Raider 1
		ReleaseCharacter(430, 0);

		// Player-attacking enemies disabled
		SetRaidEnable(false);
		// Mail Balloon save prohibited
		Adv.bNotSaveInEvent = true;

		Adv.PlayGameBgm(9); // generic battle

		// After this, transition to the battle with the mysterious Cave Raider group.
		// In a battle state, player control becomes possible.
		KillCount = 0;
		Adv.OnEndEvent();
	}
	//*************************************************************************
	//	Scenario control: confine to the map
	//
	//	If needed, seal the map so you cannot leave this area.
	//*************************************************************************
	//*************************************************************************
	//	MIA_3_006_20Battle with the cave raiding party ended
	//
	//	[Condition]: [Blue Whistle] (full-fledged) or higher -> can dive as far as the 2nd Layer
	//	[Location]: Abyss 1st Layer, *Undecided* (inner area at least 1/3 in from the entrance)
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: When the battle with the cave raiding party ends, this event occurs.
	//*************************************************************************
	void Sub300620_BattleEnd()
	{
		if(!IsAliveAndIdle()) return;

		Adv.StopBgm(1.5f);
		auto Ctrl = Adv.OnBeginEvent();

		UnloadEnemiesLevel("_S3006");

		// Character loading
		auto Player  = Ctrl.SpawnPlayer(true, -1.f);
		auto RaiderF = Ctrl.SpawnActor(430, "0430ExoticCaveRaider1", true, 1.f);
		RaiderF.PlayAnimNo = 2;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 12, n"EvCam_S300611_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, RaiderF);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Player.LookAt(RaiderF, true).PlayAnim(2, 0.f).Facial("Idle.Angry");
		RaiderF.LookAt(Player, true);
		Adv.Wait(2.f);
		Adv.PlayBgm(43); // For field 3
		pause(); pause(); Adv.FadeIn();

		Msg(3006008); // [Foreign Cave Raider] ...Tch! Just a kid!
		Msg(3006009); // [Foreign Cave Raider] No good... Let's give up on this Relic...

		// C003 ---------------------------------------------------------------
		// Adjustment and check #37
//		RaiderF.SetMove(2.5f).NoLook();
//		RaiderF.AlphaFadeSpeed = 0.3f;
//		Ctrl.ExecSeq(SeqOut(RaiderF));
		RaiderF.PlayAnim(10, bLoop:false);	//Exit walking
		Adv.Wait(2.f);
		RaiderF.Hide();

		Msg(3006010); // [Information] The Cave Raiders who attacked left a Relic behind and departed.

		// Popup: Relic to recover(4911)
		auto Pic2037 = Ctrl.SpawnPicture(2037, true).In();

		Player.PlayAnim(0).Facial("Idle.Normal");
		Player.NoLook();

		Msg(3006011); // [Information]{NAME}recovered a Relic.

		// Quest achieved: Relic Recovery Request
		Adv.QuestAchieved(59);
		// Add item: Relic to recover
		MIAStatus::PlayerAddItem(4911, 1, true);

		// Event background: black fill
		Adv.MsgClose();
		auto Pic1012 = Ctrl.SpawnPicture(1012, true).In();
		Adv.MuteEnvSound();
		Adv.Wait(2.f);

		Msg(9001027); // [Information]{NAME}returned to Belchero Orphanage.

		SetEvVal(EEventValue::SUB_CAVE_RAIDER, 3);

		// Update event state
		UpdateEvent();

		// Player-attacking enemies enabled
		SetRaidEnable(true);
		// Mail Balloon save allowed
		Adv.bNotSaveInEvent = false;

		// To Belchero Orphanage
		Adv.OnChangeMap(80);
	}

}; // class DeepEvent11
