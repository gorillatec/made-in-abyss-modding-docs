# UParticleModuleVelocityTurbulence

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Class · CascadeExtensionPlugin** · Source header

This page records the SDK declarations and type connections. It does not recover the game’s internal call order or Blueprint graphs. Native SDK implementations are editor stubs. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

```cpp
class UParticleModuleVelocityTurbulence : public UAbstractParticleModule
```

## Inheritance and interfaces

- [UAbstractParticleModule](AbstractParticleModule.md)

Members below are declared in this header. Follow the parent links for inherited functions. Implementing an interface does not subscribe an object to another instance’s calls.

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Intensity

Header line 12 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector Intensity;
```

### LengthScale

Header line 15 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float LengthScale;
```

### Tightness

Header line 18 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Tightness;
```

### MaxAcceleration

Header line 21 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float MaxAcceleration;
```

### MaxVelocity

Header line 24 · C++ `private` · read/write in Blueprint

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float MaxVelocity;
```
