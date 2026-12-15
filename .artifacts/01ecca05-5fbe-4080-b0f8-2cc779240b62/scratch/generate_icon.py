import os

try:
    from PIL import Image, ImageDraw, ImageFont

    # Create a 512x512 professional app icon
    img = Image.new('RGBA', (512, 512), (30, 136, 229, 255)) # Blue background
    draw = ImageDraw.Draw(img)

    # Draw rounded rectangle background or inner card
    draw.rounded_rectangle([40, 40, 472, 472], radius=60, fill=(255, 255, 255, 255))

    # Draw top header of calendar (blue banner)
    draw.rounded_rectangle([40, 40, 472, 160], radius=60, fill=(30, 136, 229, 255))
    draw.rectangle([40, 120, 472, 160], fill=(30, 136, 229, 255))

    # Draw binder rings
    draw.ellipse([140, 20, 180, 80], fill=(189, 195, 199, 255))
    draw.ellipse([332, 20, 372, 80], fill=(189, 195, 199, 255))

    # Draw date number "25" or "15"
    try:
        font = ImageFont.truetype("arial.ttf", 160)
    except:
        font = ImageFont.load_default()

    draw.text((180, 220), "15", fill=(30, 136, 229, 255), font=font)

    os.makedirs("assets/icon", exist_ok=True)
    img.save("assets/icon/app_icon.png")
    print("App icon generated successfully using PIL!")
except Exception as e:
    print(f"PIL error: {e}, creating solid PNG bytes...")
    # Fallback: create a valid minimal PNG file if PIL is not installed
    os.makedirs("assets/icon", exist_ok=True)
    # 1x1 blue PNG base64 decoded or similar, or simple valid PNG header
    png_data = b'\x89PNG\r\n\x1a\n\x00\x00\x00\rIHDR\x00\x00\x01 \x00\x00\x01 \x08\x02\x00\x00\x00\x90wS\xde\x00\x00\x00\x0cIDATx\x9cc\xf8\xcf\xc0\x00\x00\x03\x01\x01\x00\x18\xdd\x8d\xb0\x00\x00\x00\x00IEND\xaeB`\x82'
    with open("assets/icon/app_icon.png", "wb") as f:
        f.write(png_data)
    print("Fallback PNG created!")
