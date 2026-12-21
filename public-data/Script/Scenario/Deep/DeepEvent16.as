//*****************************************************************************
//	Map16 2nd Layer / Seeker Camp interior
//
//	MIA_3_009 Subquest arc: Trap of the Abyss 1
//	MIA_3_011 Subquest arc: Trap of the Abyss 3
//	MIA_4_021 Character Quest arc: Seeker Camp 3
//	MIA_4_022 Character Quest arc: Seeker Camp 4
//	MIA_4_022 Character Quest arc: Seeker Camp 5
//	MIA_4_024 Character Quest arc: Seeker Camp 6
//	MIA_4_031 Character Quest arc: Laffi 2
//	MIA_4_032 Character quest arc: Laffi 3
//	MIA_4_039 Character quest arc: To Ozen
//*****************************************************************************
import Scenario.Deep.DeepEvent16_Com;

class DeepEvent16 : DeepEvent16_COMMON
{
//*****************************************************************************
//	Common process
//*****************************************************************************
	//*************************************************************************
	//	Loading complete at level start
	//*************************************************************************
	bool OnLevelLoaded(const int EvNo, const bool bIsLoadGame) override
	{
		// HUDhide
		Adv.PC.SetHUDControl(false);

		// Close the Curse-Repelling Vessel
		Adv.RemoteEvent(n"OnCloseBasket");

		// MIA_4_021_10Face-to-face with Ozen
		if(Adv.HasOrderQuest(133))
		{
			OnExecEvent(n"Chr402110_Quest");
			return true;
		}
		// MIA_4_031_20Letter contents
		else if(Chr4031_IsActive(1))
		{
			Chr403120_Adv();
			return true;
		}
		// MIA_4_032_20Delivery complete
		else if(Chr4032_IsActive(1))
		{
			Chr403220_Adv();
			return true;
		}

		// Update event state
		UpdateEvent();

		// When starting from the destination selection
		if(!bIsLoadGame || GetEvFlag(EEventFlag::IS_SELECT_DESTINATION))
		{
			Adv.PlayGameBgm(GetMapBgm());
			Adv.TravelEvent(0);
			return true;
		}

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
		if(false
			// MIA_4_022_20"On the way to the flower field with Marulk"
			|| Chr4022_IsActive(1)
			// MIA_4_023_10Find the flower field
			|| Chr4022_IsActive(2)
		) {
			// Marulk, Ozen absent
			Chr402220_TalkSetup();
		}
		// MIA_3_009_10Accept a search request for a Moon Whistle Cave Raider
		// MIA_3_011_10Give the letter to Marulk
		// MIA_4_022_10Go look for antidote herbs with Marulk
		// MIA_4_021_10Face-to-face with Ozen
		// MIA_4_022_10Go look for antidote herbs with Marulk
		// MIA_4_023_20Battle with the primeval creature in the flower field ended
		// MIA_4_024_10"All-out battle with Ozen"(M16)
		// MIA_4_024_20Lost the battle against serious Ozen
		// MIA_4_024_30Victory against serious Ozen
		else
		{
			// Setup character for conversation
			Common_TalkSetup();
		}

		Adv.StoreTalkActorShowFlag();

		Super::UpdateEvent();
	}
	//*************************************************************************
	//	Exclamation mark and collision settings
	//*************************************************************************
	void UpdateCautionAndCollision()
	{
		// Ozen's exclamation mark settings
		TalkOzen  .ShowCaution(EventStatus.GetCautionType(16,  40));
		// Marulk's exclamation mark settings
		TalkMarulk.ShowCaution(EventStatus.GetCautionType(16, 180));

		// MIA_4_021_10Movement outside is forbidden during "Meeting with Ozen"
		Adv.bMapChangeBlocked = Chr4021_IsActive(0);
	}
	//*************************************************************************
	//	Character conversation event
	//*************************************************************************
	bool CharaTalkEvent(const int EvNo, const int CharaID) override
	{
		// --- Report
		// MIA_4_031_21After the letter contents
			 if(Chr4031_IsActive(2, CharaID)) return Chr403121_TalkEvent(CharaID);
		// MIA_4_032_21After delivery complete
			 if(Chr4032_IsActive(2, CharaID)) OnExecEvent(n"Chr403221_Talk");
		// MIA_3_011_10Has not seen "Give the letter to Marulk"
		else if(Sub3009_IsActive(3, CharaID)) OnExecEvent(n"Sub301110_TalkMarulk");
		// MIA_4_039_20Face-to-face with Ozen together with Jiruo
		else if(Chr4039_IsActive(1, CharaID)) OnExecEvent(n"Chr403920_TalkOzen");
		// --- Accept
		// MIA_3_009_10Accept a search request for a Moon Whistle Cave Raider
		else if(Sub3009_IsActive(0, CharaID)) OnExecEvent(n"Sub300910_TalkMarulk");
		// MIA_4_022_10Go look for antidote herbs with Marulk
		else if(Chr4022_IsActive(0, CharaID)) OnExecEvent(n"Chr402210_TalkMarulk");
		// MIA_4_024_10"All-out battle with Ozen"(M16)
		else if(Chr4024_IsActive(0, CharaID)) OnExecEvent(n"Chr402410_TalkOzen");
		// MIA_4_024_20Lost the battle against serious Ozen
		else if(Chr4024_IsActive(2, 40)) return Chr402420_TalkEvent(CharaID);
		// MIA_4_024_30Victory against serious Ozen
		else if(IsEvCleared(EEventValue::CHR_MONITORING_BASE_6))
		{
			return Chr402430_TalkEvent(CharaID);
		}
		// --- small talk
		// MIA_4_021_10Face-to-face with Ozen
		else if(Chr4021_IsActive(0, CharaID)) OnExecEvent(n"Chr402110_TalkOzen");
		else return Common_TalkEvent(CharaID);

		return true;
	}
	//*************************************************************************
	//	Map transition event
	//*************************************************************************
	bool TravelEvent(const int EvNo, const int MapNo, const FString& Overlaped) override
	{
		if(MapNo == 1500)
		{
			// MIA_4_031_21After the letter contents
			if(Chr4031_IsActive(2))
			{
				// "Laffi 2" cleared
				EvCleared(EEventValue::CHR_LAFFY_2);
				EventStatus.EventCleared(110, true);
			}
			// MIA_4_032_21After delivery complete
			else if(Chr4032_IsActive(2))
			{
				// "Laffi 3" cleared
				EvCleared(EEventValue::CHR_LAFFY_3);
				EventStatus.EventCleared(110, true);
			}
		}

		return false;
	}
//*****************************************************************************
//	MIA_3_009 Subquest arc: Trap of the Abyss 1
//*****************************************************************************
	//*************************************************************************
	//	MIA_3_009_10Accept a search request for a Moon Whistle Cave Raider
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//			:MIA_4_023Seeker Camp 5 cleared
	//	[Location]: Seeker Camp, indoors (where Marulk is)
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: If you talk to Marulk at Seeker Camp, this event occurs.
	//*************************************************************************
	void Sub300910_TalkMarulk()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player  = Ctrl.SpawnPlayer(false, -1.f);
		auto Marulk  = Ctrl.SpawnActor(180, "0180Marulk");
		auto MarulkB = Ctrl.SpawnActor(181, "0180Marulk", false, 1.f);
		Marulk.PlayAnimNo = 0;
		MarulkB.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam11_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Marulk);
		Ctrl.BindSwitcher(1, MarulkB);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Marulk.LookAtCamera();
		MarulkB.LookAt(Player);
		Adv.Wait(0.5f);
		pause(); pause(); Adv.FadeIn();

		Msg(3009001); // [Marulk] A Moon Whistle Cave Raider who went down to the 3rd Layer a while ago still hasn't returned.

		// C002 ---------------------------------------------------------------
		Marulk.PlayAnim(15).Facial("Idle.Painful").NoLook();

		Msg(3009002); // [Marulk] According to the cave raiding plan, it is already long past the time they should have returned...

		// C003 ---------------------------------------------------------------
		Marulk.PlayAnim(0).Facial("Idle.Normal").LookAtCamera();

		Msg(3009003); // [Marulk] There's a high chance they got lost, so I want to confirm that person's safety.

		// C004 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Marulk));
		Ctrl.ExecSeq(SeqIn(Player, MarulkB), SeqIn(MarulkB, Player));

		Msg(3009004, 181); // [Marulk] If you happen to descend to the 3rd Layer, could you search a little?

		// C005 ---------------------------------------------------------------
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();
		MarulkB.PlayAnim(1).Facial("Idle.Happy");

		Msg(3009005, 181); // [Marulk] That helps. Please look after me.

		// C006 ---------------------------------------------------------------
		MarulkB.PlayAnim(0).Facial("Idle.Normal");

		Msg(3009006, 181); // [Marulk] If possible, I wish I could go search myself...

		// C007 ---------------------------------------------------------------
		MarulkB.Facial("Idle.Sad");

		Msg(3009007, 181); // [Marulk] I'm still a Blue Whistle, and I don't have the skill to descend to the 3rd Layer.

		// Accept quest: Search Request
		Adv.QuestOrders(60);

		Adv.MsgClose();
		Adv.BlackFadeOut();

		SetEvVal(EEventValue::SUB_ABYSSAL_TRAP, 1);

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.OnSaveAndEndEvent();
	}
//*****************************************************************************
//	MIA_3_011 Subquest arc: Trap of the Abyss 3
//*****************************************************************************
	//*************************************************************************
	//	MIA_3_011_10Give the letter to Marulk
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//			:MIA_3_010"Trap of the Abyss 2" already cleared
	//	[Location]: Seeker Camp, indoors (where Marulk is)
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: If you talk to Marulk at Seeker Camp, this event occurs.
	//*************************************************************************
	void Sub301110_TalkMarulk()
	{
		Adv.StopBgm(1.5f);
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player  = Ctrl.SpawnPlayer(false, -1.f);
		auto Marulk  = Ctrl.SpawnActor(180, "0180Marulk");
		auto MarulkB = Ctrl.SpawnActor(181, "0180Marulk", false, 1.f);
		Marulk.PlayAnimNo = 0;
		MarulkB.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam11_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Marulk);
		Ctrl.BindSwitcher(1, MarulkB);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Marulk.LookAtCamera();
		MarulkB.LookAt(Player);
		Adv.Wait(0.5f);
		pause(); pause(); Adv.FadeIn();

		Msg(3011001); // [Marulk] ...A letter for me?

		// Settle quest: Moon Whistle's Left Letter
		Adv.QuestClear(62);
		// Remove item: Moon Whistle's left letter
		MIAStatus::PlayerDecItem(4905, 1, true);

		// C002 ---------------------------------------------------------------
		Marulk.PlayAnim(1).Facial("Idle.Happy");

		Msg(3011002); // [Marulk] I don't often receive a letter addressed to me like this.

		Marulk.Facial("Idle.Happy_EyeOpen");

		Msg(3011003); // [Marulk] What does it say?
		Msg(3011004); // [Marulk] But I'm glad that, on top of knowing they're safe, I even got a letter.

		// C004 ---------------------------------------------------------------
		Marulk.PlayAnim(0).Facial("Idle.Normal");

		Msg(3011005); // [Marulk] After someone goes missing, in most cases we never learn what became of them...

		// C005 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Marulk));
		Player.PlayAnim(14, 0.f).Facial("Idle.Sad");
		Ctrl.ExecSeq(SeqIn(Player, MarulkB), SeqIn(MarulkB, Player));

		Msg(3011006, 181); // [Marulk] What's wrong?

		// C006 ---------------------------------------------------------------
		Adv.PlayBgm(38); // for the sub-eventBGM
		MarulkB.PlayAnim(15);

		Msg(3011007, 181); // [Marulk] Could it be that you're worried you couldn't bring that Cave Raider back?

		// C007 ---------------------------------------------------------------
		MarulkB.PlayAnim(0).Facial("Idle.Normal");

		Msg(3011008, 181); // [Marulk] There was nothing you could do.

		// C008 ---------------------------------------------------------------
		Player.PlayAnim(0).Facial("Idle.Normal");
		MarulkB.Facial("Idle.BitterSmile");

		Msg(3011009, 181); // [Marulk] A Cave Raider possessed by the Abyss's magic can't be stopped by anyone.

		// C009 ---------------------------------------------------------------
		MarulkB.PlayAnim(1).Facial("Idle.Happy_EyeOpen");

		Msg(3011010, 181); // [Marulk] That's why I work hard, so everyone can continue cave raiding even one day longer.

		// C010 ---------------------------------------------------------------
		MarulkB.Facial("Idle.Happy");

		Msg(3011011, 181); // [Marulk] So that I can be of even a little help to everyone.

		// C011 ---------------------------------------------------------------
		MarulkB.PlayAnim(0).Facial("Idle.Normal");

		Msg(3011012, 181); // [Marulk] That's about all I can do...

		// Settle quest: Search Request
		Adv.QuestClear(60);

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// "Trap of the Abyss" cleared
		EvCleared(EEventValue::SUB_ABYSSAL_TRAP);

		// Update event state
		UpdateEvent();

		// Player control becomes available here, and the series of quests is completed.
		Adv.OnSaveAndEndEvent();
	}
//*****************************************************************************
//	MIA_4_021 Character Quest arc: Seeker Camp 3
//*****************************************************************************
	//*************************************************************************
	//	MIA_4_021_10Face-to-face with Ozen
	//
	//	[Condition]: [Blue Whistle] (full-fledged) or higher -> can dive as far as the 2nd Layer
	//	[Location]: Seeker Camp, guest room
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: If you talk to Ozen in the guest room, this event occurs.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Settle quest
	//-------------------------------------------------------------------------
	void Chr402110_Quest()
	{
		auto Ctrl = Adv.OnBeginEvent(bSkipMute: true);
		Common_TalkSetup();
		Adv.FadeIn();

		// Settle quest: To the Seeker Camp
		Adv.QuestClear(133);

		// Update event state
		UpdateEvent();

		Adv.OnSaveAndEndEvent(false);
	}
	//-------------------------------------------------------------------------
	//	Adv
	//-------------------------------------------------------------------------
	void Chr402110_TalkOzen()
	{
		Adv.StopBgm(1.5f);
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer(true, -1.f);
		auto Ozen   = Ctrl.SpawnActor( 40, "0040Ozen"   , false,  1.f, false);
		auto Marulk = Ctrl.SpawnActor(180, "0181Marulk" , false, -1.f);
		auto Simred = Ctrl.SpawnActor(190, "0190Simred" , true);
		auto OzenB  = Ctrl.SpawnActor( 41, "0040Ozen");
		Ozen.OffsetYaw = 20.f;			//Face the protagonist with the whole body(So the jaw does not move)
		Ozen.PlayAnimNo =  0;
		Marulk.PlayAnimNo = 0;
		Simred.PlayAnimNo = 0;
		OzenB.PlayAnimNo = 10;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 15, n"EvCam10_C1");
		Ctrl.CreateSwitcher(2, 10, n"EvCam11_C1");
		Ctrl.CreateSwitcher(3, 11, n"EvCam11_C1");
		Ctrl.CreateSwitcher(4, 15, n"EvCam10_C2");

		// Switcher-only look-at
		auto LookTarget1 = Ctrl.LookAtCamera(1, 1);		//LookAtCamera(Switcher number,Target number )
		auto LookTarget4 = Ctrl.LookAtCamera(4, 1);		//LookAtCamera(Switcher number,Target number )

		// Bind to camera
		Ctrl.BindSwitcher(4, Player);
		Ctrl.BindSwitcher(1, Ozen);
		Ctrl.BindSwitcher(1, Marulk);
		Ctrl.BindSwitcher(3, Simred);
		Ctrl.BindSwitcher(1, OzenB);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		pause(); pause(); Adv.FadeIn();
		Ozen.LookAt(Marulk);
		Marulk.LookAt(Ozen);

		Msg(4021003); // [Narration] ...So big. This person is the Unmovable Sovereign.
		Msg(4021004); // [Narration]{NAME}involuntarily muttered that in their heart.

		OzenB.PlayAnim(0);

		Msg(4021005, 41); // [Unmovable Sovereign Ozen] Huh... So this little one is that Blue Whistle.

		// C004 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(OzenB));
		Ctrl.ExecSeq(SeqIn(Marulk, Ozen), SeqIn(Ozen, LookTarget1));

		Adv.PlayBgm(31); // Heroic
		Marulk.PlayAnim(2).Facial("Idle.Painful");

		Msg(4021006); // [Marulk] Yes, Master.

		Ozen.PlayAnim(16).Facial("Idle.Happy");

		Msg(4021007); // [Unmovable Sovereign Ozen] So then. What was it I said again?

		Ozen.PlayAnim(0).Facial("Idle.Normal");

		Msg(4021008); // [Marulk] Um...
		Msg(4021009); // [Marulk] "A Blue Whistle like that could get there even without help."
		Msg(4021010); // [Marulk] "I want to see how well they can do, so leave them be."
		Msg(4021011); // [Marulk] That's all...

		Ozen.PlayAnim(3).Facial("Idle.Happy");

		Msg(4021012); // [Unmovable Sovereign Ozen] What. So you did remember. I thought for sure you'd forgotten.

		Marulk.Facial("Idle.Normal");
		Ozen.PlayAnim(0).Facial("Idle.Normal");

		Msg(4021013); // [Marulk] I-I'm sorry...

		Marulk.Facial("Idle.Painful");

		Msg(4021014); // [Marulk] Um... you were having such a hard time right in front of me... so without thinking...
		Msg(4021015); // [Unmovable Sovereign Ozen] It's all right, Marulk.

		Marulk.PlayAnim(0).Facial("Idle.Normal");

		Msg(4021016); // [Marulk] M-Master!

		Ozen.Facial("Idle.Happy");

		Msg(4021017); // [Unmovable Sovereign Ozen] I'll punish you later.

		// C016 ---------------------------------------------------------------
		// Event background: Marulk strung up naked
		Marulk.PlayAnim(3).Facial("Idle.Sad_Close").NoLook();

		Msg_(4021018);// [Marulk] ...

		// C017 ---------------------------------------------------------------
		Ozen.Human.RefAnimAI.LookAtInterpSpeed = 1.f;
		Ozen.LookAtCamera();
		Ozen.Facial("Idle.Normal");
		Adv.Wait(0.55f);
		Ozen.PlayAnim(16,0.6f);
		Player.LookAt(Ctrl.LookAtCamera(Player.SwitchNo), true);

		Msg(4021019); // [Unmovable Sovereign Ozen] By the way, you Blue Whistle. I hear Marulk saved you?
		Adv.MsgHide();

		Ozen.Hide();
		Marulk.SetPos(0.f);
		Ctrl.BindSwitcher(4, Ozen);
		Ctrl.BindSwitcher(2, Marulk);
		Ctrl.SwitchCamera(4);
		Adv.Wait(0.5f);

		Ozen.Human.RefAnimAI.LookAtInterpSpeed = 5.f;
		Ozen.PlayAnim(0, 0.f);
		Ctrl.ExecSeq(SeqIn(Ozen, LookTarget4), SeqLookAt(Player, Ozen));
		Ozen.PlayAnim(3);

		Msg(4021020); // [Unmovable Sovereign Ozen] You lack knowledge and skill, so I wish you wouldn't be so reckless. Do not give me unwanted work.

		// C019 ---------------------------------------------------------------
		// Ozen flicks the protagonist on the forehead. Brace so as not to be sent flying.

		// white fade
		auto Pic3015 = Ctrl.SpawnPicture(3015, true).Show().PlayAnim(1, 10.f).WaitAnime();

		// SE: An extremely intense, abnormal impact sound.
		Adv.PlayForceFeedback(EEventForceFeedback::HeavyHit);
		Adv.PlaySe(EEventSE::Dekopin);
		Adv.Wait(1.f);

		Player.PlayAnim(21, 0.1f).Facial("Idle.Surprise_One").NoLook();
		Ozen.PlayAnim(1).Facial("Idle.Surprise");

		Pic3015.PlayAnim(2, 10.f);

		Msg(4021021); // [Unmovable Sovereign Ozen] Hmm?

		Player.Facial("Idle.Painful");
		Ozen.Facial("Idle.Normal");

		Msg(4021022); // [Unmovable Sovereign Ozen] Well, fine. If this had made you start crying, I was going to throw you out.

// ToDo
		// Here, Ozen's reaction branches by the protagonist's face parts.
		// If the protagonist's eyes are the upturned-eye type, they are Ozen's preferred type.
		// If taken a liking to, the following line is added.

		// C022 ---------------------------------------------------------------
		if(true)
		{
			Player.PlayAnim(0).Facial("Idle.Normal").LookAt(Ozen);
			Ozen.Facial("Idle.Happy");
			Marulk.NoLook().PlayAnim(0).Facial("Idle.Normal");

			Msg(4021023); // [Unmovable Sovereign Ozen] Having seen you close up, you don't look half bad.

			// C023 ---------------------------------------------------------------
			Marulk.Show();
			Ctrl.SwitchCamera(2);

			Msg(4021024); // [Marulk] Master...?
		}

		// C024 ---------------------------------------------------------------
		Ctrl.SwitchCamera(4);

		Player.PlayAnim(0).Facial("Idle.Normal").LookAt(Ozen);

		// Popup: Tiare's Red Whistle
		auto Pic2019 = Ctrl.SpawnPicture(2019, true).In();

		Ozen.PlayAnim(16).Facial("Idle.Normal");

		Msg(4021025); // [Unmovable Sovereign Ozen] ...What's with that filthy whistle.

		// C025 ---------------------------------------------------------------
		Pic2019.Out();

		Player.PlayAnim(2).Facial("Idle.Sad_Close");
		Ozen.PlayAnim(3).Facial("Idle.Normal");

		Msg(4021026); // [Unmovable Sovereign Ozen] It's a Red Whistle to boot.

		Player.Facial("Idle.Sad");
		Ozen.PlayAnim(0);

		Msg(4021027); // [Unmovable Sovereign Ozen] Why do you keep something like that so carefully?

		int sel = Choice(
			// [Choice 1] Tell the truth.
			4021028,
			// [Choice 2] Don't say anything.
			4021029
		);

		// C027 ---------------------------------------------------------------
		// [Choice 1] Tell the truth.
		if(sel == 0)
		{
			Player.PlayAnim(0);

			Msg(4021030); // [Unmovable Sovereign Ozen] ...I see. You're searching for a friend who went missing.

			Ozen.PlayAnim(1);

			Msg(4021031); // [Unmovable Sovereign Ozen] So, do you plan to push ahead recklessly and search all over the Abyss?

			// Protagonist nod performance.
			Adv.MsgClose();
			Player.PlayAnim(4, bLoop: false).Facial("Idle.Angry").WaitAnime();

		}
		// C030 ---------------------------------------------------------------
		// [Choice 2] Don't say anything.
		else
		{
			Player.PlayAnim(0).Facial("Idle.Normal");
			Ozen.PlayAnim(3);

			Msg(4021032); // [Unmovable Sovereign Ozen] ...I see. Keeping quiet, are you?

			Ozen.PlayAnim(0).Facial("Idle.Happy");

			Msg(4021033); // [Unmovable Sovereign Ozen] Well, whatever. It's probably a whistle your missing friend left behind, or some reason like that.

			// C032 ---------------------------------------------------------------
			// Protagonist surprised performance.
			Adv.MsgClose();
			Player.PlayAnim(6, 0.3f).Facial("Idle.Surprise_One").WaitAnime();
			Adv.Wait(0.5f);
			Player.PlayAnim(0,0.5f);
			Ozen.Facial("Idle.Normal");

			// C033 ---------------------------------------------------------------
			Player.PlayAnim(0).Facial("Idle.Normal");
			Ozen.PlayAnim(3);

			Msg(4021034); // [Unmovable Sovereign Ozen] I suppose I'm right.
		}

		// C034 ---------------------------------------------------------------
		// [Selection process]END
		Player.Facial("Idle.Normal");
		Ozen.PlayAnim(0).Facial("Idle.Happy");

		Msg(4021035); // [Unmovable Sovereign Ozen] What a naive brat you are.

		Player.Facial("Idle.Sad");
		Ozen.Facial("Idle.Normal");

		Msg(4021036); // [Unmovable Sovereign Ozen] Do you really think they're still alive?
		Msg(4021037); // [Unmovable Sovereign Ozen] That friend of yours.

		Player.PlayAnim(2);

		Msg(4021038); // [Unmovable Sovereign Ozen] If you think they're alive just because there's no corpse, you're badly mistaken.
		Msg(4021039); // [Unmovable Sovereign Ozen] Dead Cave Raiders hardly ever leave a corpse.
		Msg(4021040); // [Unmovable Sovereign Ozen] They get torn apart and eaten. All of them end up in a primeval creature's stomach, or as soil of the Abyss.

		// C040 ---------------------------------------------------------------
		// Protagonist, an unwilling performance. Shakes head left and right.
		Adv.MsgClose();
		Player.PlayAnim(14).PlayAnim(5, bLoop: false).Facial("Idle.Sad_Close").NoLook().WaitAnime().Facial("Idle.Sad");

		// C041 ---------------------------------------------------------------
		Ozen.PlayAnim(3).Facial("Idle.Amazed");

		Msg(4021041); // [Unmovable Sovereign Ozen] With thinking that naive, next time your friends will be the ones searching for you.

		Ozen.PlayAnim(0).Facial("Idle.Happy");

		Msg(4021042); // [Unmovable Sovereign Ozen] Hehe. I'll hang your keepsake whistle, you see.

		Ozen.Facial("Idle.Normal");

		Msg(4021043); // [???] Hey, Ozen.

		// C044 ---------------------------------------------------------------
		Ctrl.SwitchCamera(3);

		Msg(4021044); // [Simred] Come on, that's enough. Let them be. It's pitiful, isn't it?

		// C045 ---------------------------------------------------------------
		Ctrl.SwitchCamera(4);
		Player.LookAtCamera();
		Ozen.Human.RefAnimAI.LookAtInterpSpeed = 2.f;
		Ozen.PlayAnim(10).LookAtCamera();

		Player.PlayAnim(0).Facial("Idle.Normal");

		Msg(4021045); // [Unmovable Sovereign Ozen] Pitiful? I'm saying it out of kindness.

		// C046 ---------------------------------------------------------------
		Ctrl.SwitchCamera(3);
		Ozen.Human.RefAnimAI.LookAtInterpSpeed = 5.f;

		Msg(4021046); // [Simred] Ozen's kindness usually doesn't come across, you know.

		// C047 ---------------------------------------------------------------
		Ctrl.SwitchCamera(4);

		Ozen.Facial("Idle.BitterSmile");

		Msg(4021047); // [Unmovable Sovereign Ozen] All right, all right. Then I'll head back now.

		// C048 ---------------------------------------------------------------
		Player.Hide();
		Simred.SetPos(1.f);
		Ctrl.BindSwitcher(3, Player);
		Adv.StopBgm(1.f);
		Ctrl.SwitchCamera(3);

		Msg(4021048); // [Simred] ...Hey, you, Blue Whistle.

		// C049 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqIn(Player, Simred), SeqLookAt(Simred, Player));
		Simred.Facial("Idle.BitterSmile");

		Msg(4021049); // [Simred] That person really thinks they're being kind.

		// C050 ---------------------------------------------------------------
		Simred.Facial("Idle.Normal");
		// Protagonist, surprised motion.
		Adv.MsgClose();
		Player.PlayAnim(6, 0.2f).Facial("Idle.Surprise_One");
		Adv.Wait(0.8f);
		Player.PlayAnim(0, 0.5f).Facial("Idle.Normal");

		// C051 ---------------------------------------------------------------
		Msg(4021050); // [Simred] So don't worry about it too much. Though...
		Msg(4021051); // [Simred] You do seem to have much to work on.

		// C053 ---------------------------------------------------------------
		// Protagonist nods.
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// Seeker Camp 3 cleared
		EvCleared(EEventValue::CHR_MONITORING_BASE_3);

		// Encyclopedia Unmovable Sovereign Ozen
		ReleaseCharacter( 40, 0);

		// Remove Marulk from supporters
		Adv.DelEventSupporter();

		// MIA_4_036"Master and Disciple" in progress
		if(Chr4036_IsActive(1))
		{
			// Force-clear quest: Accompany Jiruo
			Adv.GI.ForcedQuestClear(74);
			// set as cleared
			EvCleared(EEventValue::CHR_JIRUO_MASTER);
			EventStatus.EventCleared(140, true);
		}

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.OnSaveAndEndEvent();
	}
//*****************************************************************************
//	MIA_4_022 Character Quest arc: Seeker Camp 4
//*****************************************************************************
	//*************************************************************************
	//	MIA_4_022_10Go look for antidote herbs with Marulk
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//			:MIA_4_021_10Face-to-face with Ozen already cleared
	//	[Location]: Seeker Camp, guest room
	//	[Time]: Daytime (<- image-wise, morning)
	//	[Weather]: unspecified (sunny)
	//
	//	Note: If you talk to Marulk in the guest room, this event occurs.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Marulk conversation
	//-------------------------------------------------------------------------
	void Chr402210_TalkMarulk()
	{
		auto Ctrl = Adv.OnBeginEvent();
		EventStatus.EventOrders(180);

		// Character loading
		auto Player = Ctrl.SpawnPlayer(false, -1.f);
		auto Marulk           = Ctrl.SpawnActor(180, "0180Marulk",           false, 1.f);
		auto Ozen             = Ctrl.SpawnActor( 40, "0040Ozen");
		auto OldCaveRaider    = Ctrl.SpawnActor(540, "0540OldCaveRaider",    true, -1.f);
		auto RobustCaveRaider = Ctrl.SpawnActor(550, "0550RobustCaveRaider", true,  1.f);
		auto MarulkB          = Ctrl.SpawnActor(181, "0180Marulk");
		Marulk.PlayAnimNo = 0;
		Ozen.PlayAnimNo = 10;
		RobustCaveRaider.PlayAnimNo = 2+25; // #1852 Hand-keyed look-at
		MarulkB.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam10_C1");
		Ctrl.CreateSwitcher(2, 15, n"EvCam12_C1");
		Ctrl.CreateSwitcher(3, 12, n"EvCam12_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Marulk);
		Ctrl.BindSwitcher(2, Ozen);
		Ctrl.BindSwitcher(3, OldCaveRaider);
		Ctrl.BindSwitcher(3, RobustCaveRaider);
		Ctrl.BindSwitcher(1, MarulkB);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		pause(); pause(); Adv.FadeIn();
		MarulkB.PlayAnim(1);
		Marulk.LookAt(Player);

		Msg(4022001, 181); // [Marulk] Welcome,\n{NAME}san. Have you been well?

		MarulkB.PlayAnim(0);

		Msg(4022002, 181); // [Marulk] ...Ah, Master. Are you going out?

		// C004 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2);
		Ozen.PlayAnim(11);
		MarulkB.PlayAnim(0);

		Msg(4022003); // [Unmovable Sovereign Ozen] Yeah. A survey request came from the Cave Raider Guild.
		Msg(4022004); // [Unmovable Sovereign Ozen] I'm going out to do it, so I need you to watch this place.

		// FootstepSE
		auto AudioComp = Adv.PlaySe(EEventSE::Foot_Wood);
		Ctrl.ExecSeq(SeqOut(Ozen));

		Msg(4022005, 181); // [Marulk] Yes, Master. Take care, and have a safe trip.

		// C007 ---------------------------------------------------------------
		if(AudioComp != nullptr) AudioComp.FadeOut(0.2f, 0.f);
		Ctrl.SwitchCamera(1);

		Msg(4022006, 181); // [Marulk] Actually, right now the Subterranean Bandits are out on a job too.

		// C008 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(MarulkB));
		Ctrl.ExecSeq(SeqIn(Player, Marulk), SeqIn(Marulk, Player));

		Msg(4022007); // [Marulk] It's rare for Seeker Camp to have this few people.

		Marulk.PlayAnim(1);

		Msg(4022008); // [Marulk] So I will handle things while watching the place. If anything comes up, please don't hesitate to tell me.

		// C010 ---------------------------------------------------------------
		// Protagonist nods.
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C011 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut(1.f);
		Adv.StopBgm();

		// C012 ---------------------------------------------------------------
		// When the blackout clears, there are 2 mob Cave Raiders.
		// "0540_Veteran Cave Raider" and "0550_Burly Cave Raider" character.
		Player.Hide();
		Marulk.Hide();
		MarulkB.Show();
		Ctrl.SwitchCamera(3, false);

		OldCaveRaider.PlayAnim(21, 0.f).Facial("Idle.Painful");
//		RobustCaveRaider.Facial("Idle.Angry").LookAt(OldCaveRaider, true);
		RobustCaveRaider.Facial("Idle.Angry"); // #1852 Hand-keyed look-at
		Marulk.PlayAnim(0).Facial("Idle.Angry");
		Adv.TimeElapsed();

		Msg(4022009); // [Veteran Cave Raider] Guh... Ughhh...

		// C013 ---------------------------------------------------------------
		RobustCaveRaider.NoLook();

		Msg(4022010); // [Burly Cave Raider] Hello! Is someone there?!

		// C014 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);
		RobustCaveRaider.PlayAnim(2); // #1852
		RobustCaveRaider.LookAt(Ctrl.LookAtCamera(RobustCaveRaider.SwitchNo), true);

		Msg(4022011, 181); // [Marulk] Yes, what’s wrong?

		// C015 ---------------------------------------------------------------
		Adv.PlayBgm(33); // Shocking
		Ctrl.SwitchCamera(3);

		Msg(4022012); // [Burly Cave Raider] My comrade was attacked by a primeval creature... and seems to have taken a deadly poison!
		Msg(4022013); // [Veteran Cave Raider] Agh... Ugh...

		// C017 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);
		MarulkB.PlayAnim(2).Facial("Idle.Surprise_One");

		Msg(4022014, 181); // [Marulk] This is...!?!?

		// C017 ---------------------------------------------------------------
		MarulkB.Facial("Idle.Angry");

		Msg(4022015, 181); // [Marulk] I've seen the same symptoms before.

		// C019 ---------------------------------------------------------------
		Ctrl.SwitchCamera(3);

		Msg(4022016); // [Burly Cave Raider] Is there an antidote for it?

		// C020 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);
		MarulkB.PlayAnim(0).Facial("Idle.Sad");

		Msg(4022017, 181); // [Marulk] There is. But it uses a medicine that won't keep, so we have no stock.

		// C021 ---------------------------------------------------------------
		MarulkB.PlayAnim(2).Facial("Idle.Angry");

		Msg(4022018, 181); // [Marulk] I'll go gather it, so please look after your companion!

		// C022 ---------------------------------------------------------------
		Ctrl.SwitchCamera(3);

		Msg(4022019); // [Burly Cave Raider] Got it! Sorry, but please, as soon as possible!

		// C023 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1);
//		RobustCaveRaider.LookAt(OldCaveRaider, true);
		RobustCaveRaider.NoLook(true).PlayAnim(2+25, 0.f); // #1852 Hand-keyed look-at

		Msg(4022020, 181); // [Marulk] It must be hard, but please hold on. I'll be right back.

		// C024 ---------------------------------------------------------------
		Ctrl.SwitchCamera(3);

		Msg(4022021); // [Veteran Cave Raider] Ugh... thank... you...

/* Unused cut
		// C025 ---------------------------------------------------------------
		// C026 ---------------------------------------------------------------
		Msg(4022022, 181); // [Marulk] ...{NAME}san!?
*/

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// C027 ---------------------------------------------------------------
		Player.Show();
		Marulk.Show();
		MarulkB.Hide();
		Ctrl.SwitchCamera(1, false);

		Player.PlayAnim(2, 0.f).Facial("Idle.Angry");
		pause(); pause(); Adv.FadeIn();

		Marulk.PlayAnim(2);

		Msg(4022023); // [Marulk] Excuse me! Could you please help me!

		// C028 ---------------------------------------------------------------
		// Protagonist nods.
		Adv.MsgClose();
		Player.PlayAnim(0).PlayAnim(4, bLoop: false).WaitAnime();

		// C029 ---------------------------------------------------------------
		Marulk.PlayAnim(0);

		Msg(4022024); // [Marulk] Thank you. That's reassuring.
		Msg(4022025); // [Marulk] The antidote herbs grow in clusters farther in from here... in an open flower field.

		// C031 ---------------------------------------------------------------
		Marulk.PlayAnim(5, bLoop: false).Facial("Idle.Painful");

		Msg(4022026); // [Marulk] I only saw it through the telescope while on watch. I've never actually been there myself.

		Marulk.StopAnim().PlayAnim(2).Facial("Idle.Angry");

		Msg(4022027); // [Marulk] Let's hurry. If treatment for that poison is delayed, it usually kills you.

		// Accept quest: Herb Search
		Adv.QuestOrders(100);

		Adv.MsgClose();
		Adv.BlackFadeOut();

		SetEvVal(EEventValue::CHR_MONITORING_BASE_4, 1);

		// Add Marulk as a supporter
		Adv.AddEventSupporter(6);

		// Encyclopedia Veteran Cave Raider
		ReleaseCharacter(540, 0);
		// Encyclopedia Burly Cave Raider
		ReleaseCharacter(550, 0);

		// Update event state
		UpdateEvent();

		Adv.OnChangeMap(15, 0);
	}
	//*************************************************************************
	//	MIA_4_022_20"On the way to the flower field with Marulk"
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Setup character for conversation
	//-------------------------------------------------------------------------
	void Chr402220_TalkSetup()
	{
		// Setup character for conversation
		Common_TalkSetup();

		// In this timeline, the character placed in Ozen's private room
		// Hide them so they disappear. Ozen will be in a state of being nowhere.
		TalkOzen.Hide();
		// In this timeline, Marulk's character placed in the guest room
		// Hide them so they disappear. Marulk will be in a state of being nowhere.
		TalkMarulk.Hide();

		Adv.StoreTalkActorShowFlag();
	}
//*****************************************************************************
//	MIA_4_024 Character Quest arc: Seeker Camp 6
//*****************************************************************************
	//*************************************************************************
	//	MIA_4_024_10"All-out battle with Ozen"(M16)
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//
	//	[Location]: Seeker Camp, Ozen's private room
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: If you talk to Ozen in the private room, this event occurs.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Ozen conversation
	//-------------------------------------------------------------------------
	void Chr402410_TalkOzen()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer(true, -1.f);
		auto Ozen   = Ctrl.SpawnActor(40, "0040Ozen", true, 1.f, false);
		auto OzenB  = Ctrl.SpawnActor(41, "0040Ozen");
		Ozen.OffsetYaw = 20.f;			//Face the protagonist with the whole body(So the jaw does not move)
		Ozen.PlayAnimNo = 0;
		OzenB.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 15, n"EvCam30_C1");
		Ctrl.CreateSwitcher(2, 66, n"EvCam30_C2");		//SeqInLookAt stutters, so change to shot cuts

		// Switcher-only look-at
		auto LookTarget1 = Ctrl.LookAtCamera(1, 1);		//LookAtCamera(Switcher number,Target number )

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);	// Bind to camera
		Ctrl.BindSwitcher(1, Ozen);
		Ctrl.BindSwitcher(2, OzenB);

		// C001 ---------------------------------------------------------------
		Adv.PlayBgm(31); // Heroic
		Ctrl.SwitchCamera(2, false);
		OzenB.Facial("Idle.BitterSmile");
		Player.LookAt(Ozen, true);		//Look at Ozen
		Ozen.LookAt(LookTarget1, true);				// Look at the switcher-only look-at(Exclusive to here)
		pause(); pause(); Adv.FadeIn();

		Msg(4024001, 41); // [Unmovable Sovereign Ozen] ...As for me.

		// C003 ---------------------------------------------------------------
		OzenB.Facial("Idle.Normal");

		Msg(4024002, 41); // [Unmovable Sovereign Ozen] I think it's fine if our Subterranean Bandits gain a few more people too.
		Msg(4024003, 41); // [Unmoveable Sovereign Ozen] If he had friends, Marulk would have fun too.

		// C005 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Ozen.Facial("Idle.Happy_EyeOpen");

		Msg(4024004); // [Unmovable Sovereign Ozen] How about it, you? Won't you come to my place?

		int sel = Choice(
			// [Choice 1] Are you serious?
			4024005,
			// [Choice 2] Absolutely not!
			4024006
		);

		// [Choice 1] Are you serious?
		if(sel == 0)
		{
			Msg(4024007); // [Unmovable Sovereign Ozen] ...Of course, I'm serious. I hate lies.

			// C007 -----------------------------------------------------------
			Player.Facial("Idle.Surprise_One");
			Ozen.PlayAnim(3).Facial("Idle.Normal");

			Msg(4024008); // [Unmovable Sovereign Ozen] Looking at your face, you're not exactly eager, are you?
			Msg(4024009); // [Unmovable Sovereign Ozen] But you know...
		}
		// [Choice 2] Absolutely not!
		else
		{
			// C010 -----------------------------------------------------------
			Adv.MsgClose();
			Player.PlayAnim(2).Facial("Idle.Angry_Talk");
			Adv.Wait(2.f);
			Player.Facial("Idle.Angry");

			Ozen.PlayAnim(3).Facial("Idle.Normal");

			Msg(4024010); // [Unmovable Sovereign Ozen] Oh my. That's cold.

			// C011 -----------------------------------------------------------
			Ozen.PlayAnim(0).Facial("Idle.BitterSmile");

			Msg(4024011); // [Unmovable Sovereign Ozen] But if I'm told that much, it only makes me want it more.
		}

		// C013 ---------------------------------------------------------------
		Player.PlayAnim(0).Facial("Idle.Angry");
		Ozen.PlayAnim(0).PlayAnim(4, bLoop: false).Facial("Idle.Happy_EyeOpen");

		Msg(4024012); // [Unmovable Sovereign Ozen] Taking it by force might not be so bad after all.

		// C014 ---------------------------------------------------------------
		Player.Facial("Idle.Normal");
		Ozen.StopAnim().Facial("Idle.BitterSmile");

		Msg(4024013); // [Unmovable Sovereign Ozen] ...Here, if I went all out, the room would break.

		// C014 ---------------------------------------------------------------
		Player.Facial("Idle.Angry");
		Ozen.Facial("Idle.Normal");

		Msg(4024014); // [Unmovable Sovereign Ozen] Follow me. We're changing locations...

		// C016 ---------------------------------------------------------------
		// Protagonist shakes head left and right with full force at high speed
		Adv.MsgClose();
		Player.PlayAnim(5, bLoop: false).WaitAnime();

		// C017 ---------------------------------------------------------------
		Msg(4024015); // [Unmovable Sovereign Ozen] Don't think a no will work after getting me in the mood.

		// C018 ---------------------------------------------------------------
		Ozen.Facial("Idle.Happy");

		Msg(4024016); // [Unmovable Sovereign Ozen] ...Never mind, let's go.

		Adv.OnEndEvent(true, true);

		SetEvVal(EEventValue::CHR_MONITORING_BASE_6, 1);

		// MIA_4_031_21After the letter contents andMIA_4_032_21Cleanup after delivery complete
		TravelEvent(0, 1500, "");
		Adv.ChangeMap(19);
	}
	//*************************************************************************
	//	MIA_4_024_20Lost the battle against serious Ozen
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//
	//	[Location]: Abyss 2nd Layer, Edge of the Great Pit
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: This event occurs when you lose the battle against serious Ozen.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Character conversation event
	//-------------------------------------------------------------------------
	bool Chr402420_TalkEvent(const int id)
	{
		     if(id ==  40) OnExecEvent(n"Chr402420_TalkOzen");
		else if(id == 180) OnExecEvent(n"Chr402420_TalkMarulk");
		return true;
	}
	//*************************************************************************
	//	NPC conversation "Marulk" *after defeat*
	//
	//	Talk to Marulk in the guest room.
	//	Lines in the state of having lost the all-out battle with Ozen.
	//*************************************************************************
	void Chr402420_TalkMarulk()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Marulk = Ctrl.SpawnActor(180, "0180Marulk");
		Marulk.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam11_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Marulk);

		// C001 ---------------------------------------------------------------
		Adv.PlayBgm(32); // Mysterious
		Ctrl.SwitchCamera(1, false);
		Marulk.Facial("Idle.Surprise_One");
		pause(); pause(); Adv.FadeIn();
		Marulk.PlayAnim(6);

		Msg(4024026); // [Marulk] I can't believe it. Fighting Master for real...!

		// C002 ---------------------------------------------------------------
		Marulk.PlayAnim(2).Facial("Idle.Painful");

		Msg(4024027); // [Marulk] That is far too reckless. This is not a joke. You really will die...

		Adv.OnEndEvent();
	}
	//*************************************************************************
	//	NPC conversation "Ozen" *after defeat*
	//
	//	Talk to Ozen in the private room.
	//	Lines in the state of having lost the all-out battle with Ozen.
	//*************************************************************************
	void Chr402420_TalkOzen()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Ozen = Ctrl.SpawnActor(40, "0040Ozen");
		Ozen.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 15, n"EvCam30_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Ozen);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Ozen.Facial("Idle.BitterSmile");
		pause(); pause(); Adv.FadeIn();

		Msg(4024028); // [Unmovable Sovereign Ozen] ...What is it. Do you intend to fight me again?

		int sel = Choice(
			// [Choice 1] Yes, please!
			4024029,
			// [Choice 2] No thank you!
			4024030
		);

		// [Choice 1] Yes, please!
		if(sel == 0)
		{
			// C002 -----------------------------------------------------------
			Ozen.Facial("Idle.Normal");

			Msg(4024031); // [Unmovable Sovereign Ozen] This is becoming a chore.

			// C003 -----------------------------------------------------------
			Ozen.Facial("Idle.Happy");

			Msg(4024032); // [Unmovable Sovereign Ozen] But I already promised, so I'll go along with you.

			Adv.OnEndEvent(true, true);

			// After this, transition again to the "all-out battle with Ozen",
			// In a battle state, player control becomes possible.
			// The process from here on is exactly the same as right after the following event.
			// "MIA_4_024_10" "All-out battle with Ozen"

			SetEvVal(EEventValue::CHR_MONITORING_BASE_6, 1);

			// MIA_4_031_21After the letter contents andMIA_4_032_21Cleanup after delivery complete
			TravelEvent(0, 1500, "");
			Adv.ChangeMap(19);
			return;
		}
		// [Choice 2] No thank you!
		else
		{
			// C005 -----------------------------------------------------------
			Ozen.Facial("Idle.Amazed");

			Msg(4024033); // [Unmovable Sovereign Ozen] ...You were more of a coward than I thought, huh.
		}

		// Player control becomes available as is.
		Adv.OnEndEvent();
	}
	//*************************************************************************
	//	MIA_4_024_30Victory against serious Ozen
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//
	//	[Location]: Abyss 2nd Layer, Edge of the Great Pit
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: This event occurs when you win the battle against serious Ozen.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Setup character for conversation
	//-------------------------------------------------------------------------
	void Chr402430_TalkSetup()
	{
		TalkOzen.Teleport(n"EvPos30");
		TalkOzen.Show();
		TalkMarulk.Show();
	}
	//-------------------------------------------------------------------------
	//	Character conversation event
	//-------------------------------------------------------------------------
	bool Chr402430_TalkEvent(const int id)
	{
		     if(id ==  40) OnExecEvent(n"Chr402430_TalkOzen");
		else if(id == 180) OnExecEvent(n"Chr402430_TalkMarulk");
		return true;
	}
	//*************************************************************************
	//	NPC conversation "Marulk" *after victory*
	//
	//	Talk to Marulk in the guest room.
	//	Lines after winning the all-out battle with Ozen.
	//*************************************************************************
	void Chr402430_TalkMarulk()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Marulk = Ctrl.SpawnActor(180, "0180Marulk");
		Marulk.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam11_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Marulk);

		// C001 ---------------------------------------------------------------
		Adv.PlayBgm(31); // Heroic
		Ctrl.SwitchCamera(1, false);
		Marulk.Facial("Idle.Surprise_One");
		pause(); pause(); Adv.FadeIn();
		Marulk.PlayAnim(6);

		Msg(4024053); // [Marulk] I can't believe it! Beating Master for real...!

		// C002 ---------------------------------------------------------------
		Marulk.Facial("Idle.Happy");

		Msg(4024054); // [Marulk] I really can't think of them as human. But I can't help respecting them!

		Adv.OnEndEvent();
	}
	//*************************************************************************
	//	NPC conversation "Ozen" *after victory*
	//
	//	Talk to Ozen in the private room.
	//	Lines after winning the all-out battle with Ozen.
	//*************************************************************************
	void Chr402430_TalkOzen()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Ozen = Ctrl.SpawnActor(40, "0040Ozen");
		Ozen.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 15, n"EvCam30_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Ozen);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		pause(); pause(); Adv.FadeIn();
		Ozen.PlayAnim(3).Facial("Idle.Happy");

		Msg(4024055); // [Unmovable Sovereign Ozen] How long has it been since I lost a fight I was serious about?

		// C002 ---------------------------------------------------------------
		Ozen.Facial("Idle.BitterSmile");

		Msg(4024056); // [Unmovable Sovereign Ozen] I don't like this one bit. I hate getting old.

		Adv.OnEndEvent();
	}
//*****************************************************************************
//	MIA_4_031 Character Quest arc: Laffi 2
//*****************************************************************************
	//*************************************************************************
	//	MIA_4_031_20Letter contents
	//
	//	[Condition]: [Blue Whistle] (full-fledged) or higher -> can dive as far as the 2nd Layer
	//			:MIA_4_023Seeker Camp 5 cleared
	//	[Location]: Seeker Camp
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: The event occurs when you arrive at Seeker Camp.
	//*************************************************************************
	void Chr403120_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer(false, -1.f);
		auto Marulk = Ctrl.SpawnActor(180, "0180Marulk", true,  1.f);
		auto Ozen   = Ctrl.SpawnActor( 40, "0040Ozen"  , true, -1.2f);
		auto Habolg = Ctrl.SpawnActor(100, "0100Habolg", true,  1.2f);
		Marulk.PlayAnimNo = 0;
		Ozen.PlayAnimNo = 10;
		Habolg.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam20_C1");
		Ctrl.CreateSwitcher(2, 15, n"EvCam10_C1");
		Ctrl.CreateSwitcher(3, 12, n"EvCam10_C2");
		Ctrl.CreateSwitcher(4, 10, n"EvCam10_C3");

		// Switcher-only look-at
		auto LookTarget2 = Ctrl.LookAtCamera(2, 1);		//LookAtCamera(Switcher number,Target number )

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Marulk);
		Ctrl.BindSwitcher(2, Ozen);
		Ctrl.BindSwitcher(2, Habolg);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Adv.PlayBgm(28); // Daily life 1

		Marulk.Facial("Idle.Happy");
		pause(); pause(); Adv.FadeIn();

		Msg(4031007); // [Marulk] Welcome,{NAME}san.

		// C002 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqIn(Player, Marulk), SeqLookAt(Marulk, Player));
		Marulk.Facial("Idle.Normal");

		Msg(4031008); // [Marulk] What brings you here today?

		// C003 ---------------------------------------------------------------
		// Protagonist motion as if conveying something
		Adv.MsgClose();
		Player.PlayAnim(16, bLoop: false).Facial("Idle.Talk").WaitAnime().Facial("Idle.Normal");

		// C004 ---------------------------------------------------------------
		Msg(4031009); // [Marulk] Hablog?
		Msg(4031010); // [Marulk] Yes. He arrived a little while ago with the cave raiding squad, and is having a meal with Master.
		Msg(4031011); // [Marulk] Right this way.

		// C007 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut();

		// C008 ---------------------------------------------------------------
		Ctrl.BindSwitcher(4, Player);
		Ctrl.BindSwitcher(4, Marulk);
		Ctrl.SwitchCamera(2, false);
		Ozen.LookAt(Habolg, true);
		Habolg.LookAt(Ozen, true);
		Player.LookAt(Ctrl.LookAtCamera(Player.SwitchNo), true);
		Marulk.LookAt(Ctrl.LookAtCamera(Marulk.SwitchNo));
		Adv.Wait(1.f);
		Adv.PlayBgm(32); // Mysterious
		pause(); pause(); Adv.FadeIn();

		Msg(4031012); // [Habo] Yes, that's right. There's quite a bit of promise there.

		Habolg.Facial("Idle.Happy");

		Msg(4031013); // [Habo] From here on, I'm looking forward to how things turn out...

		Ozen.Facial("Idle.Surprise");
		Habolg.Facial("Idle.Happy_EyeOpen");

		Msg(4031014); // [Unmovable Sovereign Ozen] Hoh. So you had your eye on it too...

		// C011 ---------------------------------------------------------------
		Ctrl.SwitchCamera(4);

		Msg(4031015); // [Marulk] ...Master.\n{NAME}This is.

		// C012 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2);
		Ozen.LookAtCamera();
		Habolg.LookAtCamera();

		Ozen.Facial("Idle.Normal");
		Habolg.Facial("Idle.Normal");
		Marulk.SetPos(0.f).NoLook();

		Msg(4031016); // [Unmoveable Sovereign Ozen] Oh, speak of the devil... How about it? Have a drink too.

		// C013 ---------------------------------------------------------------
		Player.Hide();
		Ctrl.SwitchCamera(4);

		Marulk.PlayAnim(1).Facial("Idle.BitterSmile");

		Msg(4031017); // [Marulk] Master. You still can't drink.

		Marulk.Facial("Idle.Happy");

		Msg(4031018); // [Marulk] And Habo and the others, please don't overdo it.

		Marulk.PlayAnim(0);

		Msg(4031019); // [Marulk] If Master passes out drunk, no one can carry her.

		// C016 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2);

		Ozen.PlayAnim(13).Facial("Idle.Amazed");
		Habolg.Facial("Idle.BitterSmile");

		Msg(4031020); // [Unmovable Sovereign Ozen] Hoh... You're giving me your opinion, Marulk?

		// C017 ---------------------------------------------------------------
		Ctrl.SwitchCamera(4);

		Marulk.PlayAnim(2).Facial("Idle.Painful");

		Msg(4031021); // [Marulk] N-No. It's not like that...

		// C018 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2);

		Ozen.PlayAnim(10).Facial("Idle.BitterSmile");

		Msg(4031022); // [Unmovable Sovereign Ozen] Kids who say things like that... get strung up naked.

		// C019 ---------------------------------------------------------------
		Ctrl.SwitchCamera(4);
		Ozen.SetPos(0.f).PlayAnim(10, 0.f).NoLook(true);

		Msg(4031023); // [Marulk] P-Please... Anything but that.

		// C020 ---------------------------------------------------------------
		Ctrl.BindSwitcher(2, Player);
		Ctrl.SwitchCamera(2);

		Habolg.Hide();
		Ozen.PlayAnim(0).Facial("Idle.Normal");

		Msg(4031024); // [Unmovable Sovereign Ozen] Well, fine. So, what do you want?

		// C021 ---------------------------------------------------------------
		//Protagonist shakes head left and right motion.
		Adv.MsgClose();
		Ctrl.ExecSeq(SeqOut(Ozen));
		Ozen.OffsetYaw = 20.f; Ozen.SetPos(1.f, false);			//Face the protagonist with the whole body(So the jaw does not move)
		Player.SetPos(-1.f);
		Ctrl.ExecSeq(SeqIn(Player, Ozen), SeqIn(Ozen, LookTarget2));
		Player.PlayAnim(5, bLoop: false).WaitAnime();

		// C022 ---------------------------------------------------------------
		Ozen.PlayAnim(3).Facial("Idle.Angry");

		Msg(4031025); // [Unmovable Sovereign Ozen] What. So it isn't me?

		// C023 ---------------------------------------------------------------
		Ctrl.SwitchCamera(4);

		Msg(4031026); // [Unmovable Sovereign Ozen] Marulk, bring me more liquor.

		Marulk.PlayAnim(0);

		Msg(4031027); // [Marulk] R-Right. I understand.

		// C025 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut();

		/*
		// FootstepSE
		Adv.PlaySe(EEventSE::Foot_Wood_Light);
		*/

		// C026 ---------------------------------------------------------------
		Player.Hide().SetPos(-1.f);
		Habolg.Show().SetPos(0.8f);
		Ctrl.BindSwitcher(3, Player);
		Ctrl.BindSwitcher(3, Habolg);
		Ctrl.SwitchCamera(3, false);

		Habolg.PlayAnim(0, 0.f).Facial("Idle.Normal").LookAtCamera(true);

		Adv.PlayBgm(28);	// Daily life 1
		pause(); pause(); Adv.FadeIn();

		Msg(4031028); // [Habo] What I can do for you?

		// C027 ---------------------------------------------------------------
		// Protagonist motion as if extending a hand forward
		Adv.MsgClose();
		Ctrl.ExecSeq(SeqIn(Player, Habolg), SeqLookAt(Habolg, Player));
		Player.PlayAnim(9, bLoop: false).WaitAnime();

		// C028 ---------------------------------------------------------------
		Msg(4031029); // [Habo] Oh! A letter from Laffi. Thanks.
		Msg(4031030); // [Habo] Let's see...

		Habolg.Facial("Idle.Surprise_One");

		Msg(4031031); // [Habo] I see. So that's what happened.

		Habolg.Facial("Idle.Normal");

		Msg(4031032); // [Habo] Yeah, about the letter. We had the shop's 10th anniversary the other day, right?
		Msg(4031033); // [Habo] I hear the smoked fish guts they served then were a big hit.
		Msg(4031034); // [Habo] I hear they've decided to sell it again for a limited time.
		Msg(4031035); // [Habo] You helped out back then, didn't you?

		Habolg.Facial("Idle.Happy_EyeOpen");

		Msg(4031036); // [Habo] Let me thank you again. Thanks.

		// Settle quest: Letter to Habo
		Adv.QuestClear(78);
		// Remove item: Laffi's letter
		MIAStatus::PlayerDecItem(4904, 1, true);

		Habolg.PlayAnim(10).Facial("Idle.Normal");

		Msg(4031037); // [Habo] I'll talk with Ozen a bit longer, so you can go back first.

		Habolg.PlayAnim(0).Facial("Idle.Happy_EyeOpen");

		Msg(4031038); // [Hablog] Take care now. I'll see you later.

		Adv.MsgClose();
		Adv.BlackFadeOut();

		Adv.WarpPlayer(n"EvPlayer43");

		SetEvVal(EEventValue::CHR_LAFFY_2, 2);

		// Update event state
		UpdateEvent();

		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	MIA_4_031_21After the letter contents
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Character conversation event
	//-------------------------------------------------------------------------
	bool Chr403121_TalkEvent(const int id)
	{
		// Ozen
			 if(id ==  40) OnExecEvent(n"Chr403121_TalkOzen");
		// Marulk
		else if(id == 180) OnExecEvent(n"Chr403121_TalkMarulk");
		// Habo
		else if(id == 100) OnExecEvent(n"Chr403121_TalkHabolg");

		return true;
	}
	//-------------------------------------------------------------------------
	//	Ozen
	//-------------------------------------------------------------------------
	void Chr403121_TalkOzen()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Ozen = Ctrl.SpawnActor( 40, "0040Ozen", true);
		Ozen.PlayAnimNo = 11;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 15, n"EvCam10_C2");

		// Bind to camera
		Ctrl.BindSwitcher(1, Ozen);

		Ctrl.SwitchCamera(1, false);
		Ozen.Facial("Idle.Happy_EyeOpen");
		pause(); pause(); Adv.FadeIn();

		Msg(4039034); // [Unmovable Sovereign Ozen] How about it, want to drink with me? Just a quick gulp.

		Adv.OnEndEvent();
	}
	//-------------------------------------------------------------------------
	//	Marulk
	//-------------------------------------------------------------------------
	void Chr403121_TalkMarulk()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Marulk = Ctrl.SpawnActor(180, "0180Marulk", true);
		Marulk.PlayAnimNo = 3;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, TalkMarulk.TargetName);

		// Bind to camera
		Ctrl.BindSwitcher(1, Marulk);

		Ctrl.SwitchCamera(1, false);
		Marulk.Facial("Idle.Sad");
		pause(); pause(); Adv.FadeIn();

		Msg(4021058); // [Marulk] Being disciplined is just the usual...

		Adv.OnEndEvent();
	}
	//-------------------------------------------------------------------------
	//	Habo
	//-------------------------------------------------------------------------
	void Chr403121_TalkHabolg()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer(true, -1.f);
		auto Habolg = Ctrl.SpawnActor(100, "0100Habolg", true, 0.8f);
		Habolg.PlayAnimNo = 10;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 12, n"EvCam10_C2");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(1, Habolg);
		Player.LookAt(Habolg, true);
		Habolg.LookAt(Player, true);

		Ctrl.SwitchCamera(1, false);
		Habolg.Facial("Idle.Normal");
		pause(); pause(); Adv.FadeIn();

		Msg(4031037); // [Habo] I'll talk with Ozen a bit longer, so you can go back first.

		Habolg.PlayAnim(0).Facial("Idle.Happy_EyeOpen");

		Msg(4031038); // [Hablog] Take care now. I'll see you later.

		Adv.OnEndEvent();
	}
//*****************************************************************************
//	MIA_4_032 Character quest arc: Laffi 3
//*****************************************************************************
	//*************************************************************************
	//	MIA_4_032_20Delivery complete
	//
	//	[Condition]: [Moon Whistle] (Instructor) or higher -> can dive as far as the 3rd Layer and 4th Layer
	//	[Location]: Seeker Camp
	//	[Time]: Evening
	//	[Weather]: unspecified (sunny)
	//
	//	Note: The event occurs when you arrive at Seeker Camp.
	//*************************************************************************
	void Chr403220_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer(true, -1.f);
		auto Marulk = Ctrl.SpawnActor(180, "0180Marulk");
		auto Simred = Ctrl.SpawnActor(190, "0190Simred", true,  1.f);
		auto Zapo   = Ctrl.SpawnActor(200, "0200Zapo",   true, -1.f);
		auto Yelme  = Ctrl.SpawnActor(210, "0210Yelme",  true,  1.f);
		Marulk.PlayAnimNo = 0;
		Simred.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam20_C1");
		Ctrl.CreateSwitcher(2, 10, n"EvCam12_C1");
		Ctrl.CreateSwitcher(3, 25, n"EvCam10_C1");
		Ctrl.CreateSwitcher(4, 11, n"EvCam12_C1");
		Ctrl.CreateSwitcher(5, 10, n"EvCam11_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Marulk);
		Ctrl.BindSwitcher(3, Zapo);
		Ctrl.BindSwitcher(3, Yelme);
		Ctrl.BindSwitcher(4, Player);
		Ctrl.BindSwitcher(4, Simred);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Adv.PlayBgm(28); // daily life1

		Marulk.Facial("Idle.Happy");
		pause(); pause(); Adv.FadeIn();

		Msg(4032008); // [Marulk] Welcome,{NAME}san.

		// C002 ---------------------------------------------------------------
		auto Pic2036 = Ctrl.SpawnPicture(2036, true).In();
		Adv.Wait(1.f);
		Marulk.PlayAnim(1).Facial("Idle.Normal");

		Msg(4032009); // [Marulk] Huh...? Is that package perhaps spices from Laffi's shop?

		// C003 ---------------------------------------------------------------
		Pic2036.Out();

		Marulk.PlayAnim(4, bLoop: false).WaitAnime();
		Marulk.Facial("Idle.Happy");

		Msg(4032010); // [Marulk] Thank you for the delivery. Now, please, this way.

		// Settle quest: Spice Delivery
		Adv.QuestClear(101);
		// Remove item: 3 kinds of spices
		MIAStatus::PlayerDecItem(4908, 1, true);

		// C005 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut();
		Ctrl.DestroyPicture(Pic2036);

		// C006 ---------------------------------------------------------------
		Ctrl.BindSwitcher(2, Marulk);
		Ctrl.SwitchCamera(2, false);

		Marulk.Facial("Idle.Normal");
		Adv.Wait(1.f);

		Adv.PlayBgm(30); // Daily Life 3
		pause(); pause(); Adv.FadeIn();
		Marulk.PlayAnim(1,0.1f);

		Msg(4032011); // [Marulk] Everyone! The spices from Laffi's shop have arrived.

		// C007 ---------------------------------------------------------------
		Ctrl.SwitchCamera(3);
		Zapo.Facial("Idle.Happy").LookAtCamera();
		Yelme.LookAtCamera();

		Msg(4032012); // [Old Man Zapo] Oh, so it arrived, eh.

		// C007 ---------------------------------------------------------------
		Player.LookAt(Simred, true);
		Simred.LookAt(Player, true).Facial("Idle.Happy");

		Zapo.Facial("Idle.Happy_EyeOpen");
		Yelme.Facial("Idle.Happy");

		Msg(4032013); // [Yelme] Oh! I've been waiting! Yeah, we really can't do without this, right?

		// C009 ---------------------------------------------------------------
		Ctrl.SwitchCamera(4);

		Msg(4032014); // [Simred] Thanks. I know you rushed to deliver it.

		// C010 ---------------------------------------------------------------
		Simred.Facial("Idle.Happy_EyeOpen");

		// Protagonist shakes head sideways.
		Adv.MsgClose();
		Player.PlayAnim(5, bLoop: false).WaitAnime();

		// C011 ---------------------------------------------------------------
		Simred.PlayAnim(1).Facial("Idle.SmugFace");

		Msg(4032015); // [Simred] Thanks. Without this spice, the food just doesn't taste good.

		// C012 ---------------------------------------------------------------
		Ctrl.SwitchCamera(3);

		Msg(4032016); // [Yelme] Right? For someone like Ozen, whether this spice is there or not doubles how much she eats.

		// C013 ---------------------------------------------------------------
		Zapo.PlayAnim(4, bLoop: false);
		Yelme.Facial("Idle.Happy_EyeOpen");

		Msg(4032017); // [Old Man Zapo] Well, that just goes to show this spice is a fine thing.

		// C014 ---------------------------------------------------------------
		Ctrl.BindSwitcher(5, Marulk);
		Ctrl.SwitchCamera(5);
		Marulk.PlayAnim(4, bLoop: false).WaitAnime();
		Marulk.PlayAnim(7, 0.3f);


		Msg(4032018); // [Marulk] That's right. Master will be pleased with this too.

		// C015 ---------------------------------------------------------------
		Marulk.Facial("Idle.Happy");

		Msg(4032019); // [Marulk] Thank you for the delivery.

		Adv.MsgClose();
		Adv.BlackFadeOut();

		Adv.WarpPlayer(n"EvPlayer11");

		SetEvVal(EEventValue::CHR_LAFFY_3, 2);

		// Update event state
		UpdateEvent();

		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	MIA_4_032_21After delivery complete
	//*************************************************************************
	void Chr403221_Talk()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Marulk = Ctrl.SpawnActor(180, "0180Marulk");
		Marulk.PlayAnimNo = 7;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam11_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Marulk);

		Ctrl.SwitchCamera(1, false);
		Marulk.Facial("Idle.Happy");
		pause(); pause(); Adv.FadeIn();

		Msg(4032019); // [Marulk] Thank you for the delivery.

		Adv.OnEndEvent();
	}
//*****************************************************************************
//	MIA_4_039 Character quest arc: To Ozen
//*****************************************************************************
	//*************************************************************************
	//	MIA_4_039_20Face-to-face with Ozen together with Jiruo
	//
	//	[Condition]: [Blue Whistle] (full-fledged) or higher -> can dive as far as the 2nd Layer
	//	[Location]: Seeker Camp, Ozen's private room
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: If you talk to Ozen in the private room, this event occurs.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Ozen conversation
	//-------------------------------------------------------------------------
	void Chr403920_TalkOzen()
	{
		Adv.StopBgm(1.5f);
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Player = Ctrl.SpawnPlayer(true, -1.f);
		auto Ozen   = Ctrl.SpawnActor( 40, "0040Ozen",  true,  1.f);
		auto Jiruo  = Ctrl.SpawnActor(140, "0140Jiruo", true, -1.f);
		auto Marulk = Ctrl.SpawnActor(180, "0180Marulk");
		Ozen.PlayAnimNo = 10;
		Marulk.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 15, n"EvCam30_C1");
		Ctrl.CreateSwitcher(2, 11, n"EvCam12_C1");
		Ctrl.CreateSwitcher(3, 10, n"EvCam11_C1");
		Ctrl.CreateSwitcher(4, 15, n"EvCam10_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Ozen);
		Ctrl.BindSwitcher(1, Jiruo);
		Ctrl.BindSwitcher(2, Player);
		Ctrl.BindSwitcher(3, Marulk);

		// C001 ---------------------------------------------------------------
		Adv.PlayBgm(32); // Mysterious

		Ctrl.SwitchCamera(1, false);
		Jiruo.LookAt(Ozen, true).PlayAnim(2, 0.f);
		Ozen.LookAt(Jiruo, true);

		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(0.5f);

		pause(); pause(); Adv.FadeIn();

		Msg(4039008); // [Unmovable Sovereign Ozen] ...Oh my, you are.

		// C002 ---------------------------------------------------------------
		Ozen.PlayAnim(11).Facial("Idle.Happy");

		Msg(4039009); // [Unmovable Sovereign Ozen] I'm glad. Have you finally felt like coming to see me?

		// C003 ---------------------------------------------------------------
		Jiruo.Facial("Idle.Painful");
		Ozen.PlayAnim(10).Facial("Idle.Normal");

		Msg(4039010); // [Jiruo] I... It's been a long time, Unmovable Sovereign.

		// C004 ---------------------------------------------------------------
		Jiruo.Facial("Idle.Normal");

		Msg(4039011); // [Unmovable Sovereign Ozen] If you have business with me, I'll hear it in the guest room. Follow me.

		Jiruo.NoLook();
		Ctrl.ExecSeq(SeqOut(Ozen));

		Msg(4039012); // [Jiruo] I understand.

		// C006 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut(1.f);

		// C007 ---------------------------------------------------------------
		Jiruo.SetPos(1.f);
		Ctrl.BindSwitcher(2, Jiruo);
		Ctrl.SwitchCamera(2, false);
		Player.LookAt(Jiruo, true);
		Jiruo.LookAt(Player, true).PlayAnim(0, 0.f);
		Adv.Wait(1.f);
		pause(); pause(); Adv.FadeIn();

		Msg(4039013); // [Jiruo] ...That's right. I'll give you the reward for the cargo haul.

		// C008 ---------------------------------------------------------------
		// Protagonist nods.
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// Settle quest: Gift for the Unmovable Sovereign
		Adv.QuestClear(80);

		// C009 ---------------------------------------------------------------
		// *** No voice *** (situation explanation by the system / delete if unnecessary)

		Msg(4039014); // [Information]{NAME}received a reward item from Jiruo.
		Adv.MsgClose();
		Adv.Wait(1.f);

		// C010 ---------------------------------------------------------------
		Ctrl.SwitchCamera(3);
		Player.LookAt(Ctrl.LookAtCamera(Player.SwitchNo), true);
		Jiruo.Facial("Idle.Problem").LookAt(Ctrl.LookAtCamera(Jiruo.SwitchNo), true);
		Marulk.PlayAnim(1).Facial("Idle.Happy");

		Msg(4039015); // [Marulk] Welcome, Mr. Jiruo. And also{NAME}san.

		// C011 ---------------------------------------------------------------
		Marulk.PlayAnim(0).Facial("Idle.Normal");

		Msg(4039016); // [Marulk] Did you come to see Master?
		Msg(4039017); // [Marulk] Since we saw Jiruo through the telescope, Master has been eagerly waiting.

		// C013 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2);

		Msg_(4039018); // [Jiruo] (Oh?)

		// C014 ---------------------------------------------------------------
		Adv.PlayBgm(30); // Daily Life 3
		Jiruo.Facial("Idle.Normal");

		Msg_(4039019); // [Jiruo] (This kid seems to know me, but were they here when I came before...?)

		// C015 ---------------------------------------------------------------
		Jiruo.Facial("Idle.Surprise_One");

		Msg(4039020); // [Jiruo] ...Ha!!!\nAre you Marulk?!?

		// C016 ---------------------------------------------------------------
		Jiruo.Facial("Idle.Normal");

		Msg(4039021); // [Jiruo] That look surprised me. But if I recall, you are...

		// C017 ---------------------------------------------------------------
		Ctrl.SwitchCamera(3);
		Marulk.PlayAnim(3).Facial("Idle.BitterSmile");
		Ozen.NoLook(true);

		Msg(4039022); // [Marulk] Oh yeah... You know...

		// C018 ---------------------------------------------------------------
		Jiruo.Hide();
		Ozen.Show();
		Ctrl.BindSwitcher(4, Jiruo);
		Ctrl.BindSwitcher(4, Ozen);
		Ctrl.SwitchCamera(4);

		Ozen.PlayAnim(11).Facial("Idle.Happy_EyeOpen");

		Msg(4039023); // [Unmovable Sovereign Ozen] How about it? It suits me, doesn't it?

		// C019 ---------------------------------------------------------------
		Jiruo.SetPos(-1.f);
		Ctrl.ExecSeq(SeqIn(Jiruo, Ozen), SeqLookAt(Ozen, Jiruo));

		Jiruo.PlayAnim(3);
		Ozen.PlayAnim(10).Facial("Idle.Normal");

		Msg(4039024); // [Jiruo] Yes...
		Msg(4039025); // [Unmovable Sovereign Ozen] So? Do you have a souvenir?

		// C021 ---------------------------------------------------------------
		Jiruo.PlayAnim(0).PlayAnim(1, bLoop: false);

		Msg(4039026); // [Jiruo] Yes. I brought various things, Unmovable Sovereign.

		// C022 ---------------------------------------------------------------
		// Popup: bottled
		auto Pic2024 = Ctrl.SpawnPicture(2024, true).In();
		Ozen.PlayAnim(11).Facial("Idle.Happy");

		Msg(4039027); // [Unmovable Sovereign Ozen] Oh? You brought nothing but rare bottled goods.

		// C023 ---------------------------------------------------------------
		Pic2024.Out();
		Ozen.PlayAnim(10).Facial("Idle.Normal");

		Msg(4039028); // [Unmovable Sovereign Ozen] Is this writing from West Beoluska?
		Msg(4039029); // [Unmoveable Sovereign Ozen] I've never seen this one. What does it say?

		Jiruo.PlayAnim(6);

		Msg(4039030); // [Jiruo] I hear it is a sea beast's tongue salt-pickled together with strained liver.
		Msg(4039031); // [Jiruo] I heard you like rare flavors, so I bought some from the caravan ship.

		Jiruo.PlayAnim(1);

		Msg(4039032); // [Jiruo] The jar on the right is said to be a dried insect torso.
		Msg(4039033); // [Unmovable Sovereign Ozen] Hmm... This is completely a drinking snack.

		// C029 ---------------------------------------------------------------
		Ozen.PlayAnim(11).Facial("Idle.Happy_EyeOpen");

		Msg(4039034); // [Unmovable Sovereign Ozen] How about it, want to drink with me? Just a quick gulp.

		// C030 ---------------------------------------------------------------
		Jiruo.StopAnim().PlayAnim(2).Facial("Idle.Painful");
		Ozen.Facial("Idle.Normal");

		Msg(4039035); // [Jiruo] Tomorrow is early too, so please go easy...

		// C031 ---------------------------------------------------------------
		Jiruo.PlayAnim(0).Facial("Idle.Normal");
		Ozen.Facial("Idle.Happy");

		Msg(4039036); // [Unmovable Sovereign Ozen] Of course, I know.

		// C032 ---------------------------------------------------------------
		// Event background: black fill
		auto Pic1012 = Ctrl.SpawnPicture(1012, true).In();

		// *** No voice *** (game guidance by the system / delete if unnecessary)

		Msg(4039037); // [Information] Leaving the two who started sharing drinks,\n{NAME}left the place.
		Msg(4039038); // [Information] The banquet continued until the next day...

		Msg(9001025); // [Information] Jiruo is no longer a supporter.

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// "To Ozen" cleared
		EvCleared(EEventValue::CHR_OZEN);
		EventStatus.EventCleared(140, true);

		// Remove Jiruo from supporters
		Adv.DelEventSupporter();

		Adv.WarpPlayer(n"EvPos12");

		// Update event state
		UpdateEvent();

		// Player control becomes available here, and the series of quests is completed.
		Adv.OnSaveAndEndEvent();
	}

}; // class DeepEvent16
