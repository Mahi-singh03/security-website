# Ontario Security Protection Website

Professional security solutions website built with HTML, CSS, and JavaScript.

## GitHub Pages Setup

This website is configured to work perfectly with GitHub Pages.

### Key Configurations:

- **Relative Paths**: All links use relative paths (e.g., `href='index.html'`) for proper routing on GitHub Pages
- **Asset Paths**: CSS and image paths use relative paths from each file location
- **Config File**: `_config.yml` is configured for proper Jekyll processing
- **No Jekyll Processing**: `.nojekyll` file ensures static HTML is served correctly

### File Structure:

```
├── index.html           # Home page
├── about.html           # About Us page
├── serivices.html       # Services page (note: typo in filename)
├── careers.html         # Careers page
├── contact.html         # Contact page
├── css/
│   └── style.css        # Main stylesheet
├── images/              # Image assets
├── _config.yml          # GitHub Pages configuration
├── .nojekyll            # Disable Jekyll processing
└── README.md            # This file
```

### Pages:

- **Home** (`index.html`) - Main landing page with hero section and services overview
- **About** (`about.html`) - Company information, mission, vision, and values
- **Services** (`serivices.html`) - Complete security solutions offered
- **Careers** (`careers.html`) - Job listings and employment opportunities
- **Contact** (`contact.html`) - Contact information and contact form

### Deployment:

The site is ready to deploy to GitHub Pages:

1. Push changes to your repository
2. Go to Settings → Pages → Source and set to `main` branch
3. Your site will be live at: `https://mahi-singh03.github.io/security-website`

### Notes:

- All navigation links are relative paths for compatibility
- CSS is properly linked from all pages
- All image paths are relative and working
- Contact form uses Netlify Forms (ensure form name matches)
- WhatsApp and AI Chat features are configured with proper styling

### Recent Fixes Applied:

✅ Fixed all absolute paths to relative paths
✅ Corrected CSS image URL references  
✅ Removed non-existent video file references
✅ Fixed CSS syntax errors
✅ Added GitHub Pages configuration
✅ Ensured proper asset path resolution

---

For more information about Ontario Security Protection, visit the website.
