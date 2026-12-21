#pragma once
#include "CoreMinimal.h"
#include "Commandlets/Commandlet.h"
#include "AngelscriptTestCommandlet.generated.h"

UCLASS(Blueprintable, NonTransient)
class ANGELSCRIPTCODE_API UAngelscriptTestCommandlet : public UCommandlet {
    GENERATED_BODY()
public:
    UAngelscriptTestCommandlet();

};

