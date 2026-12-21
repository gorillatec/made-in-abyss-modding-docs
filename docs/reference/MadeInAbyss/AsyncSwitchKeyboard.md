# UAsyncSwitchKeyboard

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** World actor for async switch keyboard; extends blueprint async action base.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.AsyncSwitchKeyboard">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UAsyncSwitchKeyboard : public UBlueprintAsyncActionBase
```

## Inheritance and interfaces

- `UBlueprintAsyncActionBase` (engine/external)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

## Functions

| Function | Node kind |
| --- | --- |
| [AsyncSwitchKeyboard](#fn-asyncswitchkeyboard) | callable; static; world context |

<a id="fn-asyncswitchkeyboard"></a>
### AsyncSwitchKeyboard


<!-- auto-summary:methods:AsyncSwitchKeyboard -->

> **Summary.** Creates an asynchronous keyboard action and preserves initial text when the platform is unavailable.

```cpp
UFUNCTION(BlueprintCallable, meta=(WorldContext="WorldContextObject"))
static UAsyncSwitchKeyboard* AsyncSwitchKeyboard(UObject* WorldContextObject, const uint8 InKeyboardType, const FText& InText);
```

**Target:** static function; no live instance of this class is required. World-context parameters still need an object in the active world.

| Pin / value | Direction | Declared type | SDK type connections |
| --- | --- | --- | --- |
| `WorldContextObject` | Input | `UObject*` | — |
| `InKeyboardType` | Input | `const uint8` | — |
| `InText` | Input | `const FText&` | — |
| Return value | Output | `UAsyncSwitchKeyboard*` | [UAsyncSwitchKeyboard](AsyncSwitchKeyboard.md) |

Pin directions follow the declaration (`const` references are inputs; ordinary non-const references are outputs; `UPARAM(Ref)` preserves an input reference). Metadata can hide context pins or change presentation.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Completed


<!-- auto-summary:fields:Completed -->

> **Summary.** Callback for completed.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FAsyncSwitchKeyboardDelegate Completed;
```

Connected types: [FAsyncSwitchKeyboardDelegate](AsyncSwitchKeyboardDelegateDelegate.md).
