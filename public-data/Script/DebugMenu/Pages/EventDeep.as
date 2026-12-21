//*****************************************************************************
//	event play(Deep)
//*****************************************************************************
import DebugMenu.Pages.EventBase;

class DebugMenuPageEventDeep : DebugMenuPageEventBase
{
	/** Constructor */
	DebugMenuPageEventDeep()
	{
		auto GI = GameInst();
		if(GI == nullptr) return;

		// Add to event list
		AddEventLit("Deep", "Deep");
	}

}; // class DebugMenuPageEventDeep : DebugMenuPageEventBase
