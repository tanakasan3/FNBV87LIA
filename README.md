# FNB-V87LIA Battery Pack 3D Model

OpenSCAD 3D model of the **Standard (スタンダード) / Yaesu (八重洲無線)** FNB-V87LIA lithium-ion battery pack for digital handheld radios.

## Compatible Radios

- VXD20 / VXD-10
- VXD450U / VXD450V / VXD450R / VXD450S
- VX-D591UCAT
- VX-D291U / VX-D291S
- VX-582UCAT / VX-582VCAT / VX-582UFT / VX-582VFT
- VX-581UCAT / VX-581VCAT / VX-581UFT / VX-581VFT
- VX-212U

## Specifications

### FNB-V87LIA (Large Capacity)

| Parameter | Value |
|-----------|-------|
| Width (W) | 55.0 mm |
| Height (H) | 89.3 mm |
| Depth (D) | 23.1 mm |
| Weight | ~130 g |
| Voltage | 7.4V |
| Capacity | 2300 mAh |
| Chemistry | Lithium-Ion |
| Protection | IP6X (dust), IPX7 (water) |

### FNB-V86LIA (Thin Version) - For Reference

| Parameter | Value |
|-----------|-------|
| Width (W) | 55.0 mm |
| Height (H) | 89.3 mm |
| Depth (D) | 17.0 mm |
| Weight | ~90 g |
| Capacity | 1380 mAh |

## Model Files

- `FNB-V87LIA.scad` - Parametric OpenSCAD model
- `FNB-V87LIA.stl` - Pre-rendered STL (generated)

## Usage

```bash
# Render STL from OpenSCAD
openscad -o FNB-V87LIA.stl FNB-V87LIA.scad
```

Or open `FNB-V87LIA.scad` in OpenSCAD GUI and press F6 to render.

## Parameters

The model is parametric. Key dimensions can be adjusted at the top of the `.scad` file:

- `battery_width` - Overall width (default: 55.0)
- `battery_height` - Overall height (default: 89.3)
- `battery_depth` - Overall depth/thickness (default: 23.1)
- `rail_width` - Side rail width for radio mount
- `contact_*` - Electrical contact positions

## Notes

⚠️ **Connector interface dimensions are estimated** based on typical Yaesu/Standard battery designs. If you have access to an actual battery or radio, please measure and submit corrections.

The battery attaches to the radio via:
1. Side rails that slide into grooves on the radio body
2. A spring-loaded latch at the bottom that clicks into place
3. Electrical contacts (typically 3-4 pins) at the top

## Sources

- [Sanwa System Service - FNB-V87LIA](https://sanwa-system-service.com/introduce/standard-fnb-v87lia/)
- [Sanwa System Service - FNB-V86LIA](https://sanwa-system-service.com/introduce/standard-fnb-v86lia/)

## License

This model is provided for personal/educational use. Not affiliated with Yaesu/Standard.
