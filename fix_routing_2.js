const fs = require('fs');
const path = require('path');

function replaceInDir(dir) {
    const files = fs.readdirSync(dir);
    for (const file of files) {
        const fullPath = path.join(dir, file);
        if (fs.statSync(fullPath).isDirectory()) {
            replaceInDir(fullPath);
        } else if (fullPath.endsWith('.dart')) {
            let content = fs.readFileSync(fullPath, 'utf8');
            let original = content;
            
            // Replace context.go with context.push for temples and scriptures routes
            // Only when they have an additional path parameter (detail views and categories)
            content = content.replace(/context\.go\('\/temples\//g, "context.push('/temples/");
            content = content.replace(/context\.go\('\/scriptures\//g, "context.push('/scriptures/");
            
            // Fix back button hardcodes for temples
            content = content.replace(/onPressed: \(\) => context\.go\('\/temples'\)/g, "onPressed: () { if (context.canPop()) context.pop(); else context.go('/temples'); }");
            
            // Fix back button hardcodes for scriptures
            content = content.replace(/onPressed: \(\) => context\.go\('\/scriptures'\)/g, "onPressed: () { if (context.canPop()) context.pop(); else context.go('/scriptures'); }");
            
            // Fix back button with dynamic paths (like /scriptures/${widget.scriptureId})
            content = content.replace(/onPressed: \(\) => context\.go\('(\/scriptures\/[^']+)'\)/g, "onPressed: () { if (context.canPop()) context.pop(); else context.go('$1'); }");

            if (content !== original) {
                fs.writeFileSync(fullPath, content);
                console.log('Updated', fullPath);
            }
        }
    }
}

replaceInDir('c:/Users/user/OneDrive/Desktop/Santhana/sanatana_darshan/lib');
