# UAngelscriptSettings

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · AngelscriptCode** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores preprocessor flags used when compiling AngelScript.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FAngelscriptCode.AngelscriptSettings">Open this type in the interactive class reference</a>

```cpp
class UAngelscriptSettings : public UObject
```

## Inheritance and interfaces

- `UObject` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### PreprocessorFlags


<!-- auto-summary:fields:PreprocessorFlags -->

> **Summary.** Compiler definitions available while AngelScript is compiled.

```cpp
UPROPERTY(BlueprintReadWrite, Config, EditAnywhere, meta=(AllowPrivateAccess=true))
TArray<FString> PreprocessorFlags;
```
