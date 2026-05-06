// ASCII Wave Animation — layered sine wave pattern

(function () {
  const WIDTH = 80;
  const HEIGHT = 24;
  const TARGET_FPS = 30;
  const FRAME_INTERVAL = 1000 / TARGET_FPS;
  const CHARS = " .,-~:;=!*%#@";

  class AsciiWave {
    constructor(container) {
      this.container = container;
      this.time = 0;
      this.animFrame = 0;
      this.lastFrameTime = 0;
      this.prefersReducedMotion = false;

      const bufferSize = WIDTH * HEIGHT;
      this.bArray = new Uint8Array(bufferSize);
      this.outputArray = new Uint8Array(bufferSize + HEIGHT);
      this.decoder = new TextDecoder();

      this.pre = null;

      this.buildDOM();
      this.setupMotionPreference();
      this.startAuto();
    }

    buildDOM() {
      this.container.classList.add("wave-container");
      const display = document.createElement("div");
      display.className = "wave-display";
      this.pre = document.createElement("pre");
      this.pre.className = "wave-ascii";
      this.pre.setAttribute("aria-hidden", "true");
      display.appendChild(this.pre);
      this.container.appendChild(display);
    }

    drawFrame() {
      for (let y = 0; y < HEIGHT; y++) {
        for (let x = 0; x < WIDTH; x++) {
          const value =
            Math.sin(x * 0.1 + this.time) +
            Math.sin(y * 0.15 + this.time * 0.7) +
            Math.sin((x + y) * 0.08 + this.time * 0.5);
          const normalized = (value + 3) / 6;
          const charIndex = Math.min(
            CHARS.length - 1,
            Math.floor(normalized * CHARS.length)
          );
          this.bArray[y * WIDTH + x] = CHARS.charCodeAt(charIndex);
        }
      }

      let idx = 0;
      for (let k = 0; k < HEIGHT; k++) {
        const rowStart = k * WIDTH;
        const rowEnd = rowStart + WIDTH;
        for (let r = rowStart; r < rowEnd; r++) {
          this.outputArray[idx++] = this.bArray[r];
        }
        this.outputArray[idx++] = 10;
      }
      this.pre.textContent = this.decoder.decode(
        this.outputArray.subarray(0, idx)
      );
    }

    renderFrame(timestamp) {
      if (this.prefersReducedMotion) {
        this.animFrame = 0;
        return;
      }
      const elapsed = timestamp - this.lastFrameTime;
      if (elapsed < FRAME_INTERVAL) {
        this.animFrame = requestAnimationFrame((t) => this.renderFrame(t));
        return;
      }
      this.lastFrameTime = timestamp;
      this.drawFrame();
      this.time += 0.05;
      this.animFrame = requestAnimationFrame((t) => this.renderFrame(t));
    }

    cancelAnim() {
      if (this.animFrame) {
        cancelAnimationFrame(this.animFrame);
        this.animFrame = 0;
      }
    }

    startAuto() {
      if (this.prefersReducedMotion || this.animFrame) return;
      this.lastFrameTime = 0;
      this.animFrame = requestAnimationFrame((t) => this.renderFrame(t));
    }

    setupMotionPreference() {
      const mq = window.matchMedia("(prefers-reduced-motion: reduce)");
      this.prefersReducedMotion = mq.matches;
      if (this.prefersReducedMotion) {
        this.drawFrame();
      }
      const self = this;
      this._motionHandler = function (e) {
        self.prefersReducedMotion = e.matches;
        if (e.matches) {
          self.cancelAnim();
          self.drawFrame();
        } else if (!self.animFrame) {
          self.startAuto();
        }
      };
      mq.addEventListener("change", this._motionHandler);
    }

    destroy() {
      this.cancelAnim();
      const mq = window.matchMedia("(prefers-reduced-motion: reduce)");
      if (this._motionHandler) {
        mq.removeEventListener("change", this._motionHandler);
      }
    }
  }

  function init() {
    const targets = document.querySelectorAll("[data-wave]");
    targets.forEach((el) => {
      if (!el._wave) {
        el._wave = new AsciiWave(el);
      }
    });
  }

  if (document.readyState === "loading") {
    document.addEventListener("DOMContentLoaded", init);
  } else {
    init();
  }
})();
