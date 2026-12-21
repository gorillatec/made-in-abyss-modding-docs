//*****************************************************************************
//	Map event sample
//*****************************************************************************
import Core.ASEventLevelActor;

//EWBP_DebugMenu into the event number of 100110 Executed when entered
//(LevelSetupin "MIA_1_001_10" because it is loading)

//Map and script binding
//Map's persistent level > BP > Edit class settings on the toolbar > Details > Parent class

class MapEventTestAct : AASEventBase
{
	//*************************************************************************
	//	variable
	//*************************************************************************
	private int LtChrID;
	private int RtChrID;
	private FString LtChrName;
	private FString RtChrName;
	private int CamID;

	private UASPreloadActor TalkRiko;
	private UASPreloadActor TalkRiko2;
	private UASPreloadActor TalkReg;
//	private UASPreloadActor TalkReg2;
	private UASPreloadActor TalkReg3;
	private UASPreloadActor TalkLyza;
	private UASPreloadActor TalkOzen;
	private UASPreloadActor TalkOzen2;
	private UASPreloadActor TalkBondrewd;
	private UASPreloadActor TalkBondrewd2;
	private UASPreloadActor TalkNanachi;
	private UASPreloadActor TalkNanachi2;
	private UASPreloadActor TalkMitty;
	private UASPreloadActor TalkHabolg;
	private UASPreloadActor TalkLaffy;
	private UASPreloadActor TalkBelchero;
	private UASPreloadActor TalkJiruo;
	private UASPreloadActor TalkShiggy;
	private UASPreloadActor TalkShiggy2;
	private UASPreloadActor TalkNat;
	private UASPreloadActor TalkNat2;
	private UASPreloadActor TalkKiyui;
	private UASPreloadActor TalkMarulk;
	private UASPreloadActor TalkMarulk2;
	private UASPreloadActor TalkMarulk3;
	private UASPreloadActor TalkSimred;
	private UASPreloadActor TalkZapo;
	private UASPreloadActor TalkYelme;
	private UASPreloadActor TalkMio;
	private UASPreloadActor TalkPrushka;
//	private UASPreloadActor TalkBeremall;
	private UASPreloadActor TalkUnionMember;
	private UASPreloadActor TalkShopkeeper;
	private UASPreloadActor TalkExchange;
	private UASPreloadActor TalkDechuanga;
	private UASPreloadActor TalkDechuanga2;
	private UASPreloadActor TalkTiare;
	private UASPreloadActor TalkTiare2;
	private UASPreloadActor TalkTiare3;
	private UASPreloadActor TalkTiare4;
	private UASPreloadActor TalkTiare5;
	private UASPreloadActor TalkDorothea;
	private UASPreloadActor TalkDorothea2;
	private UASPreloadActor TalkRaoul;
	private UASPreloadActor TalkRaoul2;
	private UASPreloadActor TalkMeinya;
	private UASPreloadActor TalkHired;
	private UASPreloadActor TalkExotic1;
	private UASPreloadActor TalkExotic2;
	private UASPreloadActor TalkExotic3;
	private UASPreloadActor TalkExotic4;
	private UASPreloadActor TalkExperienced;
	private UASPreloadActor TalkMoonWhistle;
	private UASPreloadActor TalkKanoa;
	private UASPreloadActor TalkKanoa2;
	private UASPreloadActor TalkSeriousWife;
	private UASPreloadActor TalkSerious;
	private UASPreloadActor TalkProfession;
	private UASPreloadActor TalkSolitary;
	private UASPreloadActor TalkOld;
	private UASPreloadActor TalkRobust;
	private UASPreloadActor TalkExotic5;
	private UASPreloadActor TalkPlayerM;
	private UASPreloadActor TalkPlayerF;

	// Indoor character brightness scale
	protected	float RoomDayTimeScale = 0.30f;
	// Indoors(daytime)Character brightness scale for dark places
	protected	float RoomDayTimeScale_Dark = 0.18f;
	// Indoors(night)of character brightness scale
	protected	float RoomNightScale = 0.15f;

	//*************************************************************************
	//	Setup at level start
	//*************************************************************************
	void OnLevelSetup(const int EvNo) override
	{
Print("============== Map Event Test Act");

//		auto Player = Gameplay::GetPlayerPawn(0);

//PreloadTalkActor(FString Name, FString Suffix, FName TargetName, bool bIsLookAt, bool bIsHide);
		TalkRiko        = Adv.PreloadTalkActor("0010Riko"             ,     "EV", n"EvPos010");
		TalkRiko2       = Adv.PreloadTalkActor("0011Riko"             ,     "EV", n"EvPos011");
		TalkReg         = Adv.PreloadTalkActor("0020Reg"              ,     "EV", n"EvPos020");
//		TalkReg2        = Adv.PreloadTalkActor("0021Reg"              ,     "EV", n"EvPos021");
		TalkReg3        = Adv.PreloadTalkActor("0022Reg"              ,     "EV", n"EvPos022");
		TalkLyza        = Adv.PreloadTalkActor("0030Lyza"             ,     "EV", n"EvPos030");
		TalkOzen        = Adv.PreloadTalkActor("0040Ozen"             ,     "EV", n"EvPos040");
		TalkOzen2       = Adv.PreloadTalkActor("0041Ozen"             ,     "EV", n"EvPos041");
		TalkBondrewd    = Adv.PreloadTalkActor("0050Bondrewd"         ,     "EV", n"EvPos050");
		TalkBondrewd2   = Adv.PreloadTalkActor("0051Bondrewd"         ,     "EV", n"EvPos051");
		TalkNanachi     = Adv.PreloadTalkActor("0080Nanachi"          ,     "EV", n"EvPos080");
		TalkNanachi2    = Adv.PreloadTalkActor("0081Nanachi"          ,     "EV", n"EvPos081");
		TalkMitty       = Adv.PreloadTalkActor("0090Mitty"            ,     "EV", n"EvPos090");
		TalkHabolg      = Adv.PreloadTalkActor("0100Habolg"           ,     "EV", n"EvPos100");
		TalkLaffy       = Adv.PreloadTalkActor("0110Laffy"            ,     "EV", n"EvPos110");
		TalkBelchero    = Adv.PreloadTalkActor("0130Belchero"         ,     "EV", n"EvPos130");
		TalkJiruo       = Adv.PreloadTalkActor("0140Jiruo"            ,     "EV", n"EvPos140");
		TalkShiggy      = Adv.PreloadTalkActor("0150Shiggy"           ,     "EV", n"EvPos150");
		TalkShiggy2     = Adv.PreloadTalkActor("0151Shiggy"           ,     "EV", n"EvPos151");
		TalkNat         = Adv.PreloadTalkActor("0160Nat"              ,     "EV", n"EvPos160");
		TalkNat2        = Adv.PreloadTalkActor("0161Nat"              ,     "EV", n"EvPos161");
		TalkKiyui       = Adv.PreloadTalkActor("0170Kiyui"            ,     "EV", n"EvPos170");
		TalkMarulk      = Adv.PreloadTalkActor("0180Marulk"           ,     "EV", n"EvPos180");
		TalkMarulk2     = Adv.PreloadTalkActor("0181Marulk"           ,     "EV", n"EvPos181");
		TalkMarulk3     = Adv.PreloadTalkActor("0182Marulk"           ,     "EV", n"EvPos182");
		TalkSimred      = Adv.PreloadTalkActor("0190Simred"           ,     "EV", n"EvPos190");
		TalkZapo        = Adv.PreloadTalkActor("0200Zapo"             ,     "EV", n"EvPos200");
		TalkYelme       = Adv.PreloadTalkActor("0210Yelme"            ,     "EV", n"EvPos210");
		TalkMio         = Adv.PreloadTalkActor("0220Mio"              ,     "EV", n"EvPos220");
		TalkPrushka     = Adv.PreloadTalkActor("0230Prushka"          ,     "EV", n"EvPos230");
//		TalkBeremall    = Adv.PreloadTalkActor("0240Beremall"         ,     "EV", n"EvPos240");
		TalkUnionMember = Adv.PreloadTalkActor("0300UnionMember"      ,     "EV", n"EvPos300");
		TalkShopkeeper  = Adv.PreloadTalkActor("0310Shopkeeper"       ,     "EV", n"EvPos310");
		TalkExchange    = Adv.PreloadTalkActor("0350ExchangeStaff"    ,     "EV", n"EvPos350");
		TalkDechuanga   = Adv.PreloadTalkActor("0370Dechuanga"        ,     "EV", n"EvPos370");
		TalkDechuanga2  = Adv.PreloadTalkActor("0371Dechuanga"        ,     "EV", n"EvPos371");
		TalkTiare       = Adv.PreloadTalkActor("0380Tiare"            ,     "EV", n"EvPos380");
		TalkTiare2      = Adv.PreloadTalkActor("0381Tiare"            ,     "EV", n"EvPos381");
		TalkTiare3      = Adv.PreloadTalkActor("0382Tiare"            ,     "EV", n"EvPos382");
		TalkTiare4      = Adv.PreloadTalkActor("0383Tiare"            ,     "EV", n"EvPos383");
		TalkTiare5      = Adv.PreloadTalkActor("0384Tiare"            ,     "EV", n"EvPos384");
		TalkDorothea    = Adv.PreloadTalkActor("0390Dorothea"         ,     "EV", n"EvPos390");
		TalkDorothea2   = Adv.PreloadTalkActor("0391Dorothea"         ,     "EV", n"EvPos391");
		TalkRaoul       = Adv.PreloadTalkActor("0400Raoul"            ,     "EV", n"EvPos400");
		TalkRaoul2      = Adv.PreloadTalkActor("0401Raoul"            ,     "EV", n"EvPos401");
		TalkMeinya      = Adv.PreloadTalkActor("0410Meinya"           ,     "EV", n"EvPos410");
		TalkHired       = Adv.PreloadTalkActor("0420HiredCaveRaider"  ,     "EV", n"EvPos420");
		TalkExotic1     = Adv.PreloadTalkActor("0430ExoticCaveRaider1",     "EV", n"EvPos430");
		TalkExotic2     = Adv.PreloadTalkActor("0440ExoticCaveRaider2",     "EV", n"EvPos440");
		TalkExotic3     = Adv.PreloadTalkActor("0450ExoticCaveRaider3",     "EV", n"EvPos450");
		TalkExotic4     = Adv.PreloadTalkActor("0460ExoticCaveRaider4",     "EV", n"EvPos460");
		TalkExperienced = Adv.PreloadTalkActor("0470ExperiencedCaveRaider", "EV", n"EvPos470");
		TalkMoonWhistle = Adv.PreloadTalkActor("0480MoonWhistle"      ,     "EV", n"EvPos480");
		TalkKanoa       = Adv.PreloadTalkActor("0490Kanoa"            ,     "EV", n"EvPos490");
		TalkKanoa2      = Adv.PreloadTalkActor("0491Kanoa"            ,     "EV", n"EvPos491");
		TalkSeriousWife = Adv.PreloadTalkActor("0500SeriousCaveRaidesWife", "EV", n"EvPos500");
		TalkSerious     = Adv.PreloadTalkActor("0510SeriousCaveRaider",     "EV", n"EvPos510");
		TalkProfession  = Adv.PreloadTalkActor("0520ProfessionCaveRaider",  "EV", n"EvPos520");
		TalkSolitary    = Adv.PreloadTalkActor("0530SolitaryCaveRaider",    "EV", n"EvPos530");
		TalkOld         = Adv.PreloadTalkActor("0540OldCaveRaider"    ,     "EV", n"EvPos540");
		TalkRobust      = Adv.PreloadTalkActor("0550RobustCaveRaider" ,     "EV", n"EvPos550");
		TalkExotic5     = Adv.PreloadTalkActor("0730ExoticCaveRaider5",     "EV", n"EvPos730");
		TalkPlayerM     = Adv.PreloadTalkActor("0900PlayerM"          ,     "EV", n"EvPos900");
		TalkPlayerF     = Adv.PreloadTalkActor("0901PlayerF"          ,     "EV", n"EvPos901");

//		CharaTalkEvent(0, 220);
	}

	//*************************************************************************
	//	Loading complete at level start
	//*************************************************************************
	bool OnLevelLoaded(const int EvNo, const bool bIsLoadGame) override
	{
		TalkRiko.Hide(false);
		TalkRiko2.Hide(false);
		TalkReg.Hide(false);
//		TalkReg2.Hide(false);
		TalkReg3.Hide(false);
		TalkLyza.Hide(false);
		TalkOzen.Hide(false);
		TalkOzen2.Hide(false);
		TalkBondrewd.Hide(false);
		TalkBondrewd2.Hide(false);
		TalkNanachi.Hide(false);
		TalkNanachi2.Hide(false);
		TalkMitty.Hide(false);
		TalkHabolg.Hide(false);
		TalkLaffy.Hide(false);
		TalkBelchero.Hide(false);
		TalkJiruo.Hide(false);
		TalkShiggy.Hide(false);
		TalkShiggy2.Hide(false);
		TalkNat.Hide(false);
		TalkNat2.Hide(false);
		TalkKiyui.Hide(false);
		TalkMarulk.Hide(false);
		TalkMarulk2.Hide(false);
		TalkMarulk3.Hide(false);
		TalkSimred.Hide(false);
		TalkZapo.Hide(false);
		TalkYelme.Hide(false);
		TalkMio.Hide(false);
		TalkPrushka.Hide(false);
//		TalkBeremall.Hide(false);
		TalkUnionMember.Hide(false);
		TalkShopkeeper.Hide(false);
		TalkExchange.Hide(false);
		TalkDechuanga.Hide(false);
		TalkDechuanga2.Hide(false);
		TalkTiare.Hide(false);
		TalkTiare2.Hide(false);
		TalkTiare3.Hide(false);
		TalkTiare4.Hide(false);
		TalkTiare5.Hide(false);
		TalkDorothea.Hide(false);
		TalkDorothea2.Hide(false);
		TalkRaoul.Hide(false);
		TalkRaoul2.Hide(false);
		TalkMeinya.Hide(false);
		TalkHired.Hide(false);
		TalkExotic1.Hide(false);
		TalkExotic2.Hide(false);
		TalkExotic3.Hide(false);
		TalkExotic4.Hide(false);
		TalkExperienced.Hide(false);
		TalkMoonWhistle.Hide(false);
		TalkKanoa.Hide(false);
		TalkKanoa2.Hide(false);
		TalkSeriousWife.Hide(false);
		TalkSerious.Hide(false);
		TalkProfession.Hide(false);
		TalkSolitary.Hide(false);
		TalkOld.Hide(false);
		TalkRobust.Hide(false);
		TalkExotic5.Hide(false);
		TalkPlayerM.Hide(false);
		TalkPlayerF.Hide(false);

		return false;
	}

	//*************************************************************************
	//	Character conversation event
	//*************************************************************************
	bool CharaTalkEvent(const int EvNo, const int CharaID) override
	{
//Standing character'sID
//		LtChrID = 10;
		RtChrID = 900;
		LtChrID = CharaID;
//		RtChrID = CharaID;

		auto SpawnID = CharaID;

Print("============== EvNo = " + EvNo);
Print("============== CharaID = " + CharaID);
Print("\n");

		switch(LtChrID){
		  case  10: LtChrName = "0010Riko"; break;
		  case  11: LtChrName = "0011Riko"; break;
		  case  20: LtChrName = "0020Reg"; break;
//		  case  21: LtChrName = "0021Reg"; break;
		  case  22: LtChrName = "0022Reg"; break;
		  case  30: LtChrName = "0030Lyza"; break;
		  case  40: LtChrName = "0040Ozen"; break;
		  case  41: LtChrName = "0041Ozen"; break;
		  case  50: LtChrName = "0050Bondrewd"; break;
		  case  51: LtChrName = "0051Bondrewd"; break;
		  case  80: LtChrName = "0080Nanachi"; break;
		  case  81: LtChrName = "0081Nanachi"; break;
		  case  90: LtChrName = "0090Mitty"; break;
		  case 100: LtChrName = "0100Habolg"; break;
		  case 110: LtChrName = "0110Laffy"; break;
		  case 130: LtChrName = "0130Belchero"; break;
		  case 140: LtChrName = "0140Jiruo"; break;
		  case 150: LtChrName = "0150Shiggy"; break;
		  case 151: LtChrName = "0151Shiggy"; break;
		  case 160: LtChrName = "0160Nat"; break;
		  case 161: LtChrName = "0161Nat"; break;
		  case 170: LtChrName = "0170Kiyui"; break;
		  case 180: LtChrName = "0180Marulk"; break;
		  case 181: LtChrName = "0181Marulk"; break;
		  case 182: LtChrName = "0182Marulk"; break;
		  case 190: LtChrName = "0190Simred"; break;
		  case 200: LtChrName = "0200Zapo"; break;
		  case 210: LtChrName = "0210Yelme"; break;
		  case 220: LtChrName = "0220Mio"; break;
		  case 230: LtChrName = "0230Prushka"; break;
//		  case 240: LtChrName = "0240Beremall"; break;	//English name unknown
		  case 300: LtChrName = "0300UnionMember"; break;
		  case 310: LtChrName = "0310Shopkeeper"; break;
		  case 350: LtChrName = "0350ExchangeStaff"; break;
		  case 370: LtChrName = "0370Dechuanga"; break;
		  case 371: LtChrName = "0371Dechuanga"; break;
		  case 380: LtChrName = "0380Tiare"; break;
		  case 381: LtChrName = "0381Tiare"; break;
		  case 382: LtChrName = "0382Tiare"; break;
		  case 383: LtChrName = "0383Tiare"; break;
		  case 384: LtChrName = "0384Tiare"; break;
		  case 390: LtChrName = "0390Dorothea"; break;
		  case 391: LtChrName = "0391Dorothea"; break;
		  case 400: LtChrName = "0400Raoul"; break;
		  case 401: LtChrName = "0401Raoul"; break;
		  case 410: LtChrName = "0410Meinya"; break;
		  case 420: LtChrName = "0420HiredCaveRaider"; break;
		  case 430: LtChrName = "0430ExoticCaveRaider1"; break;
		  case 440: LtChrName = "0440ExoticCaveRaider2"; break;
		  case 450: LtChrName = "0450ExoticCaveRaider3"; break;
		  case 460: LtChrName = "0460ExoticCaveRaider4"; break;
		  case 470: LtChrName = "0470ExperiencedCaveRaider"; break;
		  case 480: LtChrName = "0480MoonWhistle"; break;
		  case 490: LtChrName = "0490Kanoa"; break;
		  case 491: LtChrName = "0491Kanoa"; break;
		  case 500: LtChrName = "0500SeriousCaveRaidesWife"; break;
		  case 510: LtChrName = "0510SeriousCaveRaider"; break;
		  case 520: LtChrName = "0520ProfessionCaveRaider"; break;
		  case 530: LtChrName = "0530SolitaryCaveRaider"; break;
		  case 540: LtChrName = "0540OldCaveRaider"; break;
		  case 550: LtChrName = "0550RobustCaveRaider"; break;
		  case 730: LtChrName = "0730ExoticCaveRaider5"; break;
		  case 900: LtChrName = "0900PlayerM"; break;
		  case 901: LtChrName = "0901PlayerF"; break;
		  default : LtChrName = "0900PlayerM";
		}
		switch(RtChrID){
		  case  10: RtChrName = "0010Riko"; break;
		  case  11: RtChrName = "0011Riko"; break;
		  case  20: RtChrName = "0020Reg"; break;
//		  case  21: RtChrName = "0021Reg"; break;
		  case  22: RtChrName = "0022Reg"; break;
		  case  30: RtChrName = "0030Lyza"; break;
		  case  40: RtChrName = "0040Ozen"; break;
		  case  41: RtChrName = "0041Ozen"; break;
		  case  50: RtChrName = "0050Bondrewd"; break;
		  case  51: RtChrName = "0051Bondrewd"; break;
		  case  80: RtChrName = "0080Nanachi"; break;
		  case  81: RtChrName = "0081Nanachi"; break;
		  case  90: RtChrName = "0090Mitty"; break;
		  case 100: RtChrName = "0100Habolg"; break;
		  case 110: RtChrName = "0110Laffy"; break;
		  case 130: RtChrName = "0130Belchero"; break;
		  case 140: RtChrName = "0140Jiruo"; break;
		  case 150: RtChrName = "0150Shiggy"; break;
		  case 151: RtChrName = "0151Shiggy"; break;
		  case 160: RtChrName = "0160Nat"; break;
		  case 161: RtChrName = "0161Nat"; break;
		  case 170: RtChrName = "0170Kiyui"; break;
		  case 180: RtChrName = "0180Marulk"; break;
		  case 181: RtChrName = "0181Marulk"; break;
		  case 182: RtChrName = "0182Marulk"; break;
		  case 190: RtChrName = "0190Simred"; break;
		  case 200: RtChrName = "0200Zapo"; break;
		  case 210: RtChrName = "0210Yelme"; break;
		  case 220: RtChrName = "0220Mio"; break;
		  case 230: RtChrName = "0230Prushka"; break;
//		  case 240: RtChrName = "0240Beremall"; break;	//English name unknown
		  case 300: RtChrName = "0300UnionMember"; break;
		  case 310: RtChrName = "0310Shopkeeper"; break;
		  case 350: RtChrName = "0350ExchangeStaff"; break;
		  case 370: RtChrName = "0370Dechuanga"; break;
		  case 371: RtChrName = "0371Dechuanga"; break;
		  case 380: RtChrName = "0380Tiare"; break;
		  case 381: RtChrName = "0381Tiare"; break;
		  case 382: RtChrName = "0382Tiare"; break;
		  case 383: RtChrName = "0383Tiare"; break;
		  case 384: RtChrName = "0384Tiare"; break;
		  case 390: RtChrName = "0390Dorothea"; break;
		  case 391: RtChrName = "0391Dorothea"; break;
		  case 400: RtChrName = "0400Raoul"; break;
		  case 401: RtChrName = "0401Raoul"; break;
		  case 410: RtChrName = "0410Meinya"; break;
		  case 420: RtChrName = "0420HiredCaveRaider"; break;
		  case 430: RtChrName = "0430ExoticCaveRaider1"; break;
		  case 440: RtChrName = "0440ExoticCaveRaider2"; break;
		  case 450: RtChrName = "0450ExoticCaveRaider3"; break;
		  case 460: RtChrName = "0460ExoticCaveRaider4"; break;
		  case 470: RtChrName = "0470ExperiencedCaveRaider"; break;
		  case 480: RtChrName = "0480MoonWhistle"; break;
		  case 490: RtChrName = "0490Kanoa"; break;
		  case 491: RtChrName = "0491Kanoa"; break;
		  case 500: RtChrName = "0500SeriousCaveRaidesWife"; break;
		  case 510: RtChrName = "0510SeriousCaveRaider"; break;
		  case 520: RtChrName = "0520ProfessionCaveRaider"; break;
		  case 530: RtChrName = "0530SolitaryCaveRaider"; break;
		  case 540: RtChrName = "0540OldCaveRaider"; break;
		  case 550: RtChrName = "0550RobustCaveRaider"; break;
		  case 730: RtChrName = "0730ExoticCaveRaider5"; break;
		  case 900: RtChrName = "0900PlayerM"; break;
		  case 901: RtChrName = "0901PlayerF"; break;
		  default : RtChrName = "0900PlayerM";
		}
		switch(LtChrID){
		  case  10: CamID = 10; break;	//Riko
		  case  11: CamID = 10; break;	//Riko
		  case  20: CamID = 10; break;	//Reg
//		  case  21: CamID = 10; break;	//Reg
		  case  22: CamID = 10; break;	//Reg
		  case  40: CamID = 15; break;	//Ozen
		  case  41: CamID = 15; break;	//Ozen
		  case  50: CamID = 14; break;	//Bondrewd
		  case  51: CamID = 14; break;	//Bondrewd
		  case  80: CamID = 10; break;	//Nanachi
		  case  81: CamID = 10; break;	//Nanachi
		  case 100: CamID = 12; break;	//Habo
		  case 130: CamID = 11; break;	//Belchero
		  case 140: CamID = 11; break;	//Jiruo
		  case 150: CamID = 10; break;	//Shiggy
		  case 151: CamID = 10; break;	//Shiggy
		  case 160: CamID = 10; break;	//Nat
		  case 161: CamID = 10; break;	//Nat
		  case 170: CamID = 10; break;	//Kiyui
		  case 180: CamID = 10; break;	//Marulk
		  case 181: CamID = 10; break;	//Marulk
		  case 182: CamID = 10; break;	//Marulk
		  case 230: CamID = 10; break;	//Prushka
		  case 310: CamID = 11; break;	//Tool shop clerk
		  case 370: CamID = 11; break;	//Detchuanga
		  case 371: CamID = 11; break;	//Detchuanga
		  case 380: CamID = 10; break;	//Tiare
		  case 381: CamID = 10; break;	//Tiare
		  case 382: CamID = 10; break;	//Tiare
		  case 383: CamID = 10; break;	//Tiare
		  case 384: CamID = 10; break;	//Tiare
		  case 390: CamID = 10; break;	//Dorothea
		  case 391: CamID = 10; break;	//Dorothea
		  case 400: CamID = 10; break;	//Raul
		  case 401: CamID = 10; break;	//Raul
		  case 420: CamID = 11; break;	//Hired Cave Raider
		  case 430: CamID = 11; break;	//Foreign Cave Raider 1
		  case 440: CamID = 11; break;	//Foreign Cave Raider 2
		  case 450: CamID = 11; break;	//Foreign Cave Raider 3
		  case 460: CamID = 11; break;	//Foreign Cave Raider 4
		  case 480: CamID = 11; break;	//Moon Whistle Cave Raider
		  case 490: CamID = 10; break;	//Kanoa
		  case 491: CamID = 10; break;	//Kanoa
		  case 510: CamID = 11; break;	//Serious Cave Raider
		  case 520: CamID = 11; break;	//Craftsman-like Cave Raider
		  case 550: CamID = 11; break;	//Burly Cave Raider
		  case 730: CamID = 11; break;	//Foreign Cave Raider 5
		  case 900: CamID = 10; break;	//protagonist
		  case 901: CamID = 10; break;	//protagonist
		  default : CamID =  0;
		}

		OnExecEvent(n"Test");

		return false;
	}

	//-------------------------------------------------------------------------
	//	Test event
	//-------------------------------------------------------------------------
	void Test()
	{
		auto Ctrl = Adv.OnBeginEvent();

Print("============== LtChrID = " + LtChrID);
Print("============== LtChrName = " + LtChrName);
Print("============== RtChrID = " + RtChrID);
Print("============== RtChrName = " + RtChrName);
Print("============== CamID     = " + CamID);

		// Character loading
		auto LtChr = Ctrl.SpawnActor( LtChrID, LtChrName, true, -1.f);
		auto RtChr = Ctrl.SpawnActor( RtChrID, RtChrName, true,  1.f);

		// Wait for loading
		Ctrl.WaitLoading();

		// Character brightness scale
//		LtChr.SetLightScale(RoomDayTimeScale);
//		RtChr.SetLightScale(RoomDayTimeScale);

		// Create switcher
		Ctrl.CreateSwitcher(1, CamID, n"EvPos01");
		// Bind to camera
		Ctrl.BindSwitcher(1, RtChr);
		Ctrl.BindSwitcher(1, LtChr);
		// Activate camera
		Ctrl.SwitchCamera(1);

		// LookAt settings
		LtChr.LookAt(RtChr);
		RtChr.LookAt(LtChr);

		LtChr.Facial("Idle.Normal");
		RtChr.Facial("Idle.Normal");
		LtChr.PlayAnim(0, 0.f, true);
		RtChr.PlayAnim(0, 0.f, true);

		//idle
		Msg(  1);

		LtChr.Facial("Idle.Happy");
		RtChr.Facial("Idle.Happy");
		LtChr.PlayAnim(1, 0.5f, true);
		RtChr.PlayAnim(1, 0.5f, true);

		//Cheerful
		Msg(  2);

		LtChr.Facial("Idle.Angry");
		RtChr.Facial("Idle.Angry");
		LtChr.PlayAnim(2, 0.5f, true);
		RtChr.PlayAnim(2, 0.5f, true);

		//Anger, tension
		Msg(  3);

//PC.EventPartsWidget.CloseMessage();
//ULibFade::SetBlackOut(2.5f);
//WaitFade();
//ULibFade::SetFadeIn(2.5f);
//WaitFade();

		LtChr.Facial("Idle.Sad");
		RtChr.Facial("Idle.Sad");
		LtChr.PlayAnim(3, 0.5f, true);
		RtChr.PlayAnim(3, 0.5f, true);

		Ctrl.ExecSeq(SeqOut(LtChr), SeqOut(RtChr));
		Ctrl.ExecSeq(SeqIn(LtChr), SeqIn(RtChr));

		//fatigue
		Msg(  4);

		LtChr.Facial("Idle.Painful");
		RtChr.Facial("Idle.Painful");
		LtChr.PlayAnim(4, 0.5f, false);
		RtChr.PlayAnim(4, 0.5f, false);

		//Nod
		Msg(  5);

		LtChr.Facial("Idle.Surprise");
		RtChr.Facial("Idle.Surprise");
		LtChr.PlayAnim(5, 0.5f, false);
		RtChr.PlayAnim(5, 0.5f, false);

		//Denial
		Msg(  6);
		LtChr.Facial("Idle.Amazed");
		RtChr.Facial("Idle.Amazed");
		LtChr.PlayAnim(6, 0.5f, true);
		RtChr.PlayAnim(6, 0.5f, true);

		Msg(  7);
		LtChr.Facial("Idle.BitterSmile");
		RtChr.Facial("Idle.BitterSmile");
		LtChr.PlayAnim(7, 0.5f, true);
		RtChr.PlayAnim(7, 0.5f, true);

		Msg(  8);
		LtChr.Facial("Idle.Angry_Close");
		RtChr.Facial("Idle.Angry_Close");
		LtChr.PlayAnim(8, 0.5f, true);
		RtChr.PlayAnim(8, 0.5f, true);

		Msg(  9);
		LtChr.Facial("Idle.Sad_Close");
		RtChr.Facial("Idle.Sad_Close");
		LtChr.PlayAnim(9, 0.5f, true);
		RtChr.PlayAnim(9, 0.5f, true);

		Msg( 10);
		LtChr.Facial("Idle.SmugFace");
		RtChr.Facial("Idle.SmugFace");
		LtChr.PlayAnim(10, 0.5f, true);
		RtChr.PlayAnim(10, 0.5f, true);

		Msg( 11);
		LtChr.Facial("Idle.SmugFace_Close");
		RtChr.Facial("Idle.SmugFace_Close");
		LtChr.PlayAnim(11, 0.5f, true);
		RtChr.PlayAnim(11, 0.5f, true);
/*
		//Surprise
		Msg(  7);

		RtChr.PlayAnim(7, 0.5f, true);

		//Confidence
		Msg(  8);

		RtChr.PlayAnim(8, 0.5f, true);

		//Before battle
		Msg(  9);

		RtChr.PlayAnim(9, 0.5f, false);

		//Hand over
		Msg( 10);

		RtChr.PlayAnim(10, 0.5f, true);

		//Talk
		Msg( 11);

		RtChr.PlayAnim(11, 0.5f, false);

		//Look around
		Msg( 12);

		RtChr.PlayAnim(12, 0.5f, false);

		//Soothe
		Msg( 13);

		RtChr.PlayAnim(13, 0.5f, false);

		//Bow
		Msg( 14);

		RtChr.PlayAnim(14, 0.5f, true);

		//Hang head
		Msg( 15);

		RtChr.PlayAnim(15, 0.5f, true);

		//Think
		Msg( 16);
*/

		Adv.MsgClose();
		Adv.OnEndEvent();
	}

}; // class MapEventTest : AASEventLevelActor
