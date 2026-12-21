import Core.Fiber;

class AFiberTest01 : AActor
{
  default Tags.Add(n"Test");

  UASFiber fiber;

  void FiberFunc()
  {
      Log("1 kita!");
      pause();
      Log("2 kita!");
      wait(2);
      Log("3 kita!");
      pause();
      Log("4 kita!");
  }

  UFUNCTION()
  void OnSignalFiber(UObject, EFiberSignal Signal)
  {
      Log("OnSignal: "+Signal);
  }

  UFUNCTION(BlueprintOverride)
  void BeginPlay()
  {
    fiber = UASFiber::Create(this, n"FiberFunc");
    fiber.OnSignalEvent.AddUFunction(this, n"OnSignalFiber");
  }

  UFUNCTION(BlueprintOverride)
  void Tick( float DeltaTime )
    {
        if(!fiber.IsValid)
          return;
        UASFiber::_tpf = DeltaTime;
        Log("Tick!");
        fiber.Execute();
        if(TickCount++ == 2)
          fiber.Signal(EFiberSignal::Reject);
    }

  int TickCount = 0;
}
