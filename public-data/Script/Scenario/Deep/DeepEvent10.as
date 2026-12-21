//*****************************************************************************
//	Map10 2nd Layer / Forest of Temptation
//
//	MIA_2_007 "Deep" arc: Best Friend 6
//*****************************************************************************
import Scenario.Deep.DeepEventBase;

class DeepEvent10 : DeepEventBase
{
//*****************************************************************************
//	Common process
//*****************************************************************************
	//*************************************************************************
	//	Setup at level start
	//*************************************************************************
	void OnLevelSetup(const int EvNo) override
	{
		// MIA_2_007_40Before clearing Report on the primeval creatures and Tiare
		// Prohibit random Corpse-weeper placement
		if(EvNo <= 200740) Adv.bStopRandomSpawn = true;

		// Add enemy sublevel loading
		LoadEnemiesLevel("_D");
		// Sublevel loading
		Adv.LoadSubLevels(SubLevelList);
	}
	//*************************************************************************
	//	Loading complete at level start
	//*************************************************************************
	bool OnLevelLoaded(const int EvNo, const bool bIsLoadGame) override
	{
		// MIA_2_007_11Decide to search for Tiare
		if(EvNo == 200711)
		{
			OnExecEvent(n"Deep200711_C001_Seq");
			return true;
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

		// MIA_2_007_20"Discover a dangerous primeval creature"
		if(EvNo == 200720) EnableCollisionFromFindTag(n"EvOverlap_H000011", true, EMIACautionEnum::Main);
	}
	//*************************************************************************
	//	Map transition event
	//*************************************************************************
	bool TravelEvent(const int EvNo, const int MapNo, const FString& Overlaped) override
	{
		// MIA_2_007_20"Discover a dangerous primeval creature"
		if(EvNo == 200720 && MapNo == 1200)
		{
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
		// MIA_2_007_11Decide to search for Tiare
		if(EvNo == 200711) OnExecEvent(n"Deep200711_C003_Adv");
	}
//*****************************************************************************
//	MIA_2_007 "Deep" arc: Best Friend 6
//*****************************************************************************
	//*************************************************************************
	//	MIA_2_007_11Decide to search for Tiare
	//
	//	[Condition]: [Blue Whistle] (full-fledged) or higher -> can dive as far as the 2nd Layer
	//	[Location]: Abyss 2nd Layer, near the entrance
	//	[Time]: day
	//	[Weather]: unspecified (sunny)
	//
	//	Note: This event occurs when you first arrive near the entrance of the Abyss 2nd Layer.
	//*************************************************************************
	//-------------------------------------------------------------------------
	//	C001~(Play sequence)
	//-------------------------------------------------------------------------
	void Deep200711_C001_Seq()
	{
		// Play sequence
		Adv.SequenceSetup(ESoundMode::STOP, true, -1.f);
		Adv.DirectPlaySequence("SEQ_MIA_2_006_40");

		// After sequence play Deep200711_C003_Adv to
	}
	//-------------------------------------------------------------------------
	//	C003~(ADV)
	//-------------------------------------------------------------------------
	void Deep200711_C003_Adv()
	{
		auto Ctrl = Adv.OnBeginEvent();
		Adv.MuteEnvSound();

		// Character loading
		auto Player = Ctrl.SpawnPlayer();
		auto Habolg = Ctrl.SpawnActor(100, "0100Habolg");
		auto Tiare  = Ctrl.SpawnActor(380, "0381Tiare");
		Habolg.PlayAnimNo = 0;
		Tiare.PlayAnimNo = 0;

		// Wait for loading
		Ctrl.WaitLoading();


		// Create switcher
		Ctrl.CreateSwitcher(1, 10, n"EvCam_D200711_C1");
		Ctrl.CreateSwitcher(2, 12, n"EvCam_D200711_C2");
		Ctrl.CreateSwitcher(3, 10, n"EvPos99");

		// Bind to camera
		Ctrl.BindSwitcher(1, Player);
		Ctrl.BindSwitcher(2, Habolg);
		Ctrl.BindSwitcher(3, Tiare);

		// C003 ---------------------------------------------------------------
		// "MIA_2_003_60" "Survival in an unexplored area, part 2"
		// Since the source is a bust-up conversation, one dedicated cut
		// Event background:MIA_2_003_60flashback of "Survival in an unexplored area, part 2"
		Ctrl.SwitchCamera(3, false);

		// Set to daytime
		int AbyssTime = GetAbyssTime();
		Adv.SetAbyssTimeAndReset(11, 0);
		// Character brightness scale
		Ctrl.SetLightColorToAllActor(FLinearColor(0.4f, 0.3f, 0.1f, 1.f));


		auto Pic1068 = Ctrl.SpawnPicture(1068).Show();
		Adv.Wait(2.f);
		Adv.PlayBgm(29); // Daily life 2
		pause(); pause(); Adv.FadeIn();

		Tiare.PlayAnim(4, bLoop: false);

		Msg(2003086); // [Tiare] ...Whenever I see you, you really look like you're enjoying cave raiding.

		Tiare.StopAnim().Facial("Idle.Angry");

		Msg(2003087); // [Tiare] Even in this situation, those feelings don't change?

		// C005 ---------------------------------------------------------------
		// Different cut, because the same picture continuing is boring
		// Event background:MIA_2_003_60separate flashback cut of "Survival in an unexplored area, part 2"

		Tiare.Facial("Idle.Happy");

		Msg(2003088); // [Tiare] I guess this dream cannot be stopped.

		Tiare.Facial("Idle.Normal");

		Msg(2003089); // [Tiare] As I thought, you're someone possessed by the charm of the Abyss.

		Tiare.PlayAnim(5, bLoop: false);

		Msg(2003090); // [Tiare] But I... might be a little different from you.
		Msg(2003091); // [Tiare] Even while cave raiding like this, it still feels like I'm in a dream.

		Tiare.StopAnim().PlayAnim(18);

		Msg(2003092); // [Tiare] I'm worried that when I wake up, I might be in my usual bed...

		Tiare.PlayAnim(0).PlayAnim(5, bLoop: false).Facial("Idle.Happy");

		Msg(2003093); // [Tiare] Haha, isn't it strange?

		Adv.MsgClose();
		Adv.BlackFadeOut(1.f);

		Ctrl.DestroyPicture(Pic1068);

		// Restore the time
		Adv.SetAbyssTimeAndReset(AbyssTime / 100, AbyssTime % 10);
		// Character brightness scale
		Ctrl.SetLightScaleToAllActor(0.5f);

		// C010 ---------------------------------------------------------------
		Ctrl.SwitchCamera(1, false);

		Player.Facial("Idle.Sad");
		Habolg.LookAt(Ctrl.LookAtCamera(Habolg.SwitchNo), true);
		Adv.ResumeEnvSound();
		pause(); pause(); Adv.FadeIn(1.f);

		// Protagonist shows a sad expression. Dejected-feeling acting or something.
		Player.PlayAnim(2);
		Adv.Wait(3.f);

		// C012 ---------------------------------------------------------------
		Player.SetPos(-1.f).Hide();
		Habolg.Facial("Idle.Surprise_One");
		Ctrl.BindSwitcher(2, Player);
		Adv.StopBgm(1.5f);
		Ctrl.SwitchCamera(2);
		Msg(2006038); // [???] Oh?

		// C013 ---------------------------------------------------------------
		Habolg.Facial("Idle.Normal");
		Adv.PlayBgm(41); // for field 1

		Msg(2006039); // [???] Is that...?
		Msg(2006040); // [Habo] Well if it isn't that lost kid from back then!

		// C015 ---------------------------------------------------------------
		Habolg.PlayAnim(1).Facial("Idle.Happy_EyeOpen");

		Msg(2006041); // [Habo] Oh! Not bad!!\nSo you've become a Blue Whistle?

		Habolg.Facial("Idle.Happy");

		Msg(2006042); // [Habo] ...Ah ha ha ha ha!

		Habolg.Facial("Idle.Happy_EyeOpen");

		Msg(2006043); // [Habo] If a junior overtakes them, Nat and Shiggy must be pretty flustered!

		// C018 ---------------------------------------------------------------
		Ctrl.ExecSeq(SeqOut(Habolg));
		Habolg.SetPos(0.8f).PlayAnim(0, 0.f).Facial("Idle.Normal");
		Ctrl.ExecSeq(SeqIn(Player, Habolg), SeqIn(Habolg, Player));

		Msg(2006044); // [Habo] Speaking of...
		Msg(2006045); // [Habo] How's the one who got lost with you back then? You know, the blond.

		// C020 ---------------------------------------------------------------
		// Protagonist looks down
		Adv.MsgClose();
		Player.PlayAnim(14, 0.8f).Facial("Idle.Angry_Close");
		Adv.Wait(2.f);

		// C021 ---------------------------------------------------------------
		Msg(2006046); // [Habo] Hm? What's wrong?

		// C022 ---------------------------------------------------------------
		// Protagonist, acting cue of raising their face and starting to talk.
		Adv.MsgClose();
		Player.PlayAnim(10).Facial("Idle.Talk");
		Adv.Wait(3.f);

		// C023 ---------------------------------------------------------------
//		Adv.MsgClose();
		Adv.BlackFadeOut(1.f);

		// C024 ---------------------------------------------------------------
		Player.PlayAnim(0, 0.f).Facial("Idle.Sad");

		Adv.Wait(1.f);
		pause(); pause(); Adv.FadeIn(1.f);

		Habolg.PlayAnim(4, bLoop: false);

		Msg(2006047); // [Habo] I see...

		// C025 ---------------------------------------------------------------
		Player.Facial("Idle.Normal");
		Habolg.Facial("Idle.Sad");

		Msg(2006048); // [Habo] So they left their whistle and went missing...

		// C026 ---------------------------------------------------------------
		Player.Facial("Idle.Sad");
		Habolg.Facial("Idle.Normal");

		Msg(2006049); // [Habo] It must be tough, but you have no choice but to accept it and move forward.

		// C027 ---------------------------------------------------------------
		Player.Facial("Idle.Normal");
		Habolg.StopAnim().PlayAnim(6);

		Msg(2006050); // [Habo] That's... That's how Cave Raiders endure.

		int sel = Choice(
			// [Choice 1] I'll keep searching for clues!
			2006051,
			// [Choice 2] I won't give up!
			2006052
		);

		// C028 ---------------------------------------------------------------
		// [Choice 1] I'll keep searching for clues!
		if(sel == 0)
		{
			Habolg.PlayAnim(0);

			Msg(2006053); // [Habo] You're going to search for clues? For the blond kid?
		}
		// C029 ---------------------------------------------------------------
		// [Choice 2] I won't give up!
		else
		{
			Habolg.PlayAnim(0);

			Msg(2006054); // [Habo] You're saying you still won't give up? About that blond?
		}

		// C030 ---------------------------------------------------------------
		Msg(2006055); // [Habo] So that means you believe they're still alive even now.
		Msg_(2006056);// [Habo] ...

		// C032 ---------------------------------------------------------------
		Habolg.PlayAnim(4, bLoop: false).Facial("Idle.Happy");

		Msg(2006057); // [Habo] Yeah! That's fine too!!!!

		// C033 ---------------------------------------------------------------
		Habolg.StopAnim().Facial("Idle.Normal");

		Msg(2006058); // [Habo] After all, this is the Abyss. It wouldn't be strange no matter what happens.
		Msg(2006059); // [Habo] It's the ones who refuse to give up who can bring something back from the Abyss!

		// C035 ---------------------------------------------------------------
		// Protagonist, a performance like smiling and then bowing.
		Adv.MsgClose();
		Player.PlayAnim(4, bLoop: false).WaitAnime();

		// C036 ---------------------------------------------------------------
		Msg(2006060); // [Habo] Then again...

		// C037 ---------------------------------------------------------------
		Habolg.PlayAnim(5, bLoop: false).Facial("Idle.Sad");

		Msg(2006061); // [Habo] Not knowing when to quit usually ends up getting you killed!

		// C038 ---------------------------------------------------------------
		Habolg.StopAnim().Facial("Idle.Normal");

		Msg(2006062); // [Habo] The point is balance. Don't forget the courage to retreat at any time.!!

		// C039 ---------------------------------------------------------------
		Habolg.PlayAnim(1).Facial("Idle.Happy_EyeOpen");

		Msg(2006063); // [Habo] Let’s meet again!

		Adv.MsgClose();

		Habolg.PlayAnim(13, bLoop: false);	//Exit walking
		Adv.Wait(2.f);
		Habolg.Hide();

		// MIA_2_007_20 to
		SetEventNo(200720);

		// Update event state
		UpdateEvent();

		// Here, player control becomes available.
		Adv.OnEndEvent();

		// place name display
		Adv.PC.OpenMapNamePlate(Adv.PlayMapNo);
	}

}; // class DeepEvent10
