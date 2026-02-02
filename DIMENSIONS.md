# FNB-V87LIA Dimension Reference

## Official Specifications

Source: [Sanwa System Service](https://sanwa-system-service.com/introduce/standard-fnb-v87lia/)

### FNB-V87LIA (Large Capacity)

```
        ┌─────────────────────────┐
        │    ELECTRICAL CONTACTS  │  ← Top (connects to radio)
        │    [+] [−] [T] [D]      │
        ├─────────────────────────┤
        │                         │
        │                         │
    ┌───┤                         ├───┐
    │   │                         │   │  ← Side Rails
    │ R │      BATTERY BODY       │ R │
    │ A │                         │ A │    W: 55.0 mm
    │ I │      ┌───────────┐      │ I │    H: 89.3 mm
    │ L │      │   LABEL   │      │ L │    D: 23.1 mm
    │   │      │   AREA    │      │   │
    │   │      └───────────┘      │   │
    │   │                         │   │
    └───┤                         ├───┘
        │                         │
        ├─────────────────────────┤
        │      LATCH MECHANISM    │  ← Bottom (locks into radio)
        └─────────────────────────┘

        ←─────── 55.0 mm ────────→
```

### Side View

```
                    ┌───┐
                    │   │ ← Contacts (protrude ~5mm)
        ┌───────────┴───┴───────────┐
        │                           │
        │                           │
        │       BATTERY BODY        │  H: 89.3 mm
        │                           │
        │       D: 23.1 mm          │
        │       (17.0 mm for V86)   │
        │                           │
        │                           │
        ├───────────────────────────┤
        │         LATCH             │
        └───────────┬───┬───────────┘
                    │   │ ← Latch hook
                    └───┘
```

## Measured/Estimated Dimensions

⚠️ **The following are ESTIMATES** based on typical Yaesu/Standard battery designs and photos. If you have access to the actual hardware, please measure and correct.

### Rail System

| Parameter | Estimated Value | Confidence |
|-----------|-----------------|------------|
| Rail width | 3.0 mm | Medium |
| Rail depth (protrusion) | 2.5 mm | Medium |
| Rail length | 75.0 mm | Medium |
| Rail start from bottom | 7.0 mm | Low |
| Retention groove width | 1.5 mm | Low |
| Retention groove depth | 1.0 mm | Low |

### Latch Mechanism

| Parameter | Estimated Value | Confidence |
|-----------|-----------------|------------|
| Latch width | 20.0 mm | Medium |
| Latch height | 6.0 mm | Low |
| Latch protrusion | 3.0 mm | Low |
| Release button width | 15.0 mm | Low |
| Release button height | 8.0 mm | Low |

### Electrical Contacts

| Parameter | Estimated Value | Confidence |
|-----------|-----------------|------------|
| Number of contacts | 4 | High |
| Contact width | 3.0 mm | Medium |
| Contact height | 5.0 mm | Low |
| Contact spacing | 8.0 mm | Low |
| Contact arrangement | Linear | High |

### Contact Pinout (Typical Yaesu)

```
  [V+]  [V−]  [T]   [D]
   │     │     │     │
   │     │     │     └── Data/ID (optional)
   │     │     └──────── Temperature sensor
   │     └────────────── Negative (Ground)
   └──────────────────── Positive (7.4V)
```

## Compatible Radio Dimensions

### VXD-10 (with FNB-V87LI battery)

- Height: 97 mm
- Width: 56 mm  
- Depth: 41 mm
- Weight: ~350g (with battery, clip, antenna)

*Note: Radio body is slightly wider than battery (56mm vs 55mm) to accommodate the rail grooves.*

## Battery Variants Comparison

| Model | Depth | Weight | Capacity | Notes |
|-------|-------|--------|----------|-------|
| FNB-V87LIA | 23.1 mm | 130g | 2300 mAh | Large capacity |
| FNB-V86LIA | 17.0 mm | 90g | 1380 mAh | Thin/slim |
| FNB-V87LI | ~23 mm | ~130g | 2300 mAh | Earlier variant? |

## What Needs Measuring

If you have access to the actual battery or radio, please measure:

1. **Rail cross-section** - exact profile shape
2. **Latch mechanism** - hook angle and dimensions  
3. **Contact positions** - exact X/Y coordinates
4. **Contact pin dimensions** - diameter if round, or W×D if rectangular
5. **Any internal features** - alignment pins, keying features
6. **Tolerances** - how much play is there in the fit?

## References

- Sanwa System Service: https://sanwa-system-service.com/introduce/standard-fnb-v87lia/
- VXD-10 specs: https://sanwa-system-service.com/introduce/standard-vxd-10/
