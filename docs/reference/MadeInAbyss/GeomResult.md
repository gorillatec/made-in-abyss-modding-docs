# FGeomResult

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Groups geom result fields including clamped t0, clamped t1 into a game value.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.GeomResult">Open this type in the interactive class reference</a>

```cpp
struct FGeomResult
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### IP0


<!-- auto-summary:fields:IP0 -->

> **Summary.** Vector value for ip0.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector IP0;
```

### IP1


<!-- auto-summary:fields:IP1 -->

> **Summary.** Vector value for ip1.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
FVector IP1;
```

### T0


<!-- auto-summary:fields:T0 -->

> **Summary.** Numeric value for t0.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float T0;
```

### t1


<!-- auto-summary:fields:t1 -->

> **Summary.** Numeric value for t1.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float t1;
```

### ClampedT0


<!-- auto-summary:fields:ClampedT0 -->

> **Summary.** Numeric value for clamped t0.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ClampedT0;
```

### ClampedT1


<!-- auto-summary:fields:ClampedT1 -->

> **Summary.** Numeric value for clamped t1.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ClampedT1;
```

### Distance


<!-- auto-summary:fields:Distance -->

> **Summary.** Spatial limit or size for distance.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Distance;
```

### TotalRadius


<!-- auto-summary:fields:TotalRadius -->

> **Summary.** Spatial limit or size for total radius.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float TotalRadius;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAMathLibrary](MIAMathLibrary.md) | Output reference | [IntersectCapsuleCapsule / outResult](MIAMathLibrary.md#fn-intersectcapsulecapsule) |
