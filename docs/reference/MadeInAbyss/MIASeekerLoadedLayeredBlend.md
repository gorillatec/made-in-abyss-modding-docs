# FMIASeekerLoadedLayeredBlend

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIASeekerLoadedLayeredBlend">Open this type in the interactive class reference</a>

```cpp
struct FMIASeekerLoadedLayeredBlend
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### IdleBS

Header line 13 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
UBlendSpace1D* IdleBS;
```

### IdleWalkBS

Header line 16 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
UBlendSpace1D* IdleWalkBS;
```

### IdleRunBS

Header line 19 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
UBlendSpace1D* IdleRunBS;
```

### IdleOverweightBS

Header line 22 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
UBlendSpace1D* IdleOverweightBS;
```

### BoringIdle

Header line 25 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
UAnimMontage* BoringIdle;
```

### Montage

Header line 28 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
UAnimMontage* Montage;
```

### BlendType

Header line 31 · C++ `public` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, Transient, meta=(AllowPrivateAccess=true))
EMIASeekerLayeredBlendType BlendType;
```

Connected types: [EMIASeekerLayeredBlendType](EMIASeekerLayeredBlendType.md).

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [AMIASeekerBase](MIASeekerBase.md) | returns | [GetCurrentLoadedLayeredBlend_Implementation](MIASeekerBase.md#fn-getcurrentloadedlayeredblend_implementation) |
| [AMIASeekerBase](MIASeekerBase.md) | returns | [GetLoadedLayeredBlend_Implementation](MIASeekerBase.md#fn-getloadedlayeredblend_implementation) |
| [FMIASeekerLoadedLayeredBlendInfo](MIASeekerLoadedLayeredBlendInfo.md) | property | `LoadedLayeredBlend` |
| [UMIASeekerInterface](MIASeekerInterface.md) | returns | [GetCurrentLoadedLayeredBlend](MIASeekerInterface.md#fn-getcurrentloadedlayeredblend) |
| [UMIASeekerInterface](MIASeekerInterface.md) | returns | [GetLoadedLayeredBlend](MIASeekerInterface.md#fn-getloadedlayeredblend) |
