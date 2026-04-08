#!/bin/bash
# Script to generate Android icons from a source image or create placeholder

# Icon sizes for Android
# ldpi: 36x36
# mdpi: 48x48  
# hdpi: 72x72
# xhdpi: 96x96
# xxhdpi: 144x144
# xxxhdpi: 192x192

# If you have ImageMagick installed, you can generate icons from a source image
# convert profile.png -resize 36x36 res/icon/android/drawable-ldpi-icon.png
# convert profile.png -resize 48x48 res/icon/android/drawable-mdpi-icon.png
# etc.

# For now, create placeholder images using ImageMagick
# You'll need to replace profile.png with your actual profile picture

echo "Creating placeholder icons..."

# Create a temporary base image (you can replace this with your actual profile picture)
# This creates a simple blue square with "A24" text

for size in "36x36:ldpi" "48x48:mdpi" "72x72:hdpi" "96x96:xhdpi" "144x144:xxhdpi" "192x192:xxxhdpi"; do
    IFS=':' read -r dimensions density <<< "$size"
    convert -size $dimensions xc:'#007AFF' \
        -gravity center \
        -fill white \
        -font Arial \
        -pointsize $((${dimensions%x*} / 3)) \
        -annotate +0+0 'A24' \
        "res/icon/android/drawable-${density}-icon.png"
    echo "Created drawable-${density}-icon.png"
done

# Create splash screens for Android
# ldpi: 320x426
# mdpi: 320x470
# hdpi: 480x640
# xhdpi: 720x960

for dim_density in "320x426:land-ldpi" "320x470:land-mdpi" "480x640:land-hdpi" "720x960:land-xhdpi" "320x426:port-ldpi" "320x470:port-mdpi" "480x640:port-hdpi" "720x960:port-xhdpi"; do
    IFS=':' read -r dimensions density <<< "$dim_density"
    convert -size $dimensions gradient:'#007AFF-#5AC8FA' \
        -gravity center \
        -fill white \
        -font Arial \
        -pointsize 48 \
        -annotate +0+-50 'Activity24' \
        -pointsize 20 \
        -annotate +0+50 'Mobile App' \
        "res/screen/android/drawable-${density}-screen.png"
    echo "Created drawable-${density}-screen.png"
done

echo "Icon generation complete!"
