#!/usr/bin/env node

/**
 * Icon Generator for Activity24 Cordova App
 * This script generates Android icons and splash screens from a source image
 * Usage: node create-icons.js [--source-image profile.png]
 */

const fs = require('fs');
const path = require('path');
const Canvas = require('canvas');

// Define icon and splash screen dimensions
const androidIcons = [
    { name: 'ldpi', width: 36, height: 36 },
    { name: 'mdpi', width: 48, height: 48 },
    { name: 'hdpi', width: 72, height: 72 },
    { name: 'xhdpi', width: 96, height: 96 },
    { name: 'xxhdpi', width: 144, height: 144 },
    { name: 'xxxhdpi', width: 192, height: 192 }
];

const androidSplashes = [
    { name: 'land-ldpi', width: 320, height: 426 },
    { name: 'land-mdpi', width: 320, height: 470 },
    { name: 'land-hdpi', width: 480, height: 640 },
    { name: 'land-xhdpi', width: 720, height: 960 },
    { name: 'port-ldpi', width: 426, height: 320 },
    { name: 'port-mdpi', width: 470, height: 320 },
    { name: 'port-hdpi', width: 640, height: 480 },
    { name: 'port-xhdpi', width: 960, height: 720 }
];

// Create directories if they don't exist
function createDirectoryIfNeeded(dir) {
    if (!fs.existsSync(dir)) {
        fs.mkdirSync(dir, { recursive: true });
        console.log(`Created directory: ${dir}`);
    }
}

// Generate a simple icon using canvas (no external image required)
function generateIcon(width, height, text, colors) {
    try {
        const canvas = new Canvas.Canvas(width, height);
        const ctx = canvas.getContext('2d');

        // Fill background with gradient
        const gradient = ctx.createLinearGradient(0, 0, width, height);
        gradient.addColorStop(0, colors.primary);
        gradient.addColorStop(1, colors.secondary);
        ctx.fillStyle = gradient;
        ctx.fillRect(0, 0, width, height);

        // Add border
        ctx.strokeStyle = 'rgba(255, 255, 255, 0.3)';
        ctx.lineWidth = 2;
        ctx.strokeRect(1, 1, width - 2, height - 2);

        // Add text
        ctx.fillStyle = 'white';
        ctx.font = `bold ${Math.floor(width / 3)}px Arial`;
        ctx.textAlign = 'center';
        ctx.textBaseline = 'middle';
        ctx.fillText(text, width / 2, height / 2);

        return canvas;
    } catch (error) {
        console.error(`Error generating icon: ${error}`);
        return null;
    }
}

// Generate splash screen
function generateSplash(width, height) {
    try {
        const canvas = new Canvas.Canvas(width, height);
        const ctx = canvas.getContext('2d');

        // Fill background with gradient
        const gradient = ctx.createLinearGradient(0, 0, width, height);
        gradient.addColorStop(0, '#007AFF');
        gradient.addColorStop(1, '#5AC8FA');
        ctx.fillStyle = gradient;
        ctx.fillRect(0, 0, width, height);

        // Main title
        ctx.fillStyle = 'white';
        ctx.font = 'bold 48px Arial';
        ctx.textAlign = 'center';
        ctx.textBaseline = 'middle';
        ctx.fillText('Activity24', width / 2, height / 2 - 40);

        // Subtitle
        ctx.font = '20px Arial';
        ctx.fillText('Mobile App', width / 2, height / 2 + 40);

        // Loading indicator
        const barWidth = Math.floor(width * 0.4);
        const barHeight = 4;
        const barX = (width - barWidth) / 2;
        const barY = height - 60;
        ctx.fillStyle = 'rgba(255, 255, 255, 0.3)';
        ctx.fillRect(barX, barY, barWidth, barHeight);

        return canvas;
    } catch (error) {
        console.error(`Error generating splash: ${error}`);
        return null;
    }
}

// Main execution
function main() {
    console.log('Activity24 - Icon Generator');
    console.log('===========================');
    console.log('');

    // Check if canvas library is available
    let canvasAvailable = true;
    try {
        require('canvas');
    } catch (error) {
        canvasAvailable = false;
        console.log('[INFO] canvas library not available. Trying alternative method...');
    }

    const iconDir = path.join(__dirname, 'res', 'icon', 'android');
    const splashDir = path.join(__dirname, 'res', 'screen', 'android');

    createDirectoryIfNeeded(iconDir);
    createDirectoryIfNeeded(splashDir);

    if (canvasAvailable) {
        const colors = {
            primary: '#007AFF',
            secondary: '#5AC8FA'
        };

        // Generate icons
        console.log('Generating Android icons...');
        androidIcons.forEach(icon => {
            try {
                const canvas = generateIcon(icon.width, icon.height, 'A24', colors);
                if (canvas) {
                    const filename = path.join(iconDir, `drawable-${icon.name}-icon.png`);
                    const out = fs.createWriteStream(filename);
                    canvas.createPNGStream().pipe(out);
                    console.log(`✓ Created: ${filename}`);
                }
            } catch (error) {
                console.error(`✗ Error creating icon ${icon.name}: ${error}`);
            }
        });

        // Generate splash screens
        console.log('');
        console.log('Generating splash screens...');
        androidSplashes.forEach(splash => {
            try {
                const canvas = generateSplash(splash.width, splash.height);
                if (canvas) {
                    const filename = path.join(splashDir, `drawable-${splash.name}-screen.png`);
                    const out = fs.createWriteStream(filename);
                    canvas.createPNGStream().pipe(out);
                    console.log(`✓ Created: ${filename}`);
                }
            } catch (error) {
                console.error(`✗ Error creating splash ${splash.name}: ${error}`);
            }
        });
    } else {
        console.log('[WARNING] canvas module not installed.');
        console.log('To generate icons, install canvas:');
        console.log('  npm install canvas');
        console.log('');
        console.log('Alternatively, you can manually:');
        console.log('1. Create your icon as profile.png');
        console.log('2. Use an online tool or ImageMagick to resize it');
        console.log('3. Place the resized images in the res/icon/android/ folder');
    }

    console.log('');
    console.log('Icon generation complete!');
}

main();
