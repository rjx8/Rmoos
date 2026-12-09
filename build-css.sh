#!/bin/sh
# يبني tailwind.css ويحدّث رقم الإصدار بالصفحة (عشان المتصفح ما يستخدم نسخة قديمة مخزّنة)
set -e
cd "$(dirname "$0")"
printf '@tailwind base;@tailwind components;@tailwind utilities;' > /tmp/rmoos-in.css
npx --yes tailwindcss@3.4.17 -c tailwind.config.js -i /tmp/rmoos-in.css -o tailwind.css --minify
V=$(md5sum tailwind.css | cut -c1-8)
sed -i "s#tailwind.css?v=[A-Za-z0-9]*#tailwind.css?v=$V#" index.html
echo "tailwind.css?v=$V"
