# UMIAGA_Player_UseBandage

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAGA_Player_UseBandage">Open this type in the interactive class reference</a>

```cpp
class MADEINABYSS_API UMIAGA_Player_UseBandage : public UMIAGA_Player_UseItemBase
```

## Inheritance and interfaces

- [UMIAGA_Player_UseItemBase](MIAGA_Player_UseItemBase.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### RefBandage

Header line 12 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
AMIAHoldingItem_BandageBase* RefBandage;
```

Connected types: [AMIAHoldingItem_BandageBase](MIAHoldingItem_BandageBase.md).
