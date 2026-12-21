
void PrintLog(const FString&in Str)
{
  Log(Str);
  Print(Str, Duration = 10.f);
}

class AGeneratorTest : AActor
{
  default Tags.Add(n"Test");
  
  FASGenerator g0;
  FASGenerator g1;

  void SampleGenerator()
    {
      int k = 0;
      for(int i = 0; i < 3; ++i)
      {
        k = yield(k + i);
      }
    }

  UFUNCTION(BlueprintOverride)
  void BeginPlay()
    {
      g0.Bind(this, n"SampleGenerator");
      g1.Bind(this, n"SampleGenerator");

      for(int i = 0; i < 4; ++i)
      {
        if( g0.next(i*10) ) PrintLog("G0=" + (g0.Value.IsEmpty()?-1:int(g0.Value)));
        else                PrintLog("G0=done");
        if( g1.next(i*10) ) PrintLog("G1=" + (g0.Value.IsEmpty()?-1:int(g1.Value)));
        else                PrintLog("G1=done");
      }
    }

};
