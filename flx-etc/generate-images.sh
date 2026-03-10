#!/bin/bash
# FLX ETC Image Generator
# Generates Finger Lakes themed decal/sticker designs using OpenAI DALL-E 3

set -e

# Configuration
OUTPUT_DIR="${HOME}/workspace/flx-etc/images"
OPENAI_API_KEY="${OPENAI_API_KEY:-}"

# Check for API key
if [ -z "$OPENAI_API_KEY" ]; then
    echo "Error: OPENAI_API_KEY not set"
    echo "Add to ~/.env: OPENAI_API_KEY=your_key_here"
    exit 1
fi

# Create output directory
mkdir -p "$OUTPUT_DIR"

# Generate timestamped filename
timestamp=$(date +%Y%m%d_%H%M%S)

# Function to generate image
generate_image() {
    local prompt="$1"
    local filename="$2"
    local style="${3:-vivid}"
    
    echo "Generating: $filename"
    
    response=$(curl -s https://api.openai.com/v1/images/generations \
        -H "Content-Type: application/json" \
        -H "Authorization: Bearer $OPENAI_API_KEY" \
        -d "{
            \"model\": \"dall-e-3\",
            \"prompt\": \"$prompt\",
            \"n\": 1,
            \"size\": \"1024x1024\",
            \"quality\": \"standard\",
            \"style\": \"$style\"
        }")
    
    # Extract image URL
    image_url=$(echo "$response" | grep -o '"url": "[^"]*"' | cut -d'"' -f4)
    
    if [ -z "$image_url" ]; then
        echo "Error: Failed to generate image"
        echo "Response: $response"
        return 1
    fi
    
    # Download image
    curl -s -L "$image_url" -o "$OUTPUT_DIR/${filename}_${timestamp}.png"
    echo "Saved: $OUTPUT_DIR/${filename}_${timestamp}.png"
}

# Product-specific prompts

generate_flower_decal() {
    generate_image \
        "A minimalist Finger Lakes New York decal design featuring a stylized grapevine with three grapes, clean vector-style illustration, white background, suitable for car window decal, bold lines, single color navy blue, vintage travel sticker aesthetic" \
        "flx_flower_decal" \
        "vivid"
}

generate_wine_decal() {
    generate_image \
        "Finger Lakes wine country decal design, silhouette of wine glass with vineyard hills in background, retro outdoor adventure style, white background, bold simple lines, suitable for vinyl car decal, forest green color" \
        "flx_wine_decal" \
        "vivid"
}

generate_lake_decal() {
    generate_image \
        "Finger Lakes lake life decal, simple wave pattern with 'FLX' text integrated, minimalist outdoor adventure style, white background, bold clean lines, navy blue, suitable for water bottle or car window" \
        "flx_lake_decal" \
        "vivid"
}

generate_custom_text() {
    local text="$1"
    generate_image \
        "A vintage travel sticker style decal with text '${text}', Finger Lakes New York theme, retro color palette of navy blue and cream, distressed texture, white background, suitable for vinyl decal" \
        "flx_custom_${text// /_}" \
        "vivid"
}

# Main execution
case "${1:-}" in
    flower)
        generate_flower_decal
        ;;
    wine)
        generate_wine_decal
        ;;
    lake)
        generate_lake_decal
        ;;
    custom)
        if [ -z "${2:-}" ]; then
            echo "Usage: $0 custom 'Your Text Here'"
            exit 1
        fi
        generate_custom_text "$2"
        ;;
    all)
        generate_flower_decal
        generate_wine_decal
        generate_lake_decal
        ;;
    *)
        echo "FLX ETC Image Generator"
        echo ""
        echo "Usage: $0 [command] [options]"
        echo ""
        echo "Commands:"
        echo "  flower       - Generate flower/grapevine decal"
        echo "  wine         - Generate wine country decal"
        echo "  lake         - Generate lake life decal"
        echo "  custom 'text' - Generate custom text decal"
        echo "  all          - Generate all standard designs"
        echo ""
        echo "Images saved to: $OUTPUT_DIR"
        exit 1
        ;;
esac

echo "Done!"
