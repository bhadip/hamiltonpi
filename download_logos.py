import os
import requests
from bs4 import BeautifulSoup
from urllib.parse import urljoin

url = "https://home.hamiltonpi.co.id/"
headers = {'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64)'}
response = requests.get(url, headers=headers)
soup = BeautifulSoup(response.text, 'html.parser')

os.makedirs('logos', exist_ok=True)

print("Downloading logos...\n")
html_snippets = []

# Find all images on the page
imgs = soup.find_all('img')
for i, img in enumerate(imgs):
    src = img.get('src')
    if not src: continue
    src = urljoin(url, src)
    
    try:
        img_data = requests.get(src, headers=headers, timeout=5).content
        # Only download files larger than 1KB (filters out tiny icons/tracking pixels)
        if len(img_data) > 1000:
            ext = src.split('.')[-1].split('?')[0]
            if ext not in ['png', 'jpg', 'jpeg', 'svg', 'webp']: ext = 'png'
            filename = f"logos/logo_{i}.{ext}"
            with open(filename, 'wb') as f:
                f.write(img_data)
            # Generate the HTML snippet for the marquee
            html_snippets.append(f'<div class="client-badge"><img src="{filename}" alt="Client {i}" onerror="this.style.display=\'none\';this.parentNode.textContent=\'Client {i}\';"></div>')
            print(f"Downloaded: {filename}")
    except Exception as e:
        pass

print("\n" + "="*50)
print("COPY THE HTML BELOW INTO YOUR MARQUEE SECTION (BOTH SET 1 AND SET 2):")
print("="*50 + "\n")
for snippet in html_snippets:
    print(snippet)
