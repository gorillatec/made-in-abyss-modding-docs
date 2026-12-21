# UMovieWidget

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Displays or manages movie interface elements; extends pause user widget.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MovieWidget">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMovieWidget : public UPauseUserWidget
```

## Inheritance and interfaces

- [UPauseUserWidget](PauseUserWidget.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### OnEndedMovie


<!-- auto-summary:fields:OnEndedMovie -->

> **Summary.** Callback invoked when ended movie occurs.

```cpp
UPROPERTY(BlueprintAssignable, BlueprintCallable, BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FMIAEndedMovieDelegate OnEndedMovie;
```

Connected types: [FMIAEndedMovieDelegate](MIAEndedMovieDelegateDelegate.md).

### MediaPlayer


<!-- auto-summary:fields:MediaPlayer -->

> **Summary.** Reference to the media player object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMediaPlayer* MediaPlayer;
```

### MediaSource


<!-- auto-summary:fields:MediaSource -->

> **Summary.** Reference to the media source object or class.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
UMediaSource* MediaSource;
```

### bIsSkip


<!-- auto-summary:fields:bIsSkip -->

> **Summary.** Indicates whether the object is marked skip.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
bool bIsSkip;
```

### SkipWait


<!-- auto-summary:fields:SkipWait -->

> **Summary.** Numeric value for skip wait.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float SkipWait;
```
