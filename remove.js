const fs = require('fs');

for (let i = 1; i <= 5; i++) {
    let file = 'artikel-' + i + '.html';
    if (fs.existsSync(file)) {
        let content = fs.readFileSync(file, 'utf8');
        // Remove the <!-- Promo GIF x --> comments
        content = content.replace(/\s*<!-- Promo GIF \d+ -->/g, '');
        // Remove the img tags with promo-gif class
        content = content.replace(/\s*<img class="promo-gif[\s\S]*?>/g, '');
        fs.writeFileSync(file, content);
        console.log('Processed ' + file);
    }
}
