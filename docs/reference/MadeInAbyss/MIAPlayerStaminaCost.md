# FMIAPlayerStaminaCost

[Docs home](../../README.md) · [Module index](README.md) · [Find a function](../functions/README.md)

**Struct · MadeInAbyss** · Source header

<!-- auto-summary:class -->

> **Summary.** Stores structured player stamina cost data for game functions.

This page records SDK declarations and type connections. Some native functions have recovered editor implementations or documented adapters. Other functions remain stubs. Consult the recovery evidence for each method and verify gameplay separately. Node kinds include UE4.25’s inferred purity for const callable functions with outputs.

<a href="../../Documentation/RecoveredBindings/classes.html#%2FScript%2FMadeInAbyss.MIAPlayerStaminaCost">Open this type in the interactive class reference</a>

```cpp
struct FMIAPlayerStaminaCost
```

No `UFUNCTION` declarations in this header. A struct or enum supplies data; inherited class behavior, if any, is on the parent page.

## Reflected properties

These are declared fields, not proof of live ownership or a guarantee that a referenced object has been initialized. A struct is data; an object reference identifies an instance.

### Climbing_Dyno_Up


<!-- auto-summary:fields:Climbing_Dyno_Up -->

> **Summary.** Numeric value for climbing dyno up.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Climbing_Dyno_Up;
```

### Climbing_Dyno_Move


<!-- auto-summary:fields:Climbing_Dyno_Move -->

> **Summary.** Numeric value for climbing dyno move.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Climbing_Dyno_Move;
```

### Climbing_SuperDyno_Up


<!-- auto-summary:fields:Climbing_SuperDyno_Up -->

> **Summary.** Numeric value for climbing super dyno up.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Climbing_SuperDyno_Up;
```

### Climbing_SuperDyno_Move


<!-- auto-summary:fields:Climbing_SuperDyno_Move -->

> **Summary.** Numeric value for climbing super dyno move.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Climbing_SuperDyno_Move;
```

### Climbing_Up


<!-- auto-summary:fields:Climbing_Up -->

> **Summary.** Numeric value for climbing up.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Climbing_Up;
```

### Climbing_Move


<!-- auto-summary:fields:Climbing_Move -->

> **Summary.** Numeric value for climbing move.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Climbing_Move;
```

### Roping_Jump


<!-- auto-summary:fields:Roping_Jump -->

> **Summary.** Numeric value for roping jump.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Roping_Jump;
```

### Roping_Up


<!-- auto-summary:fields:Roping_Up -->

> **Summary.** Numeric value for roping up.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Roping_Up;
```

### Dash


<!-- auto-summary:fields:Dash -->

> **Summary.** Numeric value for dash.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Dash;
```

### Dodge


<!-- auto-summary:fields:Dodge -->

> **Summary.** Numeric value for dodge.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float Dodge;
```

### NormalAttack_Machete


<!-- auto-summary:fields:NormalAttack_Machete -->

> **Summary.** Numeric value for normal attack machete.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float NormalAttack_Machete;
```

### NormalAttack_Pickel


<!-- auto-summary:fields:NormalAttack_Pickel -->

> **Summary.** Numeric value for normal attack pickel.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float NormalAttack_Pickel;
```

### ChargeAttack_Machete


<!-- auto-summary:fields:ChargeAttack_Machete -->

> **Summary.** Numeric value for charge attack machete.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ChargeAttack_Machete;
```

### ChargeAttack_Pickel


<!-- auto-summary:fields:ChargeAttack_Pickel -->

> **Summary.** Numeric value for charge attack pickel.

```cpp
UPROPERTY(BlueprintReadWrite, EditAnywhere, meta=(AllowPrivateAccess=true))
float ChargeAttack_Pickel;
```

## Where this type connects

Reverse references from declared inheritance, fields, return types, and parameters. These are type edges, not runtime calls.

| Referencing type | Connection | Member / parameter |
| --- | --- | --- |
| [UMIAPlayerStaminaParamSet](MIAPlayerStaminaParamSet.md) | property | `Cost` |
