//*****************************************************************************
//	Map60 city of Orth
//*****************************************************************************
import Scenario.Hello.HelloEventBase;

class HelloEvent60 : HelloEventBase
{
	//*************************************************************************
	//	Loading complete at level start
	//*************************************************************************
	bool OnLevelLoaded(const int EvNo, const bool bIsLoadGame) override
	{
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
		FName EventName = n"";

		// Abyss Gate
		if(Point == 6)
		{
			// MIA_1_004_50Departure
			if(EvNo == 100450) EventName = n"Hello100450_Adv";
		}

		if(EventName != n"")
		{
			OnExecEvent(EventName);
			return true;
		}
		return false;
	}
//*****************************************************************************
//	MIA_1_004 "HelloArc: Departure
//*****************************************************************************
	//*************************************************************************
	//	MIA_1_004_50Departure
	//
	//	[Location]: Orth South District, Wharf Quarter
	//	[Time]: day (= per the original comic, strictly early morning)
	//	[Weather]: sunny
	//
	//	Note: When you arrive at the Wharf Quarter, this event occurs.
	//*************************************************************************
	void Hello100450_Adv()
	{
		Adv.StopBgm(1.5f);
		auto Ctrl = Adv.OnBeginEvent(true, false, true);

		// Character loading
		auto Reg	= Ctrl.SpawnActor( 20, "0020Reg"   , true , -1.f);
		auto Riko	= Ctrl.SpawnActor( 10, "0010Riko"  , true ,  1.f);
		auto Shiggy = Ctrl.SpawnActor(150, "0151Shiggy", false, -1.f);
		auto Nat    = Ctrl.SpawnActor(160, "0161Nat"   , false, -1.f);
		Riko.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
//		Ctrl.SetLightColorToAllActor(FLinearColor(0.9f, 0.7f, 1.0f, 1.f));
		Ctrl.SetLightColorToAllActor(FLinearColor(1.0f, 0.9f, 1.0f, 1.f));
//		Ctrl.SetLightScaleToAllActor(0.8f);

		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvPos99");
		Ctrl.CreateSwitcher(2, 03, n"EvPos99");

		// Bind to camera
		Ctrl.BindSwitcher(1, Riko);
		Ctrl.BindSwitcher(1, Reg);
		Ctrl.BindSwitcher(1, Nat);
		Ctrl.BindSwitcher(1, Shiggy);

		// C001 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);

		// Event background: Wharf Quarter
		auto Pic1008 = Ctrl.SpawnPicture(1008).Show();

		pause(); pause(); Adv.FadeIn();

		Msg(1004234); // [Reg] So, this is where we go down into the Abyss.
		Msg(1004235); // [Riko] If we get Reg to stretch his arm, we should be able to get down somehow.

		Riko.LookAt(Reg);
		Reg.LookAt(Riko);

		Msg(1004236); // [Reg] Hey Riko, are you ready to go?

		int sel = Choice(
			// [Choice 1] I still need to get ready.
			1004237,
			// [Choice 2] Of course, I'm ready!
			1004238
		);

		// C007 ---------------------------------------------------------------
		// [Choice 1] I still need to get ready.
		if(sel == 0)
		{
			Riko.PlayAnim(5, 0.5f, false);

			Msg(1004239); // [Riko] I still need to get ready.
			Msg(1004240); // [Reg] Understood, let's hurry up and get ready.

			Adv.OnEndEvent();
			Adv.RecallPanel();
			return;
		}

		// C010 ---------------------------------------------------------------
		// [Choice 2] Of course, I'm ready!

		Riko.Facial("Idle.HAppy").PlayAnim(4, 0.5f, false);

		Msg(1004241); // [Riko] Of course, I'm ready!
		Msg(1004242); // [Reg] Got it. Then I'll go get ready to descend into the Abyss.

		// C013 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Reg));

		// C014 ---------------------------------------------------------------
		Riko.Facial("Idle.Normal").StopAnim();
		Ctrl.ExecSeq(SeqIn(Shiggy, Riko), SeqLookAt(Riko, Shiggy));

		Msg(1004243); // [Shiggy] Do you have a plan for a route to dive the Abyss?

		Riko.Facial("Idle.Happy_EyeOpen");

		Msg(1004244); // [Riko] For now, the destination I have in mind is Seeker Camp, at the end of the 2nd Layer.
		Msg(1004245); // [Riko] I plan to ask the guardian there things like where they found Mom's sealed letter.

		Shiggy.Facial("Idle.Happy_EyeOpen").PlayAnim(4, 0.3f, false);

		Msg(1004246); // [Shiggy] Then first, you should aim to enter the 2nd Layer, the Forest of Temptation.

		Shiggy.Facial("Idle.Angry");

		Msg(1004247); // [Shiggy] If a Red Whistle descends that far, no pursuers will come...
		Msg(1004248); // [Shiggy] Both going and returning become extremely difficult... so it is treated as suicide.

		// C017 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Shiggy));
		Shiggy.SetPos(-1.f, false).StopAnim(0.f);
		Nat.Facial("Idle.Angry");
		Adv.PlayBgm(35); // farewell

		Ctrl.ExecSeq(SeqIn(Nat, Riko), SeqIn(Shiggy, Nat), SeqLookAt(Riko, Nat));

		Msg(1004249); // [Nat] ...Hey! Forget that, there's something we really need to talk about!
		Msg(1004250); // [Riko] Nat?

		Nat.NoLook().Facial("Idle.Sad").PlayAnim(3);

		Msg(1004251); // [Nat] Ah, um, Riko. I...

//ToDo Crying face
		Nat.NoLook().Facial("Idle.Sleep").PlayAnim(11);

		Msg(1004252); // [Nat] Huh... damn it...

		Riko.Facial("Idle.Happy_EyeOpen");
		Shiggy.LookAt(Riko);

		Msg(1004253); // [Riko] Nat...don't cry...
		Msg(1004254); // [Riko] It's all right! Even if... we never see each other again...
		Msg(1004255); // [Riko] Because we're connected through the Abyss... even if you're up above... even if you're beyond the cursed Abyss...

		Riko.Facial("Idle.Sad_Close").PlayAnim(17, 0.5f, false).WaitAnime();
//ToDo crying-laughing face
		Riko.Facial("Idle.Sad").PlayAnim(2);
		Shiggy.Facial("Idle.Happy_EyeOpen");

		Msg(1004256); // [Riko] We're connected by the Abyss!
		Msg(1004257); // [Riko] Even that I lived here! I won't forget!
		Msg(1004258); // [Riko] So it'll be okay!!!

//ToDo crying-laughing face
		Adv.StopBgm();

		Nat.Facial("Idle.Normal").PlayAnim(0).LookAt(Riko);

		Msg_(1004259);// [Nat] ......

		Riko.Facial("Idle.Sad").PlayAnim(0);

		Msg(1004260); // [Riko] *sniffle* What now?

		Nat.PlayAnim(1);

		Msg(1004261); // [Nat] There you go again.

		Shiggy.PlayAnim(4, 0.3f, false);

		Msg(1004262); // [Shiggy] Yes. There she goes again.

		Riko.Facial("Idle.Sad_Close").PlayAnim(17, 0.5f, false).WaitAnime();
//ToDo crying-laughing face
		Riko.Facial("Idle.Happy_EyeOpen").PlayAnim(18);

		Msg(1004263); // [Riko] That's right!!! It had already begun!!!

		// C028 ---------------------------------------------------------------
		Adv.MsgClose();
		Adv.BlackFadeOut(1.5f);
		Ctrl.DestroyPicture(Pic1008);

		Riko.Facial("Idle.Happy_EyeOpen").PlayAnim(19);
		Reg.Facial("Idle.Happy_EyeOpen").PlayAnim(11, 0.f);
		Nat.Facial("Idle.Happy_EyeOpen").PlayAnim(0, 0.f);
		Shiggy.Facial("Idle.Happy_EyeOpen").StopAnim(0.f).PlayAnim(0, 0.f);

		Riko.SetPos(1.f);
		Reg.SetPos(1.f, false).Show();

		// C029 ---------------------------------------------------------------
		Ctrl.BindSwitcher(2, Riko);
		Ctrl.BindSwitcher(2, Reg);
		Ctrl.BindSwitcher(2, Nat);
		Ctrl.BindSwitcher(2, Shiggy);
		Ctrl.SwitchCamera(2, false);

		// Event background: Wharf Quarter2(From below)
		auto Pic1011 = Ctrl.SpawnPicture(1011).Show();

		Reg.LookAt(Nat, true);
		Adv.Wait(1.f);
		pause(); pause(); Adv.FadeIn(1.5f);

		Msg(1004264); // [Shiggy] Be careful! It's okay to come right back...
		Msg(1004265); // [Nat] I’m counting on you to take care of Riko!
		Msg(1004266); // [Reg] Roger! You guys take care.
		Msg(1004267); // [Riko] Thanks you two!

		Riko.PlayAnim(20, 0.5f, false);

		Msg(1004268); // [Riko] Well then! I’m off!!!

		Adv.MsgClose();
		Adv.BlackFadeOut();

		Ctrl.DestroyPicture(Pic1011);

		// MIA_1_004_51 to
		SetEventNo(100451);

		// Make Reg a supporter
		Adv.AddEventSupporter(2);

		Adv.GI.PlayMapNo = 4;
		Adv.OnChangeMap(3);
	}

}; // class HelloEvent60
