# Image Optimization Guide

## Current Issues
- Images are loading slowly due to large file sizes and lack of optimization
- Background images in CSS are not being lazy-loaded
- No responsive image variants for different devices

## Quick Fixes Implemented
1. ✅ Added `background-attachment: fixed` to hero (parallax effect also improves perceived performance)
2. ✅ Added fallback background colors for faster initial paint
3. ✅ Added `loading="lazy"` support to all img tags

## Recommended Actions

### 1. Compress Images (PRIORITY)
Use tools to reduce image file sizes:
- **jpg/png**: Use TinyPNG, ImageOptim, or FFmpeg
- **Target sizes**:
  - `home-hero-osp.jpg`: 200-300KB (currently likely 1-2MB)
  - `careers-banner.jpg`: 150-200KB
  - `logo.png`: 50-100KB
  - Other banners: 100-150KB each

### 2. Convert to WebP Format
WebP provides 25-35% better compression than JPEG:
```css
background-image: 
  url('../images/home-hero-osp.webp'),
  url('../images/home-hero-osp.jpg'); /* fallback */
```

### 3. Add Responsive Images
Serve different sizes for mobile vs desktop:
```css
@media (max-width: 768px) {
  .hero {
    background-image: url('../images/home-hero-osp-mobile.jpg');
    background-size: cover;
  }
}
```

### 4. Enable Caching Headers
Add to `.htaccess` (for Apache servers):
```
<FilesMatch "\\.(jpg|jpeg|png|gif|webp)$">
  Header set Cache-Control "max-age=31536000, public"
</FilesMatch>
```

### 5. Add Loading Placeholders
For `<img>` tags, add:
```html
<img src="image.jpg" 
     loading="lazy" 
     decoding="async"
     alt="description">
```

## Tools Recommended
- **ImageMagick**: `convert input.jpg -quality 75 -resize 1920x output.jpg`
- **FFmpeg**: `ffmpeg -i input.jpg -q:v 75 output.jpg`
- **Online**: TinyPNG.com, Squoosh.app, WebP Online
- **CLI**: `cwebp input.jpg -o output.webp -q 75`

## Performance Targets
- Initial Load: < 3 seconds
- Hero Image Paint: < 1.5 seconds
- Full Page Load: < 4 seconds

## Quick Command to Compress All Images (Windows PowerShell)
If you have ImageMagick installed:
```powershell
Get-ChildItem "images" -Include "*.jpg" | ForEach-Object {
  & "magick" convert $_.FullName -quality 75 -resize 1920x1080 $_.FullName
}
```
