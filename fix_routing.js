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
            
            // Replace context.go with context.push for detail routes
            content = content.replace(/context\.go\('\/slokas\/detail\//g, "context.push('/slokas/detail/");
            content = content.replace(/context\.go\('\/slokas\/mantra\//g, "context.push('/slokas/mantra/");
            
            // Fix back button behavior in error/loading states
            content = content.replace(/onPressed: \(\) => context\.go\('\/slokas'\),/g, "onPressed: () { if (context.canPop()) context.pop(); else context.go('/slokas'); },");
            
            // Fix back button in _buildHero (Navigator.pop to context.pop)
            content = content.replace(/if \(Navigator\.of\(context\)\.canPop\(\)\) \{\s*Navigator\.of\(context\)\.pop\(\);\s*\} else \{\s*context\.go\('\/slokas'\);\s*\}/g, "if (context.canPop()) { context.pop(); } else { context.go('/slokas'); }");

            if (content !== original) {
                fs.writeFileSync(fullPath, content);
                console.log('Updated', fullPath);
            }
        }
    }
}

replaceInDir('c:/Users/user/OneDrive/Desktop/Santhana/sanatana_darshan/lib');
