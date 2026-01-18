# QR Code Generation Guide

## 📱 QR Code Format

Campus Guide uses a specific QR code format for location identification:

### Building QR Code
```
CAMPUS:BUILDING_ID
```
Example: `CAMPUS:bld_001`

### Room QR Code
```
CAMPUS:BUILDING_ID:ROOM:ROOM_ID
```
Example: `CAMPUS:bld_001:ROOM:room_001_101`

## 🖨️ Generating QR Codes

### Method 1: Online Generator (Quick & Easy)

1. **Visit QR Code Generator:**
   - https://www.qr-code-generator.com/
   - https://www.qrcode-monkey.com/
   - https://qr.io/

2. **Select "Text" or "URL" type**

3. **Enter your QR code string:**
   - For building: `CAMPUS:bld_001`
   - For room: `CAMPUS:bld_001:ROOM:room_001_101`

4. **Customize (optional):**
   - Add campus logo in center
   - Choose colors (keep high contrast)
   - Adjust error correction level (High recommended)

5. **Download:**
   - Format: PNG or SVG
   - Resolution: At least 300 DPI for printing

### Method 2: Python Script (Batch Generation)

Create a Python script to generate all QR codes at once:

```python
# qr_generator.py
import qrcode
import json

# Load campus data
with open('../assets/data/campus_data.json', 'r') as f:
    data = json.load(f)

# Create output directory
import os
os.makedirs('qr_codes', exist_ok=True)

# Generate QR codes for buildings
for building in data['buildings']:
    # Building QR code
    qr = qrcode.QRCode(
        version=1,
        error_correction=qrcode.constants.ERROR_CORRECT_H,
        box_size=10,
        border=4,
    )
    qr.add_data(building['qrCode'])
    qr.make(fit=True)
    
    img = qr.make_image(fill_color="black", back_color="white")
    img.save(f"qr_codes/{building['id']}_building.png")
    
    # Room QR codes
    for floor in building['floors']:
        for room in floor['rooms']:
            qr = qrcode.QRCode(
                version=1,
                error_correction=qrcode.constants.ERROR_CORRECT_H,
                box_size=10,
                border=4,
            )
            qr.add_data(room['qrCode'])
            qr.make(fit=True)
            
            img = qr.make_image(fill_color="black", back_color="white")
            img.save(f"qr_codes/{room['id']}.png")

print("QR codes generated successfully!")
```

**Run the script:**
```bash
# Install required package
pip install qrcode[pil]

# Run generator
python qr_generator.py
```

### Method 3: Flutter App (Future Feature)

A QR code generator will be added to the admin panel for easy generation within the app.

## 📐 QR Code Sizes

### Recommended Sizes for Printing:

| Location | Size | Distance | Resolution |
|----------|------|----------|------------|
| Building Entrance | 15x15 cm | 2-3 meters | 300 DPI |
| Room Door | 10x10 cm | 1-2 meters | 300 DPI |
| Corridor Sign | 12x12 cm | 2 meters | 300 DPI |
| Information Board | 20x20 cm | 3-5 meters | 300 DPI |

### Calculation Formula:
```
Minimum QR Code Size (cm) = Scanning Distance (cm) / 10
```

## 🎨 Design Guidelines

### 1. High Contrast
- Use black QR code on white background
- Or white QR code on dark background
- Avoid low-contrast color combinations

### 2. Error Correction Level
- **Low (L):** 7% damage recovery
- **Medium (M):** 15% damage recovery
- **Quartile (Q):** 25% damage recovery
- **High (H):** 30% damage recovery ✅ **Recommended**

### 3. Quiet Zone
- Maintain white border around QR code
- Minimum 4 modules (squares) wide

### 4. Logo Integration (Optional)
- Place campus logo in center
- Maximum 20% of QR code area
- Use high error correction (H level)

## 🖨️ Printing Guidelines

### Material Selection:
1. **Indoor (Dry Areas):**
   - Standard paper with lamination
   - Vinyl stickers
   - Acrylic signs

2. **Outdoor/High Traffic:**
   - Weather-resistant vinyl
   - Aluminum composite panels
   - UV-protected lamination

### Printing Specifications:
```
Format: PNG or PDF
Resolution: 300 DPI minimum
Color Mode: CMYK (for professional printing)
Size: As per location requirements
Bleed: 3mm (if applicable)
```

## 📍 Placement Strategy

### Building Entrances:
- **Location:** Main entrance, clearly visible
- **Height:** 1.5 - 1.8 meters from ground
- **Quantity:** 1-2 per entrance
- **Include:** Building name label below QR code

### Room Doors:
- **Location:** Right side of door frame
- **Height:** 1.4 - 1.6 meters
- **Quantity:** 1 per room
- **Include:** Room number label

### Corridor Intersections:
- **Location:** Wall at intersection
- **Height:** 1.5 meters
- **Purpose:** Wayfinding checkpoints

### Information Boards:
- **Location:** Campus map boards
- **Purpose:** Quick access to navigation

## 🏷️ Labeling Template

Create labels with:
```
┌─────────────────────┐
│   [QR CODE IMAGE]   │
│                     │
│   Building Name     │
│   Room Number       │
│   "Scan for Info"   │
└─────────────────────┘
```

## ✅ Quality Checklist

Before printing:
- [ ] QR code scans correctly with test app
- [ ] High resolution (300 DPI minimum)
- [ ] Correct format string
- [ ] Sufficient contrast
- [ ] Appropriate size for distance
- [ ] Error correction level: High
- [ ] Quiet zone present

After printing:
- [ ] Test scan from intended distance
- [ ] Test in different lighting conditions
- [ ] Verify correct location displayed in app
- [ ] Check durability of material
- [ ] Ensure secure mounting

## 📊 QR Code Inventory

Keep track of printed QR codes:

| QR Code ID | Location | Type | Date Printed | Status |
|------------|----------|------|--------------|--------|
| bld_001 | CS Building Entrance | Building | 2024-01-15 | Active |
| room_001_101 | CSE-101 Door | Room | 2024-01-15 | Active |

## 🔄 Maintenance

### Regular Checks:
- Monthly: Verify QR codes are scannable
- Quarterly: Check for damage or fading
- Annually: Replace worn QR codes

### Replacement Triggers:
- Physical damage
- Fading or discoloration
- Scanning failures
- Location changes

## 💡 Pro Tips

1. **Test Before Mass Printing:** Print one sample and test thoroughly
2. **Backup Codes:** Keep digital copies of all QR codes
3. **Documentation:** Photograph each QR code placement
4. **Redundancy:** Place backup QR codes in high-traffic areas
5. **Accessibility:** Ensure QR codes are accessible to wheelchair users

## 🎯 Best Practices

### DO:
✅ Use high error correction
✅ Test scans before printing
✅ Use weather-resistant materials outdoors
✅ Maintain consistent placement height
✅ Include text labels with QR codes

### DON'T:
❌ Use low-contrast colors
❌ Print too small for scanning distance
❌ Place in direct sunlight (causes fading)
❌ Cover QR codes with protective glass (causes glare)
❌ Forget to test after installation

## 📱 Testing QR Codes

1. **Use the Campus Guide app**
2. **Test from various distances**
3. **Test in different lighting**
4. **Test with different phones**
5. **Verify correct location displayed**

## 🆘 Troubleshooting

### QR Code Won't Scan:
- Check lighting (avoid glare)
- Ensure camera is steady
- Clean QR code surface
- Verify QR code is not damaged
- Check app camera permissions

### Wrong Location Displayed:
- Verify QR code format string
- Check campus data JSON
- Ensure building/room IDs match

---

**Ready to generate QR codes? Start with a few test prints! 🎯**
