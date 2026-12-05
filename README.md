# YT Media Downloader

A modern web application to download YouTube videos as MP4 or extract audio as MP3. Built with Node.js + Express backend and vanilla HTML/CSS/JavaScript frontend.

## 🌟 Features

- ✅ Fetch video information (title, duration, author, thumbnail)
- ✅ Download audio directly as MP3 format
- ✅ Download video as MP4, prioritizing 1080p at 60 fps when available
- ✅ Download transcript/subtitles (if available)
- ✅ **Playlist Downloader** — extract songs with thumbnails, pagination (50 per page), and selection
- ✅ **Batch Download** — download multiple URLs at once via file upload or manual entry
- ✅ **Per-song selection** — choose which songs to download from a playlist
- ✅ **Eliminate selected songs** — remove unwanted songs from playlist before download
- ✅ **Download individual song** — download one song at a time from playlist
- ✅ Modern, responsive dark theme UI with Inter font & Lucide icons
- ✅ **Donation modal** — support the project via Saweria, Trakteer, Ko-fi, PayPal, Crypto
- ✅ No server-side file storage (direct streaming)
- ✅ Error handling for common issues
- ✅ Docker-ready for easy deployment

## 📋 Prerequisites

- **Node.js** (v14 or higher)
- **Python** and the **yt-dlp** command-line tool
- **FFmpeg** (must be installed globally)

Install yt-dlp with pip:

```bash
python -m pip install --user --upgrade yt-dlp
```

### Installing FFmpeg

**Windows:**
1. Download from: https://www.gyan.dev/ffmpeg/builds/
2. Extract the archive
3. Add the `bin` folder to your system PATH
4. Verify installation: `ffmpeg -version`

**macOS:**
```bash
brew install ffmpeg
```

**Linux (Ubuntu/Debian):**
```bash
sudo apt update
sudo apt install ffmpeg
```

## 🚀 Setup Instructions

1. **Install Dependencies:**
   ```bash
   npm install
   ```

   Also install yt-dlp if it is not already available:
   ```bash
   python -m pip install --user --upgrade yt-dlp
   ```

2. **Start the Server:**
   ```bash
   npm start
   ```
   Or for development with auto-reload:
   ```bash
   npm run dev
   ```

3. **Open the Application:**
   Navigate to: http://localhost:3000

## 🎵 Usage

### Single Download
1. Copy a YouTube video URL (e.g., `https://www.youtube.com/watch?v=...`)
2. Paste it into the input field
3. Click "Fetch Info" to preview the video
4. Choose MP3 audio or MP4 video, then click the download button

### Playlist Downloader
1. Go to **Batch Download** tab → **Playlist Downloader** sub-tab
2. Paste a YouTube Playlist URL (e.g., `https://youtube.com/playlist?list=...`)
3. Click **Extract Playlist**
4. Browse songs with thumbnails (50 per page)
5. Select songs you want to download using checkboxes
6. Click **Download Terpilih** to download selected songs as a ZIP
7. Or click **Download** on individual song cards to download one by one
8. Use **Eliminasi Terpilih** to remove unwanted songs from the list
9. Use **‹ Sebelumnya / Selanjutnya ›** to navigate pages

### Manual Batch Download
1. Go to **Batch Download** tab → **Manual Batch Download** sub-tab
2. Upload a `.txt`, `.csv`, or `.list` file (one URL per line), or paste URLs directly
3. Click **Start Batch Download**
4. Monitor progress and download the ZIP when complete

## 📁 Project Structure

```
youtube-audio-downloader/
├── public/
│   ├── index.html      # Main HTML file
│   ├── style.css       # Styling
│   └── script.js       # Frontend logic
├── server.js           # Express backend
├── package.json        # Dependencies
├── .gitignore          # Git ignore rules
├── Dockerfile          # Docker build configuration
├── docker-compose.yml  # Docker Compose for local testing
├── railway.json        # Railway deployment config
├── render.yaml         # Render deployment config
├── .dockerignore       # Docker ignore rules
└── README.md           # This file
```

## 🔌 API Endpoints

### GET /api/info
Get video information without downloading.

**Parameters:**
- `url` - YouTube video URL

**Response:**
```json
{
  "title": "Video Title",
  "duration": "3:45",
  "author": "Channel Name",
  "thumbnail": "https://..."
}
```

### GET /api/download
Download video audio as MP3 stream.

**Parameters:**
- `url` - YouTube video URL
- `format` - `audio` (default) or `video`

**Response:**
- Audio/Video file stream

### GET /api/transcript
Download audio transcript/subtitles (if available).

**Parameters:**
- `url` - YouTube video URL

### GET /api/playlist
Extract playlist songs with pagination.

**Parameters:**
- `url` - YouTube Playlist URL
- `page` - Page number (default: 1)
- `limit` - Songs per page (default: 50, max: 200)

**Response:**
```json
{
  "songs": [
    {
      "url": "https://youtube.com/watch?v=...",
      "id": "VIDEO_ID",
      "title": "Song Title",
      "thumbnail": "https://...",
      "duration": "3:45",
      "position": 1
    }
  ],
  "page": 1,
  "limit": 50,
  "total": 150,
  "hasNext": true,
  "hasPrev": false,
  "totalPages": 3
}
```

### GET /api/batch-status/:jobId
Get batch job progress.

### POST /api/batch-download
Start batch download job.

**Body:**
```json
{
  "urls": ["https://youtube.com/watch?v=...", "..."]
}
```

### GET /api/batch-download/:jobId/download
Download ZIP file when batch is completed.

### POST /api/batch-cancel/:jobId
Cancel batch job and cleanup.

## 🐳 Docker Deployment

### Using Docker Compose (Local)

```bash
docker-compose up --build
```

Then open: http://localhost:3000

### Using Docker directly

```bash
docker build -t yt-downloader .
docker run -p 3000:3000 yt-downloader
```

### Deploy to Railway

1. Push your code to GitHub
2. Connect repository to [Railway](https://railway.app)
3. Railway will detect `Dockerfile` via `railway.json`
4. Add environment variables:
   - `NODE_ENV=production`
   - `PORT=3000`
5. Deploy

### Deploy to Render

1. Push your code to GitHub
2. Create a Web Service on [Render](https://render.com)
3. Select Docker environment
4. Render will use `render.yaml` and `Dockerfile` automatically
5. Add environment variable: `NODE_ENV=production`
6. Deploy

## 💝 Donation

Support the development of this application:

- [Saweria](https://saweria.co/) — Donasi lokal Indonesia
- [Trakteer](https://trakteer.id/) — Kopi untuk pengembang
- [Ko-fi](https://ko-fi.com/) — Internasional
- [PayPal](https://paypal.me/) — Global payment
- Cryptocurrency — BTC, ETH, USDT
- Transfer Bank — Kontak via email

Click the ❤️ icon in the header or footer to open the donation modal.

## 🧪 Testing Checklist

- [ ] Server starts without errors (`node server.js`)
- [ ] Application loads at http://localhost:3000
- [ ] Valid YouTube URL shows video information
- [ ] Video title, duration, and author display correctly
- [ ] Download MP3/MP4 works correctly
- [ ] Playlist extraction shows songs with thumbnails
- [ ] Playlist pagination works (50 songs per page)
- [ ] Song selection and elimination works
- [ ] Batch download via file upload works
- [ ] Batch download via manual URL entry works
- [ ] Invalid URL shows proper error message
- [ ] Unavailable/private video shows error
- [ ] UI is responsive on mobile devices
- [ ] Donation modal opens and closes correctly

## 🛠 Troubleshooting

### Error: "FFmpeg not found"
- Ensure FFmpeg is installed and available in your system PATH
- Run `ffmpeg -version` to verify
- On Windows, restart your terminal/IDE after adding FFmpeg to PATH

### Error: "Failed to fetch video information"
- Check that the YouTube URL is valid
- The video might be private, deleted, or region-restricted
- Some age-restricted videos require authentication (not supported)

### Error: "Video unavailable"
- The video may have been made private or deleted
- Try with a different public video
- Some videos have geographic restrictions

### Error: "Sign in to confirm your age"
- Age-restricted videos require YouTube authentication
- This feature is not supported in this basic version
- Use a different video without age restrictions

### Download fails or hangs
- Check your internet connection
- The video might be very long (conversion takes time)
- Ensure FFmpeg is properly installed
- Check server console for detailed error messages

### YouTube Rate Limit
- Playlist extraction is limited to 50 songs per page to avoid rate limiting
- Batch download processes 10 URLs at a time with 2-second delays
- Avoid downloading hundreds of songs in a single session

## ⚠️ Important Notes

⚠️ **Legal Disclaimer:** This tool is for personal use only. Respect copyright laws and YouTube's Terms of Service. Only download content you have permission to use.

⚠️ **YouTube API Changes:** YouTube frequently updates their platform, which may break this application. Regular maintenance and library updates may be required.

⚠️ **Production Use:** For production deployment, consider adding rate limiting, input sanitization, and proper authentication mechanisms.

## 📄 License

MIT License - Feel free to use and modify for personal projects.

## 🆘 Support

If you encounter issues:

1. Check the Troubleshooting section above
2. Ensure all dependencies are installed
3. Verify FFmpeg is accessible in your PATH
4. Check the server console for detailed error messages
5. Open an issue on GitHub