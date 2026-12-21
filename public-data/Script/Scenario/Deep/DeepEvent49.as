//*****************************************************************************
//	Map49 5th Layer / Frontline Base interior
//
//	MIA_4_025 Character quest arc: Frontline Base 1
//	MIA_4_026 Character quest arc: Frontline Base 2
//*****************************************************************************
import Scenario.Deep.DeepEventBase;
import Core.ASBossFieldActor;

class DeepEvent49 : DeepEventBase
{
//*****************************************************************************
//	Common process
//*****************************************************************************
	//*************************************************************************
	//	variable
	//*************************************************************************
	// MIA_4_025_10Meeting with Bondrewd
	private		UASPreloadActor		TalkBondrewd;	// Bondrewd
	private		UASPreloadActor		TalkPrushka;	// Prushka
	private		UASPreloadActor		TalkMeinya;		// Meinya
	//*************************************************************************
	//	Setup at level start
	//*************************************************************************
	void OnLevelSetup(const int EvNo) override
	{
		if(false
			// MIA_4_025_10Meeting with Bondrewd
			|| Chr4025_IsActive(1)
			// MIA_4_025_20Talk to Prushka
			|| Chr4025_IsActive(3)
			// MIA_4_026_10Hand over Bondrewd's requested item
			|| Chr4025_IsActive(4)
			// MIA_4_026_30After the battle with Bondrewd ends
			|| Chr4025_IsActive(6)
		) {
			TalkBondrewd = Adv.PreloadTalkActor("0050Bondrewd", "EV", n"EvPos_C402510");
			TalkPrushka  = Adv.PreloadTalkActor("0230Prushka" , "EV", n"EvPos_C402520");
			TalkMeinya   = Adv.PreloadTalkActor("0410Meinya"  , "EV", n"EvPos_C402521");
		}
	}
	//*************************************************************************
	//	Loading complete at level start
	//*************************************************************************
	bool OnLevelLoaded(const int EvNo, const bool bIsLoadGame) override
	{
		// Minimap display control
		Adv.GI.SetMiniMapUnknown(PlayerIsSafeHouse());

		// Update event state
		UpdateEvent();

		return false;
	}
	//*************************************************************************
	//	Update event state
	//*************************************************************************
	void UpdateEvent() override
	{
		//---------------------------------------------------------------------
		//	Setup character for conversation
		//---------------------------------------------------------------------
		// MIA_4_025_10Meeting with Bondrewd
		if(Chr4025_IsActive(1)) Chr402510_TalkSetup();
		// Wait to leave Frontline Base
		else if(false
			// MIA_4_025_20Talk to Prushka
			|| Chr4025_IsActive(3)
			// MIA_4_026_10Hand over Bondrewd's requested item
			|| Chr4025_IsActive(4)
		) {
			Chr402520_TalkSetup();
		}
		else if(false
			// MIA_4_026_30After the battle with Bondrewd ends
			|| Chr4025_IsActive(6)
		) {
			Chr402630_TalkSetup();
		}

		Adv.StoreTalkActorShowFlag();

		Super::UpdateEvent();
	}
	//*************************************************************************
	//	Exclamation mark and collision settings
	//*************************************************************************
	void UpdateCautionAndCollision()
	{
		// Bondrewd's exclamation mark settings
		if(TalkBondrewd != nullptr)
		{
			TalkBondrewd.ShowCaution(EventStatus.GetCautionType(49,  50), false);

			// MIA_4_026_30Other than "After the battle with Bondrewd ends"
			EnableCollisionFromFindTag(n"EvOverlap_C402510", !Chr4025_IsActive(6));
		}
		// Prushka's exclamation mark settings
		if(TalkPrushka != nullptr)
		{
			TalkPrushka.ShowCaution(EventStatus.GetCautionType(49, 230));

			// MIA_4_025_20Talk to Prushka
			// Guide to Prushka's room
			EnableCollisionFromFindTag(n"EvOverlap_H004904", Chr4025_IsActive(3), EMIACautionEnum::Main);
		}

		// MIA_4_025_10Meeting with Bondrewd
		EnableCollisionFromFindTag(
			n"Travel4904", GetEvVal(EEventValue::CHR_FRONT_BASE) >= 3, bSetHidden:true
		);

		// Pass-through prevention collision
		bool bBlock = Chr4025_IsActive(1) || Chr4025_IsActive(3) || Chr4025_IsActive(4);
		EnableCollisionFromFindTag(
			n"Blocking_C402510", bBlock, bSetHidden:true
		);
	}
	//*************************************************************************
	//	Character conversation event
	//*************************************************************************
	bool CharaTalkEvent(const int EvNo, const int CharaID) override
	{
		// MIA_4_025_20Talk to Prushka
			 if(Chr4025_IsActive(3)) return Chr402520_TalkEvent(CharaID);
		// MIA_4_026_10Hand over Bondrewd's requested item
		else if(Chr4025_IsActive(4)) return Chr402610_TalkEvent(CharaID);
		// MIA_4_026_30After the battle with Bondrewd ends
		else if(Chr4025_IsActive(6)) return Chr402630_TalkEvent(CharaID);

		return false;
	}
	//*************************************************************************
	//	Overlap event
	//*************************************************************************
	bool OverlapEvent(const int EvNo, const int CallEvNo) override
	{
		if(CallEvNo == 402510)
		{
			// MIA_4_025_10Meeting with Bondrewd
			if(Chr4025_IsActive(1)) OnExecEvent(n"Chr402510_TalkBondrewd");
			// MIA_4_025_20Talk to Prushka
			else if(Chr4025_IsActive(3)) OnExecEvent(n"Chr402520_TalkBondrewd");
			// MIA_4_026_10Hand over Bondrewd's requested item
			else if(Chr4025_IsActive(4)) OnExecEvent(n"Chr402610_C001_Adv");
		}

		// Call parent function
		return Super::OverlapEvent(EvNo, CallEvNo);
	}
	//*************************************************************************
	//	End sequence play
	//*************************************************************************
	void OnEndSequence(const int EvNo, const int SeqNo) override
	{
		// MIA_4_026_10Hand over Bondrewd's requested item
			 if(SeqNo == 402610) OnExecEvent(n"Chr402610_BattleStart");
		// MIA_4_026_20Battle with Bondrewd ended
		else if(SeqNo == 402620) OnExecEvent(n"Chr402620_C006_Adv");
	}
	//*************************************************************************
	//	Enemy death in territory
	//*************************************************************************
	void OnEnemyDeathEvent(const int EvNo, const FName Tag, const int EnemyID) override
	{
		// MIA_4_026_20Battle with Bondrewd ended
		if(Tag == n"Chr402610") OnExecEvent(n"Chr402620_C001_Seq");
	}
//*****************************************************************************
//	MIA_4_025 Character quest arc: Frontline Base 1
//*****************************************************************************
	//*************************************************************************
	//	MIA_4_025_10Meeting with Bondrewd
	//
	//	[Condition]: [Black Whistle] (master) or above -> can dive to the 5th Layer
	//			:MIA_2_009_20After the battle with Tiare, not cleared
	//	[Location]: Abyss 5th Layer, Front Base (somewhere)
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: This event occurs when you talk to Bondrewd at the Front Base (Ido Front).
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Setup character for conversation
	//-------------------------------------------------------------------------
	void Chr402510_TalkSetup()
	{
		TalkBondrewd.Show();
		TalkPrushka.Hide();
		TalkMeinya.Hide();
	}
	//-------------------------------------------------------------------------
	//	Bondrewd conversation
	//-------------------------------------------------------------------------
	void Chr402510_TalkBondrewd()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player   = Ctrl.SpawnPlayer(false, -1.f, true);
		auto Bondrewd = Ctrl.SpawnActor( 50, "0050Bondrewd");
		auto Prushka  = Ctrl.SpawnActor(230, "0230Prushka",  false, -1.f);
		auto Meinya   = Ctrl.SpawnActor(410, "0410Meinya",   false, -1.f, false);
		Bondrewd.PlayAnimNo = 0;
		Prushka.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale(Front Base/outdoor)
		SetLightScaleToAllActor(Ctrl, false);

		// Create switcher
		Ctrl.CreateSwitcher(1, 14, n"EvCam_C402510_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Bondrewd);
		Ctrl.BindSwitcher(1, Prushka);
		Ctrl.BindSwitcher(1, Meinya);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		pause(); pause(); Adv.FadeIn();

		Msg(4025007); // [Sovereign of Dawn Bondrewd] You've done well to come. This is the Front Base (Ido Front)...
		Msg(4025008); // [Sovereign of Dawn Bondrewd] I welcome you,\n{NAME}.

		// C003 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Bondrewd));

		Adv.StopBgm();
		Bondrewd.SetPos(1.f);
		Player.PlayAnim(6, 0.3f).Facial("Idle.Sad");
		Ctrl.ExecSeq(SeqIn(Player, Bondrewd), SeqIn(Bondrewd, Player));

		Msg(4025009); // [Sovereign of Dawn Bondrewd] What are you surprised about? I know your name, at least.

		// C004 ---------------------------------------------------------------
		Adv.PlayBgm(37); // for the sub-eventBGM

		Player.PlayAnim(0).Facial("Idle.Normal");
		Adv.MsgClose();
		Bondrewd.PlayAnim(20, bLoop: false).WaitAnime().PlayAnim(7, 0.f);

		Msg(4025010); // [Sovereign of Dawn Bondrewd] I am Bondrewd.
		Msg(4025011); // [Sovereign of Dawn Bondrewd] Cave Raider of the Abyss. People call me the Sovereign of Dawn.

		// C006 ---------------------------------------------------------------
		Bondrewd.PlayAnim(0,0.6f);

		Msg(4025012); // [Sovereign of Dawn Bondrewd] So, what business brings you here?

		// C007 ---------------------------------------------------------------
		Adv.MsgClose();
		Player.PlayAnim(10, bLoop: false).Facial("Idle.Angry_Talk");
		Adv.Wait(3.f);
		Player.StopAnim(0.6f).Facial("Idle.Normal");

		// C008 ---------------------------------------------------------------
		Bondrewd.PlayAnim(6);

		Msg(4025013); // [Sovereign of Dawn Bondrewd] ...Oh? You are aiming for the bottom of the Abyss, you say.

		// C009 ---------------------------------------------------------------
		Bondrewd.PlayAnim(0,0.5f);

		Msg(4025014); // [Sovereign of Dawn Bondrewd] Indeed, to head toward a Last Dive, you will set out from here.
		Msg(4025015); // [The Sovereign of Dawn, Bondrewd] But for that, a White Whistle is required. Do you have one? From the look of it, only a Black Whistle...

		// C011 ---------------------------------------------------------------
		Bondrewd.PlayAnim(6);

		Msg(4025016); // [The Sovereign of Dawn, Bondrewd] Oh my. Why are you hanging something like a Red Whistle? Is there some particular attachment?

		// C012 ---------------------------------------------------------------
		Bondrewd.PlayAnim(0);

		Msg(4025017); // [Sovereign of Dawn Bondrewd] Either way, you cannot go any further without a White Whistle.

		// C013 ---------------------------------------------------------------
		Bondrewd.PlayAnim(13);

		Msg(4025018); // [The Sovereign of Dawn, Bondrewd] Please leave.

		// C014 ---------------------------------------------------------------
		// Protagonist exit, short
		Adv.MsgClose();
		Player.PlayAnim(14).Facial("Idle.Sad");
		Adv.Wait(2.f);

		// Settle quest: Aim for the Front Base
		Adv.QuestClear(52);

		Adv.BlackFadeOut(1.5f);

		// FootstepSE

		// C015 ---------------------------------------------------------------
		Adv.StopBgm();
		Player.Hide();
		Bondrewd.PlayAnim(0, 0.f).NoLook(true);
		Adv.Wait(2.f);
		pause(); pause(); Adv.FadeIn();
		Adv.Wait(2.f);

		Msg(4025019); // [Sovereign of Dawn Bondrewd] ...You were a rather unexpectedly young Cave Raider.

		// C016 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqIn(Prushka, Bondrewd), SeqLookAt(Bondrewd, Prushka));

		Msg(4025020); // [Prushka] Papa! Who was that?

		// C017 ---------------------------------------------------------------
		// Meinya crawls out of Prushka's hat.
		Ctrl.ExecSeq(SeqIn(Meinya, Prushka));

		Msg_(4025021); // [Meinya] Meyaaaa.

		// C018 ---------------------------------------------------------------
		Msg(4025022); // [Sovereign of Dawn Bondrewd] Oh, Prushka. Were you watching?
		Msg(4025023); // [Prushka] Wasn't that child just now about the same age as me?
		Msg(4025024); // [Sovereign of Dawn Bondrewd] Just a passerby Cave Raider. Now, let's return to the room.

		// C021 ---------------------------------------------------------------
		Prushka.PlayAnim(4, bLoop: false);

		Msg(4025025); // [Prushka] Okay.

		Adv.MsgClose();
		Adv.BlackFadeOut();

		SetEvVal(EEventValue::CHR_FRONT_BASE, 3);

		Adv.WarpPlayer(n"EvPlayer_C402510");

		// Encyclopedia Sovereign of Dawn Bondrewd
		ReleaseCharacter( 50, 0);

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.OnSaveAndEndEvent();

		EnableCollisionFromFindTag(n"Travel4904", true, bSetHidden:true);
	}
	//*************************************************************************
	//	Scenario control: display Prushka and Meinya
	//
	//	From this point in the timeline, at a fixed position somewhere in the Front Base (Prushka's room?),
	//	Display Prushka and Meinya. When you talk to Prushka,
	//	The next event occurs.
	//*************************************************************************
	//*************************************************************************
	//	MIA_4_025_20Talk to Prushka
	//
	//	[Condition]: [Black Whistle] (master) or above -> can dive to the 5th Layer
	//			:MIA_2_009_20After the battle with Tiare, not cleared
	//	[Location]: Abyss 5th Layer, Front Base (somewhere)
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: This event occurs when you talk to Prushka at the Front Base (Ido Front).
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Setup character for conversation
	//-------------------------------------------------------------------------
	void Chr402520_TalkSetup()
	{
		TalkBondrewd.Show();
		TalkPrushka.Show();
		TalkMeinya.Show();
		TalkMeinya.PlayAnim(1, 0.f); // Bouncing motion #1202
	}
	//-------------------------------------------------------------------------
	//	Conversation event
	//-------------------------------------------------------------------------
	bool Chr402520_TalkEvent(const int id)
	{
		// Prushka
			 if(id == 230) OnExecEvent(n"Chr402520_Adv");
		// Meinya
		else if(id == 410) OnExecEvent(n"Chr402520_TalkMeinya");
		else return false;

		return true;
	}
	//-------------------------------------------------------------------------
	//	ADV
	//-------------------------------------------------------------------------
	void Chr402520_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player   = Ctrl.SpawnPlayer(false, -1.f, true);
		auto Bondrewd = Ctrl.SpawnActor( 50, "0050Bondrewd", true,  1.f);
		auto Prushka  = Ctrl.SpawnActor(230, "0230Prushka",  false, 1.f);
		auto Meinya   = Ctrl.SpawnActor(410, "0410Meinya",   false, 1.f, false);
		auto PrushkaB = Ctrl.SpawnActor(231, "0230Prushka");
		Bondrewd.PlayAnimNo = 0;
		Prushka.PlayAnimNo = 3;
		PrushkaB.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale(Front Base/Indoors)
		SetLightScaleToAllActor(Ctrl, true);

		// Create switcher
		Ctrl.CreateSwitcher(1, 51, n"EvCam_C402520_C1");
		Ctrl.CreateSwitcher(2, 14, n"EvCam_C402510_C1");
		Ctrl.CreateSwitcher(3, 14, n"EvCam_C402510_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Prushka);
		Ctrl.BindSwitcher(1, Meinya);
		Ctrl.BindSwitcher(2, Bondrewd);
		Ctrl.BindSwitcher(1, PrushkaB);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Adv.PlayBgm(28); // Daily life 1
		pause(); pause(); Adv.FadeIn();

		Msg(4025029, 231); // [Prushka] Oh, you're the passerby Cave Raider.

		// C002 ---------------------------------------------------------------
		PrushkaB.PlayAnim(7);

		Msg(4025030, 231); // [Prushka] What's wrong? Did you come to see me?

		// C003 ---------------------------------------------------------------
		PrushkaB.PlayAnim(3);

		Msg(4025031, 231); // [Prushka] What, that's not it? Did you just happen to call out?

		// C002 ---------------------------------------------------------------
		// Protagonist nod performance.
		Adv.MsgClose();
		Ctrl.ExecSeq(SeqOut(PrushkaB));
		Ctrl.ExecSeq(SeqIn(Player, Prushka), SeqIn(Prushka, Player));
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C003 ---------------------------------------------------------------
		Prushka.PlayAnim(1).Facial("Idle.SmugFace");

		Msg(4025032); // [Prushka] Hmm, oh fine.

		// C004 ---------------------------------------------------------------
		Prushka.PlayAnim(5, bLoop: false);

		Msg(4025033); // [Prushka] I'm not interested in the likes of you either.

		// C005 ---------------------------------------------------------------
		Prushka.Facial("Idle.Normal");

		// Protagonist, a performance of saying something to Prushka.
		Adv.MsgClose();
		Player.PlayAnim(10, bLoop: false).Facial("Idle.Talk");
		Adv.Wait(3.f);
		Player.StopAnim().Facial("Idle.Normal");

		// C006 ---------------------------------------------------------------
		Prushka.StopAnim().PlayAnim(7);

		Msg(4025034); // [Prushka] ...{NAME}? Is that your name?
		Msg(4025035); // [Prushka] I'm Prushka. And...

		// C008 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqIn(Meinya, Player), SeqLookAt(Player, Meinya), SeqLookAt(Prushka, Meinya));
		Prushka.PlayAnim(0);

		Msg(4025036); // [Prushka] This one here is Meinya.

		Prushka.PlayAnim(1);
		Msg_(4025037); // [Meinya] Meyaaaa.

		// C010 ---------------------------------------------------------------
		Player.LookAt(Prushka);
		Prushka.LookAt(Player).PlayAnim(7);

		Msg(4025038); // [Prushka] Hey, you came from the surface, right? Tell me your story.

		// C011 ---------------------------------------------------------------
		Prushka.PlayAnim(0);

		// Here, the protagonist nods
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C012 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut();

		// C013 ---------------------------------------------------------------
		Player.PlayAnim(0, 0.f);
		Adv.TimeElapsed();
		Prushka.PlayAnim(15);

		Msg(4025039); // [Prushka] ...I see. You're aiming for the bottom of the Abyss together with your friends.

		// C014 ---------------------------------------------------------------
		Prushka.PlayAnim(0);

		// Protagonist nod performance.
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C015 ---------------------------------------------------------------
		Prushka.PlayAnim(2);

		Msg(4025040); // [Prushka] Must be nice, having friends... I don't have friends like that.

		// C016 ---------------------------------------------------------------
		// Acting of pointing at Meinya instead.
		Adv.MsgClose();
		Player.LookAt(Meinya).PlayAnim(16, bLoop: false).Facial("Idle.Happy").WaitAnime();

		// C017 ---------------------------------------------------------------
		Player.Facial("Idle.Normal");
		Prushka.PlayAnim(0).LookAt(Meinya).Facial("Idle.Surprise_One");

		Msg(4025041); // [Prushka] Huh, Meinya?

		// C018 ---------------------------------------------------------------
		Prushka.PlayAnim(12).Facial("Idle.Normal");

		Msg_(4025042); // [Meinya] Meyaaaa.

		// C019 ---------------------------------------------------------------
		Player.LookAt(Prushka);
		Prushka.PlayAnim(5, bLoop: false).LookAt(Player).Facial("Idle.Happy");

		Msg(4025043); // [Prushka] Meinya is Meinya. A friend, but a little different, right?

		// C020 ---------------------------------------------------------------
		Prushka.PlayAnim(1).Facial("Idle.SmugFace");

		Msg(4025044); // [Prushka] And... I'm on good terms with Gueira too.

		// C021 ---------------------------------------------------------------
		Prushka.PlayAnim(15).Facial("Idle.Normal").NoLook();

		Msg(4025045); // [Prushka] But that one is Papa's subordinate, so they're not really a friend.

		// C022 ---------------------------------------------------------------
		Prushka.PlayAnim(1).LookAt(Player);

		Msg(4025046); // [Prushka] ...Hey, you. If you find the friend you're looking for, will you introduce them to me too?

		// C023 ---------------------------------------------------------------
		// Protagonist nod performance.
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C024 ---------------------------------------------------------------
		Prushka.PlayAnim(4, bLoop: false).Facial("Idle.Happy");

		Msg(4025047); // [Prushka] Got it. Then I'll ask Papa about you!

		// C025 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut(1.f);

		Adv.WarpPlayer(n"EvOverlap_C402510");

		// Character brightness scale(Front Base/outdoor)
		SetLightScaleToAllActor(Ctrl, false);

		// C026 ---------------------------------------------------------------
		Prushka.SetPos(-1.f);
		Ctrl.BindSwitcher(2, Prushka);
		Ctrl.SwitchCamera(2, false);

		Prushka.LookAt(Bondrewd).StopAnim(0.f).PlayAnim(0).Facial("Idle.Normal");
		Bondrewd.LookAt(Prushka, true);
//		Adv.TimeElapsed();
		Adv.Wait(2.f);
		Adv.FadeIn(1.5f);
		
		Bondrewd.PlayAnim(6,0.8f);

		Msg(4025048); // [Sovereign of Dawn Bondrewd] ...Oh dear, so there were circumstances like that.

		// C027 ---------------------------------------------------------------
		Prushka.PlayAnim(4, bLoop: false);
		Bondrewd.PlayAnim(0,0.8f);

		Msg(4025049); // [Prushka] Yeah. This one's trying pretty hard. So help them out, Papa.
		Msg(4025050); // [Sovereign of Dawn Bondrewd] Helping you search for your friend and aim for the bottom of the Abyss, correct?
		Msg(4025051); // [Prushka] Is it no good, Papa?

		// C030 ---------------------------------------------------------------
		Bondrewd.PlayAnim(4, bLoop: false);

		Msg(4025052); // [Sovereign of Dawn Bondrewd] How could I refuse? If it's your request, Papa will grant it properly.

		// C031 ---------------------------------------------------------------
		Prushka.StopAnim().PlayAnim(2).Facial("Idle.Happy");

		Msg(4025053); // [Prushka] Really? Thanks, Papa!

		// C032 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut();

		// C033 ---------------------------------------------------------------
		Ctrl.BindSwitcher(3, Player);
		Ctrl.BindSwitcher(3, Bondrewd);
		Ctrl.SwitchCamera(3, false);
		Adv.PlayBgm(31); // Heroic
		Player.LookAt(Bondrewd, true);
		Bondrewd.LookAt(Player, true).StopAnim(0.f).PlayAnim(0, 0.f);
		Adv.TimeElapsed();

		Msg(4025054); // [Sovereign of Dawn Bondrewd] It is a request from a cute girl. I shall cooperate with you.

		// C034 ---------------------------------------------------------------
		Bondrewd.PlayAnim(20, bLoop: false).WaitAnime().PlayAnim(7, 0.f);

		Msg(4025055); // [Sovereign of Dawn Bondrewd] However, I must first gauge your abilities.

		// C035 ---------------------------------------------------------------
		Bondrewd.PlayAnim(0, 0.6f);

		Msg(4025056); // [Sovereign of Dawn Bondrewd] Could you gather what I specify and bring it to me?

		// C036 ---------------------------------------------------------------
		// Protagonist nods.
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();
		Adv.Wait(1.f);

		// Accept quest: Bondrewd's Request
		Adv.QuestOrders(104);

		// C037 ---------------------------------------------------------------
		Msg(4025057); // [Sovereign of Dawn Bondrewd] Once you have gathered everything, please come see me again.

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// Encyclopedia Prushka
		ReleaseCharacter(230, 0);
		// Encyclopedia Meinya
		ReleaseCharacter(410, 0);

		SetEvVal(EEventValue::CHR_FRONT_BASE, 4);

		// Minimap display control
		Adv.GI.SetMiniMapUnknown(PlayerIsSafeHouse());

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.OnSaveAndEndEvent();
	}
	//-------------------------------------------------------------------------
	//	Bondrewd conversation
	//-------------------------------------------------------------------------
	void Chr402520_TalkBondrewd()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Bondrewd = Ctrl.SpawnActor(50, "0050Bondrewd");
		Bondrewd.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale(Front Base/outdoor)
		SetLightScaleToAllActor(Ctrl, false);

		// Create switcher
		Ctrl.CreateSwitcher(1, 14, n"EvCam_C402510_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Bondrewd);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		pause(); pause(); Adv.FadeIn();

		Msg(4025026); // [The Sovereign of Dawn, Bondrewd] You require a White Whistle to proceed beyond this point.

		Bondrewd.PlayAnim(13);

		Msg(4025027); // [The Sovereign of Dawn, Bondrewd] Please leave.

		Adv.MsgClose();
		Adv.BlackFadeOut();

		Adv.WarpPlayer(n"EvPlayer_C402510");

		// Update event state
		UpdateEvent();

		Adv.OnEndEvent();
	}
	//-------------------------------------------------------------------------
	//	Meinya conversation
	//-------------------------------------------------------------------------
	void Chr402520_TalkMeinya()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Meinya = Ctrl.SpawnActor(410, "0410Meinya");
		Meinya.PlayAnimNo = 2; // Look-up motion #1202

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale(Front Base/Indoors)
		SetLightScaleToAllActor(Ctrl, true);

		// Create switcher
		Ctrl.CreateSwitcher(1, 70, n"EvCam_C402521_C1");

		Ctrl.BindSwitcher(1, Meinya);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		pause(); pause(); Adv.FadeIn();

		Msg_(4025028); // [Meinya] Meyaaaa.

		Adv.OnEndEvent();
	}
//*****************************************************************************
//	MIA_4_026 Character quest arc: Frontline Base 2
//*****************************************************************************
	//*************************************************************************
	//	MIA_4_026_10Hand over Bondrewd's requested item
	//
	//	[Condition]: [Black Whistle] (master) or above -> can dive to the 5th Layer
	//			:MIA_2_009_20After the battle with Tiare, not cleared
	//	[Location]: Abyss 5th Layer, Front Base (somewhere)
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: While possessing all items requested by Bondrewd,
	//	 This event occurs when you talk to Bondrewd at the Front Base.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Character conversation event
	//-------------------------------------------------------------------------
	bool Chr402610_TalkEvent(const int id)
	{
		// Prushka
			 if(id == 230) OnExecEvent(n"Chr402610_TalkPrushka");
		// Meinya
		else if(id == 410) OnExecEvent(n"Chr402610_TalkMeinya");
		else return false;

		return true;
	}
	//-------------------------------------------------------------------------
	//	C001~(ADV)
	//-------------------------------------------------------------------------
	void Chr402610_C001_Adv()
	{
		// Have not gathered the collectibles
		if(!Adv.CanClearQuest(104))
		{
			Chr402610_TalkBondrewd();
			return;
		}

		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player   = Ctrl.SpawnPlayer(true, -1.f, true);
		auto Bondrewd = Ctrl.SpawnActor(50, "0050Bondrewd", true, 1.f);
		Bondrewd.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale(Front Base/outdoor)
		SetLightScaleToAllActor(Ctrl, false);

		// Create switcher
		Ctrl.CreateSwitcher(1, 14, n"EvCam_C402510_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Bondrewd);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Player.LookAt(Bondrewd, true);
		Bondrewd.LookAt(Player, true);
		pause(); pause(); Adv.FadeIn();
		Bondrewd.PlayAnim(6);

		Msg(4026001); // [Sovereign of Dawn Bondrewd] Oh my. You gathered them faster than I thought.

		// Settle quest: Bondrewd's Request
		Adv.QuestClear(104);

		// C002 ---------------------------------------------------------------
		Adv.PlayBgm(31); // Heroic

		Bondrewd.PlayAnim(0);

		Msg(4026002); // [The Sovereign of Dawn, Bondrewd] You seem to have considerable skill. May I look into you a little more?

		// C003 ---------------------------------------------------------------
		// Protagonist nods here.
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C004 ---------------------------------------------------------------
		Bondrewd.PlayAnim(20, bLoop: false).WaitAnime().PlayAnim(7, 0.f);

		Msg(4026003); // [Sovereign of Dawn Bondrewd] What an honest, good child. Well then...

		// Here, fade to black and switch to the 3D field staging.
		Adv.OnEndEvent(true, true);

		// C006~(Play sequence)
		Chr402610_C006_Seq();
	}
	//-------------------------------------------------------------------------
	//	C006~(Play sequence)
	//-------------------------------------------------------------------------
	void Chr402610_C006_Seq()
	{
/*
		Msg(4026004); // [Sovereign of Dawn Bondrewd] Show me your strength.
		Msg(4026005); // [Sovereign of Dawn Bondrewd] I don't mind if you go all out. Do you understand?
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklogs(4026004, 4026005);

		Adv.SequenceSetup();
		Adv.DirectPlaySequence("SEQ_MIA_4_026_10", 402610);

		// After sequence play Chr402610_BattleStart to
	}
	//-------------------------------------------------------------------------
	//	Battle start
	//-------------------------------------------------------------------------
	void Chr402610_BattleStart()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Mail Balloon save prohibited
		Adv.bNotSaveInEvent = true;

		Adv.ReplayGameBgm(40); // VS Sovereign of Dawn Bondrewd

		Adv.RemoveCaution(402610);

		// Hide Bondrewd for the event
		TalkBondrewd.Hide();
		Adv.StoreTalkActorShowFlag();

		// Sublevel loading
		SubLevelList.Empty();
		LoadEnemiesLevel("_C402610");
		Adv.LoadSubLevels(SubLevelList);
		Adv.WaitSubLevelLoading();

		SetEvVal(EEventValue::CHR_FRONT_BASE, 5);

		// Pass-through prevention collision
		EnableCollisionFromFindTag(n"Blocking_C402510", false, bSetHidden:true);

		Adv.WarpPlayer(n"EvPlayer_C402610");

		ShowBossWall(n"BossField_C402610");

		Adv.OnEndEvent();
	}
	//-------------------------------------------------------------------------
	//	Bondrewd conversation(Situation where the requested items have not been collected)
	//-------------------------------------------------------------------------
	void Chr402610_TalkBondrewd()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Bondrewd = Ctrl.SpawnActor(50, "0050Bondrewd");
		Bondrewd.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale(Front Base/outdoor)
		SetLightScaleToAllActor(Ctrl, false);

		// Create switcher
		Ctrl.CreateSwitcher(1, 14, n"EvCam_C402510_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Bondrewd);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		pause(); pause(); Adv.FadeIn();

		Msg(4025058); // [Sovereign of Dawn Bondrewd] To cooperate with you, I first want to know your ability.
		Msg(4025059); // [Sovereign of Dawn Bondrewd] Once you have gathered what I designated, please come see me again.

		Adv.MsgClose();
		Adv.BlackFadeOut();

		Adv.WarpPlayer(n"EvOverlap_C402510");

		// Update event state
		UpdateEvent();

		Adv.OnEndEvent();
	}
	//-------------------------------------------------------------------------
	//	Prushka conversation
	//-------------------------------------------------------------------------
	void Chr402610_TalkPrushka()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Prushka  = Ctrl.SpawnActor(230, "0230Prushka");
		Prushka.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale(Front Base/Indoors)
		SetLightScaleToAllActor(Ctrl, true);

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam_C402520_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Prushka);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		pause(); pause(); Adv.FadeIn();

		Msg(4025060); // [Prushka] I hope your friend gets found soon.
		Msg(4025061); // [Prushka] Someday, if I make a friend too, I'll introduce them to you.

		Adv.OnEndEvent();
	}
	//-------------------------------------------------------------------------
	//	Meinya conversation
	//-------------------------------------------------------------------------
	void Chr402610_TalkMeinya()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Meinya = Ctrl.SpawnActor(410, "0410Meinya");
		Meinya.PlayAnimNo = 2; // Look-up motion #1202

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale(Front Base/Indoors)
		SetLightScaleToAllActor(Ctrl, true);

		// Create switcher
		Ctrl.CreateSwitcher(1, 70, n"EvCam_C402521_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Meinya);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		pause(); pause(); Adv.FadeIn();

		Msg_(4025062); // [Meinya] Meyaaaa.

		Adv.OnEndEvent();
	}
	//*************************************************************************
	//	Scenario control: confine to the map
	//
	//	If needed, seal the map so you cannot leave this area.
	//*************************************************************************
	//*************************************************************************
	//	MIA_4_026_20Battle with Bondrewd ended
	//
	//	[Condition]: [Black Whistle] (master) or above -> can dive to the 5th Layer
	//	AND
	//	The following quests are not cleared
	//	·DeepArc main <<MIA_2_009_20" "After the battle with Tiare"
	//
	//	[Location]: Abyss 5th Layer, Front Base (somewhere)
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: When the battle with Bondrewd ends, this event occurs.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	C001~(Play sequence)
	//-------------------------------------------------------------------------
	void Chr402620_C001_Seq()
	{
		if(!IsAliveAndIdle()) return;

		Adv.SequenceSetup(FadeOutSpeed: 0.25f);

		UnloadEnemiesLevel("_C402610");
/*
		Msg(4026006); // [Sovereign of Dawn Bondrewd] ...Splendid.
		Msg(4026007); // [Sovereign of Dawn Bondrewd] I say you more than pass with the power you possess.
		Msg(4026008); // [The Sovereign of Dawn, Bondrewd] How about it? Won't you join my cave raiding squad, the Umbra Hands?
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklogs(4026006, 4026008);

		Adv.DirectPlaySequence("SEQ_MIA_4_026_20", 402620);

		// After sequence play Chr402620_C006_Adv to
	}
	//-------------------------------------------------------------------------
	//	C006~(ADV)
	//-------------------------------------------------------------------------
	void Chr402620_C006_Adv()
	{
		Adv.StopBgm(1.5f);
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player   = Ctrl.SpawnPlayer(true, -1.f);
		auto Bondrewd = Ctrl.SpawnActor( 50, "0050Bondrewd", true, 1.f);
		auto Prushka  = Ctrl.SpawnActor(230, "0230Prushka",  true, 0.f);
		Bondrewd.PlayAnimNo = 0;
		Prushka.PlayAnimNo = 2;

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale(Front Base/outdoor)
//		SetLightScaleToAllActor(Ctrl, false);
		// Darken the player's face because it is blown out white
		Player.SetLightScale(0.2f);
		Bondrewd.SetLightScale(0.2f);
		// Prushka brightness fix(#509)
		Prushka.SetLightScale(0.1f);

		// Create switcher
		Ctrl.CreateSwitcher(1, 14, n"EvCam_C402510_C1");
		Ctrl.CreateSwitcher(2, 10, n"EvCam_C402510_C2");	//For Prushka


		// assignment from camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Bondrewd);
		Ctrl.BindSwitcher(2, Prushka);

		// C006 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);

		Player.LookAt(Bondrewd, true).PlayAnim(2, 0.f);
		Bondrewd.LookAt(Player, true);
		Prushka.Facial("Idle.Sad");
		pause(); pause(); Adv.FadeIn();

		Msg(4026009); // [Sovereign of Dawn Bondrewd] There's no need to worry. I'll properly help you search for your friend as well.

		// C007 ---------------------------------------------------------------
		Bondrewd.PlayAnim(20, bLoop: false).WaitAnime().PlayAnim(7, 0.f);

		Msg(4026010); // [Sovereign of Dawn Bondrewd] And eventually, you too can become me and aim for the bottom of the Abyss.

		// C008 ---------------------------------------------------------------
		// Protagonist left-right head-shake performance.
		Adv.MsgClose();
		Player.PlayAnim(0).PlayAnim(5, bLoop: false).WaitAnime();

		// C009 ---------------------------------------------------------------
		Bondrewd.PlayAnim(0,1.f);

		Msg(4026011); // [Sovereign of Dawn Bondrewd] Are you going to decline?

		// C010 ---------------------------------------------------------------
		Bondrewd.PlayAnim(6);

		Msg(4026012); // [Sovereign of Dawn Bondrewd] Oh dear, this is troubling. I want to grant Prushka's wish.

		// C011 ---------------------------------------------------------------
		Adv.PlayBgm(32); // Mysterious

		Player.LookAtCamera();
		Bondrewd.LookAtCamera();

		Msg(4026013); // [Prushka] Papa!

		// C012 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2);
		Bondrewd.PlayAnim(0, 0.f);

		Msg(4026014); // [Prushka] What were you doing? I don't want you fighting with this one, Papa.

		// C013 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);
		Prushka.Facial("Idle.Angry");

		Msg(4026015); // [Sovereign of Dawn Bondrewd] This isn't a fight. I'm helping this person.

		// C014 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2);

		Prushka.PlayAnim(0);

		Msg(4026016); // [Prushka] But this one seems to dislike it.

		// C015 ---------------------------------------------------------------
		Prushka.Facial("Idle.Normal");

		Msg(4026017); // [Prushka] ...Hey, maybe you didn't need Papa's help?

		// C016 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);

		// Protagonist nods.
		Adv.MsgHide();
		Player.PlayAnim(4, bLoop: false).WaitAnime();
		Adv.Wait(1.f);

		// C017 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2);

		Msg(4026018); // [Prushka] I see... A lot of Cave Raiders want to do things by their own strength alone, huh.

		// C018 ---------------------------------------------------------------
		Prushka.PlayAnim(2).Facial("Idle.Sad");

		Msg(4026019); // [Prushka] ...Hey, Papa. I went and asked you for help, but it seems the help wasn't needed.

		// C019 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);

		Msg(4026020); // [Sovereign of Dawn Bondrewd] So it seems.

		// C020 ---------------------------------------------------------------
		Adv.StopBgm();
		Ctrl.SwitchCamera(2);

		Prushka.PlayAnim(3).Facial("Idle.Sad");

		Msg(4026021); // [Prushka] I'm sorry, Papa.

		// C021 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);

		Prushka.PlayAnim(0);
		Bondrewd.PlayAnim(20, bLoop: false).WaitAnime().PlayAnim(7, 0.f);

		Msg(4026022); // [The Sovereign of Dawn, Bondrewd] It's all right, Prushka. I'm impressed by your kindness in wanting to help others.

		// C022 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2);

		Prushka.PlayAnim(1).Facial("Idle.Happy"); //Adjustment and check #507

		Msg(4026023); // [Prushka] Awh, thanks!

		// C023 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut();

		// C024 ---------------------------------------------------------------
		Adv.PlayBgm(31); // Heroic
		Ctrl.SwitchCamera(1 , false);

		Player.Hide();
		Bondrewd.SetPos(0.f).PlayAnim(0, 0.f);
		pause(); pause(); Adv.FadeIn();

		Msg(4026024); // [Sovereign of Dawn Bondrewd] Then please continue cave raiding by your own strength from here on.
		Msg(4026025); // [Sovereign of Dawn Bondrewd] If you think you have reached your limit, please come to me without hesitation.

		// C026 ---------------------------------------------------------------
		Bondrewd.PlayAnim(20, bLoop: false).WaitAnime().PlayAnim(7, 0.f);

		Msg(4026026); // [Sovereign of Dawn Bondrewd] Welcome. Let us step into the next 2000 years and witness the dawn together.

		// C027 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut();

		// "Front Base" cleared, but generic conversation remains
		SetEvVal(EEventValue::CHR_FRONT_BASE, 6);

		// Update event state
		UpdateEvent();

		Adv.WarpPlayer(n"EvOverlap_C402510");

		// Mail Balloon save allowed
		Adv.bNotSaveInEvent = false;

		// Player control becomes available here, and the series of quests is completed.
		Adv.PlayGameBgm(GetMapBgm());
		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	Game control: this quest's reward
	//
	//	Currently, no particular reward is set for this quest, so
	//	Depending on the cave raiding evaluation, things like a skill-up, or Bondrewd becoming your master,
	//	I'd like to add some kind of gameplay effect.
	//*************************************************************************
	//*************************************************************************
	//	MIA_4_026_30After the battle with Bondrewd ends
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Setup character for conversation
	//-------------------------------------------------------------------------
	void Chr402630_TalkSetup()
	{
		TalkBondrewd.Teleport(n"EvPos_C402630").Show();
		TalkPrushka.Show();
		TalkMeinya.Show();
		TalkMeinya.PlayAnim(1, 0.f); // Bouncing motion #1202
	}
	//-------------------------------------------------------------------------
	//	Character conversation event
	//-------------------------------------------------------------------------
	bool Chr402630_TalkEvent(const int id)
	{
		// Bondrewd
			 if(id ==  50) OnExecEvent(n"Chr402630_TalkBondrewd");
		// Prushka
		else if(id == 230) OnExecEvent(n"Chr402610_TalkPrushka");
		// Meinya
		else if(id == 410) OnExecEvent(n"Chr402610_TalkMeinya");
		else return false;

		return true;
	}
	//-------------------------------------------------------------------------
	//	Bondrewd conversation
	//-------------------------------------------------------------------------
	void Chr402630_TalkBondrewd()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Bondrewd = Ctrl.SpawnActor(50, "0050Bondrewd");
		Bondrewd.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale(Front Base/outdoor)
		SetLightScaleToAllActor(Ctrl, false);

		// Create switcher
		Ctrl.CreateSwitcher(1, 14, n"EvCam_C402630_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Bondrewd);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Bondrewd.NoLook(true);
		pause(); pause(); Adv.FadeIn();

// cut(SC #461)
//		Msg(4026027); // [The Sovereign of Dawn, Bondrewd] You require a White Whistle to proceed beyond this point.

		Msg(4026028); // [The Sovereign of Dawn, Bondrewd] If you think you cannot obtain a White Whistle by your own power alone, please come to me without hesitation.

		// C003 ---------------------------------------------------------------
		Bondrewd.PlayAnim(20, bLoop: false).WaitAnime().PlayAnim(7, 0.f);

		Msg(4026029); // [Sovereign of Dawn Bondrewd] Welcome. Let us step into the next 2000 years and witness the dawn together.

		Adv.MsgClose();
		Adv.BlackFadeOut();

		Adv.OnEndEvent();
	}
	//*************************************************************************
	//	Character brightness scale(For Front Base)
	//*************************************************************************
	private void SetLightScaleToAllActor(UASEventController Ctrl, const bool bIsRoom)
	{
		Ctrl.SetLightScaleToAllActor(bIsRoom ? 0.1f : 0.3f);
	}

}; // class DeepEvent49
