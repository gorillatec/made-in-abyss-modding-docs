//*****************************************************************************
//	Map18 2nd Layer / Edge of the Abyss
//
//	MIA_1_009 "Hello" arc: Survival Training
//*****************************************************************************
import Scenario.Hello.HelloEventBase;
import Core.ASBossFieldActor;

class HelloEvent18 : HelloEventBase
{
//*****************************************************************************
//	Common process
//*****************************************************************************
	//*************************************************************************
	//	variable
	//*************************************************************************
	private bool bPendingQuest = false;
	//*************************************************************************
	//	Setup at level start
	//*************************************************************************
	void OnLevelSetup(const int EvNo) override
	{
		// Random placement prohibited
		Adv.bStopRandomSpawn = true;

		// MIA_1_009_40Clear the survival training
		if(EvNo == 100940)
		{
			// Add enemy sublevel loading
			LoadEnemiesLevel("_H100940");
			// Sublevel loading
			Adv.LoadSubLevels(SubLevelList);
		}
	}
	//*************************************************************************
	//	Loading complete at level start
	//*************************************************************************
	bool OnLevelLoaded(const int EvNo, const bool bIsLoadGame) override
	{
		// MIA_1_009_10Survival training
		if(EvNo == 100910)
		{
			Hello100910_TalkOzen();
			return true;
		}

		// Update event state
		UpdateEvent();

		return false;
	}
	//*************************************************************************
	//	Update event state
	//*************************************************************************
	void UpdateEvent() override
	{
		const int EvNo = GetEventNo();

		// Ottobas dung
		EnableCollisionFromFindTag(n"EvOttobusFecal", EvNo >= 100940, bSetHidden: true);
		// Mail Balloon
		EnableCollisionFromFindTag(n"EvBulletinShip", EvNo >= 100930, bSetHidden: true);

		// Update event state
		UpdateEventState();
		// Exclamation mark and collision settings
		UpdateCautionAndCollision();
	}
	//*************************************************************************
	//	Exclamation mark and collision settings
	//*************************************************************************
	void UpdateCautionAndCollision()
	{
		const int EvNo = GetEventNo();

		// MIA_1_009_40Clear the survival training
		if(EvNo == 100940)
		{
			// Ottobas dung
			EnableCollisionFromFindTag(
				n"EvOverlap_H100940", !Adv.IsClearedQuest(21), EMIACautionEnum::Main, true, 21
			);
			// Position to burn Ottobas dung
			EnableCollisionFromFindTag(
				n"EvOverlap_H100941",
				Adv.IsClearedQuest(21) && !Adv.bNotSaveInEvent,
				EMIACautionEnum::Main, true, 22
			);
		}
	}
	//*************************************************************************
	//	Special event
	//*************************************************************************
	bool OnExtraEvent(const int EvNo, const EExEventType EventType, const int ID) override
	{
		if(Super::OnExtraEvent(EvNo, EventType, ID)) return true;
		if(!Adv.bIsLevelInitialized) return false;

		if(EventType == EExEventType::QUEST_UPDATE)
		{
			// Survival Training 7 "Let's observe the Valley Croaker with the monocular."
			if(!Adv.IsClearedQuest(19) && Adv.GI.GetFlagManager().IsReleasedCollectMonsterInfo(1190))
			{
				// Quest achieved: Survival Training 7
				Adv.QuestAchieved(19);
			}

			// Whether there is a survival training quest that can be settled
			for(int i = 13 ; i <= 21 ; ++ i)
			{
				if(!Adv.IsClearedQuest(i) && Adv.CanClearQuest(i))
				{
					OnExecEvent(n"QuestClear");
					return true;
				}
			}

			return false;
		}
		// Craft and cooking complete
		else if(EventType == EExEventType::SYNTHESIZED)
		{
			// Survival Training 3 "Let's make a machete."
			if(!Adv.IsClearedQuest(15))
			{
				auto WeaponKind = MIADatabase::GetItemWeaponKind(ID);
				if(WeaponKind == EWeaponKind::WK_Machete)
				{
					// Quest achieved: Survival Training 3
					Adv.QuestAchieved(15);
				}
			}
			// Survival Training 6 "Let's cook."
			if(!Adv.IsClearedQuest(18))
			{
				if(MIADatabase::IsCuisineItem( ID ))
				{
					// Quest achieved: Survival Training 6
					Adv.QuestAchieved(18);
				}
			}
		}
		// Burned Ottobas dung
		else if(EventType == EExEventType::BAKED_FECES)
		{
			Adv.PlayGameBgm(9); // generic battle
			EnableCollisionFromFindTag(n"EvOverlap_H100941", false);

			// Player-attacking enemies disabled
			SetRaidEnable(false);
			// Mail Balloon save prohibited
			Adv.bNotSaveInEvent = true;
			ShowBossWall(n"BossField_H100940");
		}

		return false;
	}
	//*************************************************************************
	//	Map transition event
	//*************************************************************************
	bool TravelEvent(const int EvNo, const int MapNo, const FString& Overlaped) override
	{
		// MIA_1_009_20Old Man Zapo watching over survival training (day 3)
		// MIA_1_009_30Old Man Zapo watching the survival training (day 5)
		// MIA_1_009_40Clear the survival training
		if(EvNo >= 100920 && EvNo <= 100940)
		{
			OnExecEvent(n"Hello100920_TravelEvent");
			return true;
		}

		return false;
	}
	//*************************************************************************
	//	Enemy death in territory
	//*************************************************************************
	void OnEnemyDeathEvent(const int EvNo, const FName Tag, const int EnemyID) override
	{
		// While quest Survival Training 8 is accepted
		if(!Adv.IsClearedQuest(20) && (EnemyID >= 1190 && EnemyID <= 1192))
		{
			Adv.SetQuestValue(20, 0);
			if(Adv.GI.GetOrderQuestWork(20, 0) == 3)
			{
				Adv.QuestAchieved(20);
				if(!Adv.bIsPlayEvent) OnExtraEvent(EvNo, EExEventType::QUEST_UPDATE, 0);
				else bPendingQuest = true;
			}
		}
		// While quest Survival Training 10 is accepted
		if(Tag == n"Hello100940") OnExecEvent(n"Hello100940_Adv");
	}
//*****************************************************************************
//	MIA_1_009 "Hello" arc: Survival Training
//*****************************************************************************
	//*************************************************************************
	//	MIA_1_009_10Survival training
	//
	//	[Location]: Abyss 2nd Layer, deeper past Seeker Camp (survival training)
	//	Time: Daytime (actually dark, so night?)
	//	[Weather]: unspecified (sunny)
	//
	//	Note: Ozen stands where survival training occurs, and
	//	 When you talk to them, this event occurs.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Ozen conversation
	//
	//	Note: Ozen stands where survival training occurs, and
	//	 When you talk to them, this event occurs.
	//-------------------------------------------------------------------------
	void Hello100910_TalkOzen()
	{
		auto Ctrl = Adv.OnBeginEvent();

//In the original, Ozen wears cave raiding clothes

		// Character loading
		auto Riko  = Ctrl.SpawnActor(10, "0010Riko", true, -1.4f);
		auto Reg   = Ctrl.SpawnActor(20, "0020Reg" , true, -1.f, false);
		auto Ozen  = Ctrl.SpawnActor(40, "0041Ozen", true,  1.f, false);
		auto RikoB = Ctrl.SpawnActor(11, "0010Riko", true,  1.f);
		auto RegB  = Ctrl.SpawnActor(21, "0020Reg" , true, -1.f);
		Riko.PlayAnimNo = 0;
		Ozen.PlayAnimNo = 0;
		RikoB.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 15, n"EvCam_H100910_C1");
		Ctrl.CreateSwitcher(2, 10, n"EvCam_H100910_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Riko);
		Ctrl.BindSwitcher(1, Reg);
		Ctrl.BindSwitcher(1, Ozen);
		Ctrl.BindSwitcher(2, RikoB);
		Ctrl.BindSwitcher(2, RegB);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Riko.LookAt(Ozen);
		Reg.LookAt(Ozen, true);
		Ozen.LookAt(Riko, true);
		Adv.Wait(0.5f);
		pause(); pause(); Adv.FadeIn();

		Msg(1009001); // [Unmoveable Sovereign Ozen] ...This is the place. Let's see you survive here for 10 days.
		Msg(1009002); // [Unmovable Sovereign Ozen] Well, it's what you'd call "survival training." Are you ready?
		int sel = Choice(
			// [Choice 1] Can you give me a moment?
			1009003,
			// [Choice 2] Yes, I'm ready.
			1009004
		);

		// [Choice 1] Can you give me a moment?
		if(sel == 0)
		{

			Riko.Facial("Idle.Sad");

			Msg(1009005); // [Riko] Please wait a moment. Um... once this training starts, it can't be interrupted, right?
			Msg(1009006); // [Unmovable Sovereign Ozen] Hmm? Did you think you could quit?
			Msg(1009007); // [Riko] Then please give us just a little more time to prepare!
			Msg(1009008); // [Unmovable Sovereign Ozen] Fine, I guess so.

			Adv.OnEndEvent();
			Adv.OnChangeMap(15);
			return;
		}
		// [Choice 2] Yes, I'm ready.
		else
		{
			Riko.Facial("Idle.Angry").PlayAnim(4, 0.5f, false);
			Riko.LookAt(Reg);

			Msg(1009009); // [Riko] Yes, I'm ready. Reg, you're... okay too, right?

			Reg.Facial("Idle.Angry").PlayAnim(4, 0.2f, false);
			Reg.LookAt(Riko);

			Msg(1009010); // [Reg] Yes. No problem.
		}

		// C001 ---------------------------------------------------------------
		Riko.Human.RefAnimAI.LookAtInterpSpeed = 2.f;
		Reg.Human.RefAnimAI.LookAtInterpSpeed = 2.f;
		Riko.Facial("Idle.Normal").StopAnim().PlayAnim(0).LookAt(Ozen);
		Reg.Facial("Idle.Normal").StopAnim().PlayAnim(0).LookAt(Ozen);
		Ozen.PlayAnim(1);

		Msg(1009011); // [Unmovable Sovereign Ozen] This place is somewhere beyond Seeker Camp. Far from the Abyss's pit, the outer edge of the Abyss, so to speak.
		Msg(1009012); // [Unmovable Sovereign Ozen] Here, there's no worry of other Cave Raiders finding us, nor of help arriving. It's perfect for training.
		Msg(1009013); // [Reg] I see.

		Ozen.Facial("Idle.Happy_EyeOpen").PlayAnim(2);

		Msg(1009014); // [Unmovable Sovereign Ozen] Perhaps because even the force field's light doesn't reach here, the creatures are mostly docile too.
		Msg(1009015); // [Unmovable Sovereign Ozen] Even so, they can see in the dark, so keep your guard up.

		Ozen.PlayAnim(0);

		Msg(1009016); // [Unmovable Sovereign Ozen] Well then, I'm heading back now.
		Msg(1009017); // [Riko] Eh...?

		Ozen.Facial("Idle.Normal");

		Msg(1009018); // [Unmovable Sovereign Ozen] I told you earlier. It's survival training. Show me you can survive 10 days with only the gear you have now.
		Msg(1009019); // [Unmovable Sovereign Ozen] One other thing.
		Msg(1009020); // [Unmovable Sovereign Ozen] Be sure you don't go beyond that pillar tree. I'll consider that as trying to escape from training.

		// C007 ---------------------------------------------------------------
		Riko.Human.RefAnimAI.LookAtInterpSpeed = 5.f;
		Reg.Human.RefAnimAI.LookAtInterpSpeed = 5.f;
		Reg.PlayAnim(4, 0.2f, false);

		Msg(1009021); // [Reg] Roger.

		Ozen.Facial("Idle.Happy_EyeOpen").PlayAnim(1);

		Msg(1009022); // [Unmovable Sovereign Ozen] Do your best to protect that child so she doesn't go back to being a corpse.
		Adv.MsgHide();
		Adv.BlackFadeOut();

		// C009 ---------------------------------------------------------------
		Adv.Wait(1.f);
		Ctrl.SwitchCamera(2);
		RikoB.Facial("Idle.Angry");
		Adv.FadeIn();
		RikoB.LookAt(RegB).PlayAnim(2);
		RegB.LookAt(RikoB);

		Msg(1009023, 11); // [Riko] Let's do our best, Reg! We have to get Ozen to acknowledge us...!

		RegB.Facial("Idle.Angry").PlayAnim(1);

		Msg(1009024, 21); // [Reg] Yeah. Let's do it, Riko!

		// Settle quest: Edge of the Abyss
		Adv.QuestClear(12);

		// Accept quest: Survival Training 1
		Adv.QuestOrders(13);
		// Accept quest: Survival Training 2
		Adv.QuestOrders(14);
		// Accept quest: Survival Training 3
		Adv.QuestOrders(15);
		// Accept quest: Survival Training 4
		Adv.QuestOrders(16);

		// Settle quest: Survival Training 1
		if(Adv.CanClearQuest(13)) Adv.QuestClear(13, false);
		// Settle quest: Survival Training 2
		if(Adv.CanClearQuest(14)) Adv.QuestClear(14, false);

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// MIA_1_009_20 to
		SetEventNo(100920);

		if(GetSupporter(1) != nullptr) GetSupporter(1).ShowAndTeleport(FindTargetPoint(n"SuppoterFromSt15_0_0"));

		// Update event state
		UpdateEvent();

		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	MIA_1_009_20Old Man Zapo watching over survival training (day 3)
	//
	//	[Location]: Abyss 2nd Layer, deeper past Seeker Camp (survival training)
	//	Time: Daytime (actually dark, so night?)
	//	[Weather]: unspecified (sunny)
	//
	//	Note: It is assumed this event occurs seamlessly during survival training.
	//	- In the original comic it is "day 3", so in the game,
	//	 It would be good if it occurs after the day-crossing process some number of times.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	Scenario control: confine to the map
	//-------------------------------------------------------------------------
	void Hello100920_TravelEvent()
	{
		auto Ctrl = Adv.OnBeginEvent(false, false, true);

		Msg(1009025); // [Riko] ...No! If we leave here, it'll mean we ran from Ozen's training!

		Adv.OnEndEvent(false);
		Adv.GimmickReOverlaped();
	}
	//*************************************************************************
	//	MIA_1_009_20Old Man Zapo watching over survival training (day 3)
	//
	//	[Location]: Abyss 2nd Layer, deeper past Seeker Camp (survival training)
	//	Time: Daytime (actually dark, so night?)
	//	[Weather]: unspecified (sunny)
	//*************************************************************************
	void Hello100920_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Riko = Ctrl.SpawnActor( 10, "0010Riko", true ,  1.f);
		auto Reg  = Ctrl.SpawnActor( 20, "0020Reg" , true , -1.f);
		auto Zapo = Ctrl.SpawnActor(200, "0200Zapo", true , -1.5f);
		auto Ozen = Ctrl.SpawnActor( 40, "0041Ozen", false,  1.f);
		Riko.PlayAnimNo = 3;
		Ozen.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam_H100920_C1");
		Ctrl.CreateSwitcher(2, 15, n"EvPos99");

		// Bind to camera
		Ctrl.BindSwitcher(1, Riko);
		Ctrl.BindSwitcher(1, Reg);
		Ctrl.BindSwitcher(2, Ozen);
		Ctrl.BindSwitcher(2, Zapo);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Riko.Facial("Idle.Sad_Close");
		Reg.LookAt(Riko, true);
		pause(); pause(); Adv.FadeIn();

		// Settle quest
		for(int i = 13 ; i <= 16 ; ++ i)
		{
			if(Adv.CanClearQuest(i)) Adv.QuestClear(i, false);
		}

		Msg(1009026); // [Riko] ...Phew. There's still a long way to go.

		Reg.PlayAnim(4, 0.2f, false);

		Msg(1009027); // [Reg] Yeah. Let's do our best, Riko.

		Adv.MsgClose();
		Adv.MuteEnvSound();
		Adv.BlackFadeOut();

		// C007 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2, false);

		// Event background: where Old Man Zapo is
		auto Pic1013 = Ctrl.SpawnPicture(1013).Show();

		Zapo.LookAtCamera(true);
		Adv.Wait(1.f);
		pause(); pause(); Adv.FadeIn();

		Msg(1009028); // [Unmovable Sovereign Ozen] ...How about it?

		// C010 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqIn(Ozen, Zapo), SeqLookAt(Zapo, Ozen));

		Msg(1009029); // [Old Man Zapo] Yeah. Riko has guts, but...

		Zapo.PlayAnim(5, 0.5f, false);

		Msg(1009030); // [Old Man Zapo] Her body can't keep up with what she wants to do.
		Msg(1009031); // [Old Man Zapo] Reg too. His body can really take a hit, but...
		Msg(1009032); // [Old Man Zapo] He's always getting scared and is slow to decide. Even though he's a mechanical doll.
		Msg_(1009033);// [Unmovable Sovereign Ozen] ...

		Ozen.Facial("Idle.Sleep").PlayAnim(3);

		Msg(1009034); // [Unmovable Sovereign Ozen] They are so helpless.

		// Accept quest: Survival Training 5
		Adv.QuestOrders(17);
		// Accept quest: Survival Training 6
		Adv.QuestOrders(18);
		// Accept quest: Survival Training 7
		Adv.QuestOrders(19);
		// Accept quest: Survival Training 8
		Adv.QuestOrders(20);

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// MIA_1_009_30 to
		SetEventNo(100930);

		// Cannot control the display unless we return here
		Adv.PC.HideInSequence(false);

		// Update event state
		UpdateEvent();

		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	MIA_1_009_30Old Man Zapo watching the survival training (day 5)
	//
	//	[Location]: Abyss 2nd Layer, deeper past Seeker Camp (survival training)
	//	Time: Daytime (actually dark, so night?)
	//	[Weather]: unspecified (sunny)
	//*************************************************************************
	void Hello100930_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent(true, false, true);

		// Character loading
		auto Riko = Ctrl.SpawnActor( 10, "0010Riko", true ,  1.f);
		auto Reg  = Ctrl.SpawnActor( 20, "0020Reg" , true , -1.f);
		auto Zapo = Ctrl.SpawnActor(200, "0200Zapo", true , -1.5f);
		auto Ozen = Ctrl.SpawnActor( 40, "0041Ozen", false,  1.f);
		Riko.PlayAnimNo = 0;
		Ozen.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam_H100930_C1");
		Ctrl.CreateSwitcher(2, 15, n"EvPos99");

		// Bind to camera
		Ctrl.BindSwitcher(1, Riko);
		Ctrl.BindSwitcher(1, Reg);
		Ctrl.BindSwitcher(2, Ozen);
		Ctrl.BindSwitcher(2, Zapo);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Reg.LookAt(Riko, true);
		Riko.Facial("Idle.Amazed");
		pause(); pause(); Adv.FadeIn();

		// Settle quest
		for(int i = 17 ; i <= 20 ; ++ i)
		{
			if(Adv.CanClearQuest(i)) Adv.QuestClear(i, false);
		}

		Riko.PlayAnim(11);

		Msg(1009035); // [Riko] ...Whew. Finally about halfway, I guess.

		Reg.PlayAnim(4, 0.2f, false);

		Msg(1009036); // [Reg] Yeah. Let's try even harder, Riko.

		Adv.MsgClose();
		Adv.MuteEnvSound();
		Adv.BlackFadeOut();

		// C008 ---------------------------------------------------------------
		Ctrl.SwitchCamera(2, false);

		// Event background: where Old Man Zapo is
		auto Pic1013 = Ctrl.SpawnPicture(1013).Show();

		Zapo.LookAtCamera(true);
		Adv.Wait(1.f);
		pause(); pause(); Adv.FadeIn();

		Msg(1009037); // [Unmovable Sovereign Ozen] ...Are you feeling a little better?

		Ctrl.ExecSeq(SeqIn(Ozen, Zapo), SeqLookAt(Zapo, Ozen));

		Msg(1009038); // [Old Man Zapo] I wonder. A young body and a weak heart won't change so soon.

		Zapo.PlayAnim(1);

		Msg(1009039); // [Old Man Zapo] However...
		Msg(1009040); // [Old Man Zapo] Just as you say, those kids improve remarkably at what they're good at.
		Msg(1009041); // [Old Man Zapo] Well, since there happen to be two of you, it'd be good if you could watch each other's backs.
		Msg_(1009042);// [Unmovable Sovereign Ozen] ...

		// Accept quest: Survival Training 9
		Adv.QuestOrders(21);
		// Accept quest: Survival Training 10
		Adv.QuestOrders(22);

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// Sublevel loading
		SubLevelList.Empty();
		LoadEnemiesLevel("_H100940");
		Adv.LoadSubLevels(SubLevelList);
		Adv.WaitSubLevelLoading();
		
		// Cannot control the display unless we return here
		Adv.PC.HideInSequence(false);

		// MIA_1_009_40 to
		SetEventNo(100940);

		// Update event state
		UpdateEvent();

		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	MIA_1_009_40Clear the survival training
	//
	// 	[Location]: Abyss 2nd Layer, deeper past Seeker Camp (survival training)
	//	Time: Daytime (actually dark, so night?)
	//	[Weather]: unspecified (sunny)
	//*************************************************************************
	void Hello100940_Adv()
	{
		if(!IsAliveAndIdle()) return;
		auto Ctrl = Adv.OnBeginEvent();

		UnloadEnemiesLevel("_H100940");

		// Character loading
		auto Riko   = Ctrl.SpawnActor( 10, "0010Riko", true ,  1.f);
		auto Reg    = Ctrl.SpawnActor( 20, "0020Reg" , true , -1.f);
		Riko.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam_H100940_C1");

		// Bind to camera
		Ctrl.BindSwitcher(1, Riko);
		Ctrl.BindSwitcher(1, Reg);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);
		Riko.Facial("Idle.Happy");
		Reg.LookAt(Riko, true);
		pause(); pause(); Adv.FadeIn();

		Riko.PlayAnim(1);

		Msg(1009043); // [Riko] ...We did it!

		Riko.Facial("Idle.BitterSmile").LookAt(Reg);

		Msg(1009044); // [Riko] Finally, 10 days have passed, Reg.

		Reg.Facial("Idle.Sleep").PlayAnim(3);

		Msg(1009045); // [Reg] Phew. Well then... let's go back to Seeker Camp, Riko...

		// Settle quest: Survival Training 10
		Adv.QuestClear(22);

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// MIA_1_009_41 to
		SetEventNo(100941);

		Adv.OnChangeMap(16);
	}
	//*************************************************************************
	//	Settle quest
	//*************************************************************************
	void QuestClear()
	{
		const int EvNo = GetEventNo();

		// MIA_1_009_20Old Man Zapo watching over survival training (day 3)
		if(EvNo == 100920 && CanClearAllQuest(13, 16))
		{
			Hello100920_Adv();
			return;
		}
		// MIA_1_009_30Old Man Zapo watching the survival training (day 5)
		else if(EvNo == 100930 && CanClearAllQuest(17, 20))
		{
			Hello100930_Adv();
			return;
		}

		Adv.OnBeginEvent(false, bSkipMute: true);
		pause();

		for(int i = 13 ; i <= 21 ; ++ i)
		{
			if(Adv.CanClearQuest(i))
			{
				Adv.QuestClear(i, false);
				break;
			}
		}

		// Update event state
		UpdateEvent();

		Adv.OnEndEvent(false);

		// There is a pending quest
		if(bPendingQuest)
		{
			bPendingQuest = false;
			OnExtraEvent(EvNo, EExEventType::QUEST_UPDATE, 0);
		}
	}
	//*************************************************************************
	//	Whether all specified quests can be settled
	//*************************************************************************
	private bool CanClearAllQuest(const int StartID, const int EndID)
	{
		for(int i = StartID ; i <= EndID ; ++ i)
		{
			if(!(Adv.CanClearQuest(i) || Adv.IsClearedQuest(i))) return false;
		}
		return true;
	}

}; // class HelloEvent18
