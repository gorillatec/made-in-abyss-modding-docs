enum EFiberSignal { Continue, Kill, Reject, Skip };

event void FSignalCallbackSignature(UObject Object, EFiberSignal Signal);

namespace UASFibers
{
  UASFibers Create()
  {
    return Cast<UASFibers>(NewObject(WorldContext, UASFibers::StaticClass()));
  }
}

class UASFibers : UObject
{
  void PushBack(UASFiber Fiber)
  {
    Fibers.Add( Fiber );
    Fiber.Execute();
  }
  void PushFront(UASFiber Fiber)
  {
    Fibers.Insert( Fiber, 0 );
  }

  private void GC()
  {
    int i = 0;
    while(i < Fibers.Num())
    {
      if( ! Fibers[i].IsValid )
      {
        Fibers.RemoveAt(i);

        continue;
      }
      ++i;
    }
  }

  void Execute(float DeltaTime)
  {
    UASFiber::_tpf = DeltaTime;
    TArray<UASFiber> exec_list = Fibers;
    for(auto x : exec_list)
    {
      if(x.IsValid) 
      {
        x.Execute();
      }
    }
    GC();
  }

  private TArray<UASFiber> Fibers;
};

namespace UASFiber
{
  double _tpf = 0.0;
  double _speed = 1.0;

  UASFiber Create(UObject Object, FName GeneratorName)
  {
    auto x = Cast<UASFiber>(NewObject(WorldContext, UASFiber::StaticClass()));
    if(x.Setup(Object, GeneratorName))
      return x;
    return nullptr;
  }
}

class UASFiber : UObject
{
  FSignalCallbackSignature OnSignalEvent;

  bool Setup(UObject Object, FName GeneratorName)
    {
      isValid_ = g.Bind(Object, GeneratorName);
      return isValid_;
    }

  bool GetIsValid() const property
    {
      return isValid_;
    }

  bool Execute(EFiberSignal signal = EFiberSignal::Continue)
    {
      if( ! isValid_ )
        return false;
      if(!g.next(int(signal)))
        isValid_ = false;
      return isValid_;
    }

  void Signal(EFiberSignal InSignal, UObject Sendor = nullptr)
    {
      if( isValid_ )
      {
        if( InSignal != EFiberSignal::Continue
            && InSignal != EFiberSignal::Kill )
        {
          OnSignalEvent.Broadcast( Sendor, InSignal );
        }

        Execute( InSignal );
      }
    }

  private FASGenerator g;
  private bool isValid_ = false;
};

EFiberSignal _pause() 
{
  auto signal = EFiberSignal(int(yield()));
  if(signal == EFiberSignal::Kill)
    exit();
  else if( signal != EFiberSignal::Continue )    
    return signal;
  return EFiberSignal::Continue;  
}
void pause()
{
  auto signal = _pause();  
  if( signal != EFiberSignal::Continue 
      && signal < EFiberSignal::Skip )
    exit();
}

EFiberSignal _wait(const double frameTime/*1frame==1/60sec*/)
{
  double t = frameTime / 60.0;
  while(t > 0.0)
  {
    auto signal = EFiberSignal(int(yield()));
    if(signal == EFiberSignal::Kill)
      exit();
    else if(signal != EFiberSignal::Continue)
      return signal;
    t -= UASFiber::_tpf * UASFiber::_speed;
  }
  return EFiberSignal::Continue;
}
void wait(const double frameTime/*1frame==1/60sec*/)
{
  auto signal = _wait(frameTime);  
  if( signal != EFiberSignal::Continue 
      && signal < EFiberSignal::Skip )
    exit();
}
