Buku + Rofi Bookmark Launcher with Browser Chooser

A lightweight and efficient bookmark launcher for Linux that integrates Buku and Rofi, allowing you to quickly search your bookmarks and open them with multiple browsers, optionally through ProxyChains. This script is designed for keyboard-driven workflows and minimal desktop environments.

✨ Features

Browse and search Buku bookmarks via Rofi

Open links with different browsers: Epiphany, Epiphany (via ProxyChains), Falkon, Firefox, Chromium

Clean and readable bookmark list

Optional proxy support per-launch (no global proxy needed)

Fast, simple, and dependency-light

Pure Bash script

🧰 Dependencies

Make sure the following packages are installed:

sudo apt install buku rofi proxychains

Browsers (install what you need):

sudo apt install epiphany-browser falkon firefox chromium

📁 Installation

Clone the repository:

git clone https://github.com/YOUR_USERNAME/YOUR_REPO_NAME.git

Make the script executable:

chmod +x buku-rofi-browser.sh

(Optional) Move it to a directory in your $PATH:

mv buku-rofi-browser.sh ~/.local/bin/buku-rofi

▶️ Usage

Run the script:

buku-rofi

Workflow

Rofi opens with your Buku bookmarks

Select a bookmark

Choose a browser from the second Rofi menu

The URL opens in the selected browser

🌍 Proxy Mode

The Epiphany (Proxy) option launches the browser using proxychains:

proxychains epiphany-browser URL

Useful when:

You want selective proxy usage

You don’t want to proxy your entire system

You’re working in restricted networks

Make sure your /etc/proxychains.conf is properly configured.

🖌 Customization
Rofi Theme

The script uses a theme named arthur. Change it to any theme you prefer:

rofi -theme your-theme-name

Add More Browsers

You can easily add more browsers by editing the browser list and the case block:

"Brave")
    brave-browser "$BOOKMARK_URL" &
    ;

🛡 Safety Notes

The script safely exits if no bookmark or browser is selected

URL extraction is handled via tab-separated Buku output

All browsers are launched in the background

📜 License

MIT License
Feel free to fork, modify, and share.

⭐ Credits

Buku: https://github.com/jarun/buku

Rofi: https://github.com/davatorium/rofi

Linux open-source ecosystem ❤️

🚀 Why This Script?

Because bookmarks should be fast, keyboard-driven, browser-agnostic, and proxy-aware. Enjoy! 😄
