# Hyperframes Composition Brief: TaskFlow

## Objective
Create a 20-second polished landscape (1920x1080) product showcase launch video for TaskFlow using the user's real Android screen recording (`assets/video/SM-A075F 2026-12-03 15-44-36.mp4`) and official logo (`assets/images/taskflow_logo.jpg`).

## Output
- Composition directory: `brag-output/composition/`
- Rendered video: `brag-output/brag.mp4`
- Poster frame: `brag-output/brag.jpg`
- Share copy: `brag-output/share-copy.txt`

## Technical Contract
- Standalone `index.html` with `data-composition-id="taskflow-showcase"`, `data-width="1920"`, `data-height="1080"`, `data-fps="30"`, `data-duration="20"`.
- Single paused GSAP timeline registered at `window.__timelines["taskflow-showcase"]`.
- Local GSAP or bundled runtime, zero `crossorigin` on media, `<video>` clips not nested inside timed wrappers, every `<audio>` has an `id`, WCAG AA contrast on all text.
