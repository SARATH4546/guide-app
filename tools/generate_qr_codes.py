"""
QR Code Generator for Campus Guide App

This script generates QR codes for all buildings and rooms defined in campus_data.json
Output: PNG images in qr_codes/ directory
"""

import qrcode
import json
import os
from pathlib import Path

def generate_qr_code(data, filename, logo_path=None):
    """Generate a QR code with optional logo"""
    qr = qrcode.QRCode(
        version=1,
        error_correction=qrcode.constants.ERROR_CORRECT_H,
        box_size=10,
        border=4,
    )
    qr.add_data(data)
    qr.make(fit=True)
    
    img = qr.make_image(fill_color="black", back_color="white")
    
    # Add logo if provided
    if logo_path and os.path.exists(logo_path):
        from PIL import Image
        logo = Image.open(logo_path)
        
        # Calculate logo size (max 20% of QR code)
        qr_width, qr_height = img.size
        logo_size = int(min(qr_width, qr_height) * 0.2)
        logo = logo.resize((logo_size, logo_size), Image.LANCZOS)
        
        # Paste logo in center
        logo_pos = ((qr_width - logo_size) // 2, (qr_height - logo_size) // 2)
        img.paste(logo, logo_pos)
    
    img.save(filename)
    return filename

def main():
    # Paths
    script_dir = Path(__file__).parent
    data_file = script_dir.parent / 'assets' / 'data' / 'campus_data.json'
    output_dir = script_dir / 'qr_codes'
    logo_path = None  # Optional: path to campus logo
    
    # Create output directory
    output_dir.mkdir(exist_ok=True)
    
    # Load campus data
    print("Loading campus data...")
    with open(data_file, 'r', encoding='utf-8') as f:
        data = json.load(f)
    
    campus_name = data['campus']['name']
    print(f"Generating QR codes for: {campus_name}\n")
    
    building_count = 0
    room_count = 0
    
    # Generate QR codes for each building
    for building in data['buildings']:
        building_id = building['id']
        building_name = building['name']
        qr_data = building['qrCode']
        
        # Generate building QR code
        filename = output_dir / f"{building_id}_building.png"
        generate_qr_code(qr_data, filename, logo_path)
        building_count += 1
        print(f"✓ Generated: {building_name} ({building_id})")
        
        # Generate QR codes for rooms
        for floor in building['floors']:
            floor_level = floor['level']
            
            for room in floor['rooms']:
                room_id = room['id']
                room_name = room['name']
                room_number = room['number']
                qr_data = room['qrCode']
                
                # Generate room QR code
                filename = output_dir / f"{room_id}.png"
                generate_qr_code(qr_data, filename, logo_path)
                room_count += 1
                print(f"  ✓ Generated: {room_name} ({room_number})")
    
    print(f"\n{'='*50}")
    print(f"QR Code Generation Complete!")
    print(f"{'='*50}")
    print(f"Buildings: {building_count}")
    print(f"Rooms: {room_count}")
    print(f"Total QR Codes: {building_count + room_count}")
    print(f"\nOutput directory: {output_dir.absolute()}")
    print(f"\nNext steps:")
    print(f"1. Review generated QR codes")
    print(f"2. Test scanning with Campus Guide app")
    print(f"3. Print on appropriate materials")
    print(f"4. Install at designated locations")

if __name__ == "__main__":
    try:
        main()
    except FileNotFoundError as e:
        print(f"Error: Could not find file - {e}")
        print("Make sure campus_data.json exists in assets/data/")
    except Exception as e:
        print(f"Error: {e}")
        import traceback
        traceback.print_exc()
