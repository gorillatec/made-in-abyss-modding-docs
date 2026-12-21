//*****************************************************************************
//	Map15 2nd Layer / Seeker Camp
//
//	MIA_1_008 "Hello" Arc: The Immovable
//*****************************************************************************
import Scenario.Hello.HelloEventBase;

class HelloEvent15 : HelloEventBase
{
//*****************************************************************************
//	Common process
//*****************************************************************************
	//*************************************************************************
	//	Setup at level start
	//*************************************************************************
	void OnLevelSetup(const int EvNo) override
	{
		// Random placement prohibited
		Adv.bStopRandomSpawn = true;
	}
	//*************************************************************************
	//	Loading complete at level start
	//*************************************************************************
	bool OnLevelLoaded(const int EvNo, const bool bIsLoadGame) override
	{
		if(!bIsLoadGame)
		{
	 		if(Adv.GI.PrevMapNo == 13)
	 		{
	 			// Cut because the position is wrong
				// MIA_1_008_10On the way through the Inverted Forest
	 			// if(GetSupporter(1) != nullptr) GetSupporter(1).ShowAndTeleport(FindTargetPoint(n"SuppoterFromSt13_0_0"));
	 		}
	 		else if(Adv.GI.PrevMapNo == 16)
	 		{
				// MIA_1_009_10Survival training
	 			if(GetSupporter(1) != nullptr) GetSupporter(1).ShowAndTeleport(FindTargetPoint(n"SuppoterFromSt16_0_0"));
			}
		}

		// Update event state
		UpdateEvent();

		return false;
	}
	//*************************************************************************
	//	Exclamation mark and collision settings
	//*************************************************************************
	void UpdateCautionAndCollision()
	{
		const int EvNo = GetEventNo();

		// MIA_1_008_10On the way through the Inverted Forest
 		if(EvNo == 100810)
 		{
			EnableCollisionFromFindTag(n"EvOverlap_H100810", true, EMIACautionEnum::Main);
		}
		// MIA_1_008_20Unmovable Sovereign
 		else if(EvNo == 100820)
 		{
			EnableCollisionFromFindTag(n"EvOverlap_H100820", true, EMIACautionEnum::Main);
		}
		// MIA_1_009_10Survival training
		else if(EvNo == 100910)
		{
			EnableCollisionFromFindTag(n"EvOverlap_H000018", true, EMIACautionEnum::Main);
		}
	}
	//*************************************************************************
	//	Overlap event
	//*************************************************************************
	bool OverlapEvent(const int EvNo, const int CallEvNo) override
	{
		// MIA_1_008_10On the way through the Inverted Forest
 			 if(EvNo == 100810 && CallEvNo == 100810) OnExecEvent(n"Hello100810_C001_Seq");
		// MIA_1_008_20Unmovable Sovereign
 		else if(EvNo == 100820 && CallEvNo == 100820) OnExecEvent(n"Hello100820_C001_Seq");

		// Call parent function
		return Super::OverlapEvent(EvNo, CallEvNo);
	}
	//*************************************************************************
	//	Map transition event
	//*************************************************************************
	bool TravelEvent(const int EvNo, const int MapNo, const FString& Overlaped) override
	{
		if(false
			// MIA_1_008_10On the way through the Inverted Forest
			// MIA_1_008_20Unmovable Sovereign
			|| (EvNo >= 100810 && EvNo <= 100820)
			// MIA_1_009_10Survival training
			|| (EvNo == 100910 && MapNo != 1800)
		) {
			InformationEvent(9001002, Overlaped); // [Information] Let's go to the ! location!
			return true;
		}

		return false;
	}
	//*************************************************************************
	//	End sequence play
	//*************************************************************************
	void OnEndSequence(const int EvNo, const int SeqNo) override
	{
		// MIA_1_008_10On the way through the Inverted Forest
			 if(EvNo == 100810) Hello100810_C009_Adv();
		// MIA_1_008_20Unmovable Sovereign
		else if(EvNo == 100820) Hello100820_C010_Adv();
	}
//*****************************************************************************
//	MIA_1_008 "Hello" Arc: The Immovable
//*****************************************************************************
	//*************************************************************************
	//	MIA_1_008_10On the way through the Inverted Forest
	//
	//	[Location]: Abyss 2nd Layer, Inverted Forest (midway)
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: This event occurs when you arrive somewhere midway through the Inverted Forest.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	C001~C008(Play sequence)
	//-------------------------------------------------------------------------
	void Hello100810_C001_Seq()
	{
/*
		Msg(1008001); // [Reg] ...Is the way to Seeker Camp this way?
		Msg(1008002); // [Riko] Yeah. It should be visible soon. I remember it properly.
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklogs(1008001, 1008002);

		// C001~C008(Play sequence)
		Adv.SequenceSetup();
		Adv.DirectPlaySequence("SEQ_MIA_1_008_10");

		// After sequence play Hello100810_C009_Adv to
	}
	//-------------------------------------------------------------------------
	//	C009~C011(ADV)
	//-------------------------------------------------------------------------
	void Hello100810_C009_Adv()
	{
		Adv.PlayBgm(18, 0.3f);	//Music playing in the sequence(Lowered volume)
		auto Ctrl = Adv.OnBeginEvent(EnvVolume: 0.f);

		// Character loading
		auto Marulk = Ctrl.SpawnActor(180, "0180Marulk");
		Marulk.PlayAnimNo = 0;

		Adv.Wait(1.f);

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvPos99");

		// Bind to camera
		Ctrl.BindSwitcher(1, Marulk);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);

		// Event background: telescope room
		auto Pic1016 = Ctrl.SpawnPicture(1016).Show();
		pause(); pause(); Adv.FadeIn();

		Msg(1008003); // [Marulk] ...Master, Master. Something is approaching.
		Msg(1008004); // [Marulk] There are two of them. One is a Red Whistle, but the other... doesn't even seem to be a Cave Raider...
		Msg(1008005); // [Marulk] So, Master. The gondola preparations...

		Marulk.Facial("Idle.Sad").PlayAnim(2, 0.3f);

		Msg(1008006); // [Marulk] Um, Master, you're...?

		// MIA_1_008_20 to
		SetEventNo(100820);

		// Update event state
		UpdateEvent();

		Adv.OnSaveAndEndEvent();
	}
	//*************************************************************************
	//	MIA_1_008_20Unmovable Sovereign
	//
	//	[Location]: Abyss 2nd Layer, Gondola (lower side)
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: When you arrive near the gondola on the lower side of Seeker Camp,
	//	 This event occurs.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	C001~C009(Play sequence)
	//-------------------------------------------------------------------------
	void Hello100820_C001_Seq()
	{
/*
		Msg(1008007); // [Riko] Wow!
		Msg(1008008); // [Reg] So this is... Seeker Camp...!
		Msg(1008009); // [Riko] Whoa...!!
		Msg(1008010); // [Reg] It's in quite a high place...
		Msg(1008011); // [???] Humph.
		Msg(1008012); // [???] So that kid (brat) was still alive.
*/
		Adv.ClearSequenceBacklog();
		Adv.AddSequenceBacklogs(1008007, 1008012);

		// C001~C009(Play sequence)
		Adv.SequenceSetup();
		Adv.DirectPlaySequence("SEQ_MIA_1_008_20");

		// After sequence play Hello100820_C010_Adv to
	}
	//-------------------------------------------------------------------------
	//	C010~C023(ADV)
	//-------------------------------------------------------------------------
	void Hello100820_C010_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();

		// Character loading
		auto Riko  = Ctrl.SpawnActor(10, "0010Riko", true, -1.4f);
		auto Reg   = Ctrl.SpawnActor(20, "0020Reg" , true, -1.f, false);
		auto Ozen  = Ctrl.SpawnActor(40, "0040Ozen", true,  1.f, false);
		auto OzenB = Ctrl.SpawnActor(41, "0040Ozen", true,  0.f);
		Ozen.OffsetYaw = 20.f;			//Face the protagonist with the whole body(So the jaw does not move)
		Riko.PlayAnimNo = 3;
		Ozen.PlayAnimNo = 0;
		OzenB.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Create switcher
		Ctrl.CreateSwitcher(1, 15, n"EvCam_H100820_C1");
		Ctrl.CreateSwitcher(2, 44, n"EvCam_H100820_C1");	//start camera
		Ctrl.CreateSwitcher(3, 45, n"EvCam_H100820_C1");	//Animation target for the start camera

		// Switcher-only look-at
		auto LookTarget1 = Ctrl.LookAtCamera(1, 1);		//LookAtCamera(Switcher number,Target number )

		// Bind to camera
		Ctrl.BindSwitcher(1, Riko);
		Ctrl.BindSwitcher(1, Reg);
		Ctrl.BindSwitcher(1, Ozen);
		Ctrl.BindSwitcher(2, OzenB);

		Ctrl.SwitchCamera(2, false);						//Camera from below Ozen
		Ozen.LookAt(LookTarget1, true);
		Reg.LookAt(Ozen, true).Facial("Idle.Angry");
		Riko.LookAt(Ozen).Facial("Idle.Sad_Close");
		Adv.Wait(0.5f);

		// C010 ---------------------------------------------------------------
		pause(); pause(); Adv.FadeIn(1.0f);

		// Bind to camera
		Ctrl.BindSwitcher(3, OzenB);
		Ctrl.SwitchCamera(3, false, 10.f);					//Camera animation

		Msg(1008013); // [Reg] She's towering!
		Msg(1008014); // [Reg] Isn't that over 2 meters tall...?
		Msg(1008015); // [Reg] That head... how do you slick it to get a hairstyle like that?
		Msg(1008016); // [Reg] On top of that... that White Whistle...
		Msg(1008017); // [Reg] This woman is... a White Whistle... Unmovable Sovereign, "Ozen the Unmoving"!?

		Ctrl.SwitchCamera(1, false);						//Normal Ozen camera
		Riko.Facial("Idle.Sad").PlayAnim(2);




		Msg(1008018); // [Riko] U-Uh! I'm...
		Msg(1008019); // [Unmovable Sovereign Ozen] Hm?
		Msg(1008020); // [Riko] My name is Riko!

		Ozen.Facial("Idle.Happy_EyeOpen");

		Msg(1008021); // [Unmovable Sovereign Ozen] I know... You're Lyza's child, right?
		Msg(1008022); // [Riko] Um... You're Ozen... right!

		Ozen.PlayAnim(3);

		Msg(1008023); // [Unmovable Sovereign Ozen] That's right. I'm Ozen.
		Msg(1008024); // [Unmovable Sovereign Ozen] Well, let's not stand around and talk. Let's go upstairs.

		Riko.Facial("Idle.Painful").PlayAnim(3);

		Msg(1008026); // [Riko] Ughh...

		Reg.LookAt(Riko).Facial("Idle.Sad");

		Msg(1008025); // [Reg] Riko, are you okay?

		Ozen.PlayAnim(0);

		Msg(1008027); // [Unmovable Sovereign Ozen] Oh my, well done enduring the ascent.
		Msg(1008028); // [Unmovable Sovereign Ozen] The Curse is weaker around here, but it must still be hard on children.

//Todo Painful face
		Riko.Facial("Idle.Sad_Close").PlayAnim(21);

		Msg(1008029); // [Riko] Auugh... Bleeeegh...

		Ozen.Facial("Idle.Happy_EyeOpen");

		Msg(1008030); // [Unmovable Sovereign Ozen] Ah, hahaha! How filthy.

		Ozen.Facial("Idle.Normal");

		Msg(1008031); // [Unmovable Sovereign Ozen] ...Oh? The boy is fine, is he?

		Reg.Human.RefAnimAI.LookAtInterpSpeed = 2.f;
		Reg.LookAt(Ozen).Facial("Idle.Normal");

		Msg(1008032); // [Reg] Yeah, I am fine.

		Ozen.Facial("Idle.Happy_EyeOpen");

		Msg(1008033); // [Unmoveable Sovereign Ozen] ...Follow me. Let's hear the story over there.

		// Settle quest: 2nd Layer Journey 4
		Adv.QuestClear(11);

		Adv.MsgClose();
		Adv.BlackFadeOut();

		// MIA_1_008_30 to
		SetEventNo(100830);

		// Update event state
		UpdateEvent();

		Adv.GI.PlayMapNo = 16;
		Adv.OnChangeMap(16, 1);
	}

}; // class HelloEvent15
