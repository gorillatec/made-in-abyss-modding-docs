//*****************************************************************************
//	Event controller base
//*****************************************************************************
import Core.Fiber;
//*****************************************************************************
//	Event controller base class
//*****************************************************************************
class UASEventControllerBase : UObject
{
	/* Player controller */
	protected AMIAPlayerController PC;

	/* Event widget */
	protected UMIAEventWidget Widget;

	/** trueIf so, in auto */
	bool bIsAuto = false;

	/** trueIf so, fast-forwarding */
	bool bIsForward = false;

	/** trueIf so, skipping */
	bool bIsSkip = false;

	/** trueIf so, waiting for key */
	bool bIsKeyWait = false;

	//-------------------------------------------------------------------------
	//	event
	//-------------------------------------------------------------------------
	/**
	 * Event skip check
	 *
	 * @return  trueIf so, start skip
	*/
	bool CheckEventSkip() { return false; }

}; // class UASEventControllerBase : UObject
