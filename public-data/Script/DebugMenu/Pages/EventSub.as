//*****************************************************************************
//	event play(Sub)
//*****************************************************************************
import DebugMenu.Pages.EventBase;

class DebugMenuPageEventSub : DebugMenuPageEventBase
{
	/** Constructor */
	DebugMenuPageEventSub()
	{
		auto GI = GameInst();
		if(GI == nullptr) return;

		// Add to event list
		AddEventLit("Sub", "Subquest");
	}

}; // class DebugMenuPageEventSub : DebugMenuPageEventBase
