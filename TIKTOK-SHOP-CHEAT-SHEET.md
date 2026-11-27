# MoneyPrinterTurbo • TikTok Shop cheat sheet

**The everyday formula**  
Pick one shopper question → show the exact item → use one approved voice track → export one vertical video → attach the product in TikTok → compare clicks and orders.

Use MPTurbo as your editing desk. Give it the clips and voice you want customers to see and hear. It can also draft scripts, find footage and call video-generation services when you deliberately choose those options. Start with the assets you already own. This guide follows the English desktop interface in v1.3.11.

## First win on the Mac • no generation credits

In the Mac setup kit, double-click the **Render … .command** file named for your character after setup. It uses the approved MP4, its matching voice track and the saved settings, then opens the rendered video. This is a test of the assembly process using existing footage. Expect the same performance and voice. The actual footage, audio and provider keys belong on your Mac.

## Make one video yourself • three steps

1. **Configure the AI model once, if you want help writing.** Finish the tour with **Done**. Open **Settings → LLM Settings**. An LLM is the tool that writes text. For a Mac already running Ollama, choose **Ollama**, leave the API key blank, enter `http://localhost:11434/v1` for **Base URL**, and enter the exact installed model name shown by `ollama list`. Click **Test Model Connection**. For a cloud provider, use its own key, server address and model name. Store the key in Settings. You can skip this entire step for the supplied local render.
2. **Configure the video.** Enter a **Video Subject**, paste the approved words into **Video Script**, then use the settings below. For the first manual test, the files are in Finder → the character folder created by the kit under **Documents**. For a writing-assisted draft, enter your topic and use **Generate Script & Keywords with AI** before selecting footage. Read every resulting product claim.
3. **Generate and check.** Click **Generate Video** once. At the top, open **Task Manager**, select the job, and use **Open Folder** or **Download Video** when it finishes. Watch the whole MP4 on your phone with sound. Check the first frame, product details, spoken words, lip timing and final held shot. Keep the approved original as your comparison.

| Control | Choose this for the first pants ad | Why |
|---|---|---|
| Video Source → Local file → Upload Local Files | `Approved.mp4` | Keeps the exact presenter, pants and performance. |
| Video Aspect Ratio / Source Frame Fit | Portrait 9:16 / Fit (black bars) | Exports 1080 × 1920 and preserves the waistband and hem at the frame edges. Matching portrait footage fills the frame. |
| Concatenation / Transition / Clip Speed | Sequential / None / 1× | Protects the order and natural timing of a spoken demonstration. |
| Maximum Clip Duration / Videos per Run | 16 seconds / 1 | The approved take lasts 15 seconds. The first setting caps each source segment. It does not set total runtime. |
| Voiceover Mode / Voiceover Volume | Upload → `Approved-voice.wav` / 100% | Keeps the approved delivery. Use a matching-length track to preserve timing. |
| Background Music / Subtitles / Auto-Publish | None / Off / Off | Produces a clean review copy and leaves publishing under your control. |

**Finding files later.** In the desktop app, **Settings → General** shows its storage folder. The Mac kit uses a separate **Local Assembly** folder for its test runs. For another ad, give the new files their own folder.

## What the app can do

| Capability | What you can do with it |
|---|---|
| Script and keyword writing | Supply exact copy or generate multilingual drafts, rewrites and search terms. Set paragraph count and custom instructions. Some providers offer multiple candidate scripts and target durations. |
| Writing providers | Use a local Ollama model, a supported cloud model or gateway, or eligible ChatGPT/Codex sign-in. The model for writing, the voice service and the footage provider are separate choices. |
| Product footage and stock | Import local clips or photos. Search Pexels, Pixabay, Coverr or Aigei for supporting footage. Optional TwelveLabs ranking helps with stock searches. Use actual item footage for details that drive a purchase. |
| AI video and images | Generate shots with supported services including Ark Seedance, WaveSpeed, OFox, MuAPI, useapi.net and others. Generate stills through compatible image services, local SDXL or eligible Codex image access. Apply static or slow zoom to stills. Check the selected service’s account and cost. A CapCut subscription alone does not establish API access here. |
| Editing and formats | Choose portrait, landscape or square. Set clip length and speed, fit or crop, order, transitions and variants per run. Match visuals to the script when sourcing footage. Keep original-speed dialogue for on-camera speech. |
| Voice and music | Upload approved narration, synthesize speech or select no voiceover. Preview voices or a whole read. Adjust voice volume and supported speech speed. Edge TTS is a network option without an API key. Other choices include ElevenLabs, Azure, Gemini, Kokoro and supported reference-voice services. Use music presets, upload a licensed track or generate music through supported providers. Set music volume separately. |
| Captions | Use speech timestamps or local Whisper transcription. Choose sentence or word display, animation, font, size, color, outline, background and position. Proofread product names and keep words clear of the TikTok buttons. |
| Tasks and settings | See progress, history and errors, reopen output, reload a task configuration or regenerate. Save reusable settings with **Export Settings** and restore them with **Import Settings**. API key backup is separate and should stay private. Set storage location, inspect caches and tune encoder or concurrency if needed. |
| Publishing | Draft titles, captions and hashtags. Optional Upload-Post integration supports TikTok, Instagram and YouTube Shorts with a connected account. For Shop ads, upload manually first so you can verify the product link and disclosures on the actual post. |
| Automation | The same project supports a desktop interface, browser interface, command-line runs, an API for other apps, and AI-agent workflows. Batch manifests queue multiple named jobs. The separate local video-project tool versions scene edits, reuses unchanged rendered scenes, returns individual scene clips and exports the full cut. |

[Full provider and feature list](README-en.md#features-) · [Editable scene projects and commands](docs/video-projects.md) · [English control labels](webui/i18n/en.json)

## Use it to learn what sells

**One product, two openings, one decision.** For black yoga pants, pick a question the video can answer visually, such as “Where does the hem fall when seated?” Take A opens on the standing hem. Take B opens on the seated hem. Give both the same demonstration, soundtrack, listing and closing line. If the footage cannot show the answer, get that shot before editing. Name the exports `Pants-Hem-Standing-A.mp4` and `Pants-Hem-Seated-B.mp4`.

| Moment | What the shopper sees |
|---|---|
| 0–2 seconds | The pants and the question immediately. Open on the relevant detail. |
| 2–11 seconds | Show the exact item through one clear movement. Use genuine, authorized product footage for performance evidence. |
| 11–15 seconds | Hold the answer on screen. An example closing line is “Tap the product link to check the inseam and size chart.” |

**Before posting.** Attach the matching listing and check the size, color, cut and any performance claim against seller evidence. An AI character can introduce a demonstration. Invented personal experiences or AI-simulated stretch are unreliable product evidence. Turn on TikTok’s commercial-content disclosure and label realistic AI content. Clearly identify an affiliate commission when applicable. [TikTok Shop AI guidance](https://seller-us.tiktok.com/university/essay?knowledge_id=491489038501663&lang=en) · [TikTok commercial disclosures](https://support.tiktok.com/en/business-and-creator/creator-and-business-accounts/promoting-a-brand-product-or-service)

**Read the result in TikTok Shop.** For each post, record views, average watch time, product clicks and attributed orders over the same time window. For your own comparison, divide clicks by views and orders by clicks. For example, 20 product clicks from 1,000 views is 2%, and one order from 20 clicks is 5%. A zero denominator means there is no rate yet. With only one order or a handful of clicks, keep testing. Strong viewing with few clicks suggests testing a clearer product benefit or closing line. Clicks with few orders suggest checking price, sizing, shipping and listing consistency.

## Three ways to save time and money

- **Free first.** Reuse approved footage and audio. Export Settings after the first good run. When loading a previous task, reselect local files if prompted. Keep the exact script with its recording.
- **Cheapest way to get a missing shot.** Film a close-up of the actual product or use seller-authorized footage. If a paid provider is genuinely needed, quote one missing shot before submitting. Check Task Manager for an existing job before retrying.
- **Best use at scale.** Once an opening wins repeatedly, use editable local projects to replace just the opening scene and reuse the body and ending. Later, n8n can submit approved jobs to the API, check completion and route the MP4 to review. Keep listing selection, claim checks and final publishing approval manual until you have verified the whole path.

**Reusable prompt for Custom Script Requirements**

> Write two alternative opening lines for a 15-second vertical shopping video about [exact product]. Answer this buyer question: [question]. Use only these verified facts: [facts]. Each opening must match this first shot: [what is visible]. Keep the demonstration and closing line identical. Use conversational language. Avoid invented personal experience, price, scarcity or results.

## When something looks wrong

| Symptom | First fix |
|---|---|
| Wrong person, voice or product | Choose Local file and Upload voiceover. Check both filenames against the approved pair. |
| Dialogue drifts or the shot repeats | Restore 1× playback. Compare footage length with narration length. Use the matching audio and a clip cap long enough for the shot. |
| Product edges disappear | Change Source Frame Fit to Fit. Check the exported frame on a phone. |
| Model test fails | Check that the selected provider is running and that its model name and Base URL match. For the bundled local test, double-click the character’s render command. |
| Job appears stuck | Open Task Manager and read the current stage. If it shows an external job ID, check that job before submitting another paid run. |
