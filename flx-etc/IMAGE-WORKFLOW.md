# FLX ETC Image Workflow

## Quick Start

```bash
# Set your OpenAI API key
export OPENAI_API_KEY="your-key-here"

# Generate images
./generate-images.sh flower    # Grapevine decal
./generate-images.sh wine      # Wine country decal
./generate-images.sh lake      # Lake life decal
./generate-images.sh all       # All three at once
./generate-images.sh custom "Finger Lakes Forever"  # Custom text
```

## What It Does

1. Generates product images using DALL-E 3
2. Saves them with timestamps to `images/` folder
3. Organized by product type
4. Ready for upload to Etsy/Printify

## Requirements

- OpenAI API key with DALL-E access
- curl installed

## Cost

~$0.04 per image (DALL-E 3 standard quality)

## Next Steps

Want me to also generate:
- Etsy listing descriptions?
- Product mockups (laptop/car mockups)?
- Batch generation for multiple designs?
