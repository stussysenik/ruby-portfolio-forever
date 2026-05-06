// ASCII Torus Renderer — port of Andy Sloane's donut.c
// Click+drag to rotate, Shift+click+drag to reposition

(function () {
  const WIDTH = 100;
  const HEIGHT = 32;
  const TARGET_FPS = 30;
  const FRAME_INTERVAL = 1000 / TARGET_FPS;
  const SENSITIVITY = 0.01;
  const BASELINE_VA = 0.04;
  const BASELINE_VB = 0.02;
  const VELOCITY_SAMPLES = 5;
  const CHARS = ".,-~:;=!*%#";

  class AsciiDonut {
    constructor(container) {
      this.container = container;
      this.A = 0;
      this.B = 0;
      this.donutPos = { x: 0, y: 0 };
      this.prefersReducedMotion = false;
      this.animFrame = 0;
      this.inertiaFrame = 0;
      this.lastFrameTime = 0;
      this.isDragging = false;
      this.isPositionalDrag = false;
      this.isShiftHeld = false;
      this.activePointerId = null;
      this.lastPointerX = 0;
      this.lastPointerY = 0;
      this.velocityBuffer = [];

      const bufferSize = WIDTH * HEIGHT;
      this.bArray = new Uint8Array(bufferSize);
      this.zArray = new Float32Array(bufferSize);
      this.outputArray = new Uint8Array(bufferSize + HEIGHT);
      this.decoder = new TextDecoder();

      this.pre = null;
      this.display = null;
      this.bound = {
        pointerDown: this.handlePointerDown.bind(this),
        pointerMove: this.handlePointerMove.bind(this),
        pointerEnd: this.handlePointerEnd.bind(this),
        keyDown: this.handleKeyDown.bind(this),
        keyUp: this.handleKeyUp.bind(this),
        motionChange: this.handleMotionChange.bind(this),
      };

      this.buildDOM();
      this.loadPosition();
      this.setupMotionPreference();
      window.addEventListener("keydown", this.bound.keyDown);
      window.addEventListener("keyup", this.bound.keyUp);
      this.startAuto();
    }

    buildDOM() {
      this.container.classList.add("donut-container");
      this.display = document.createElement("div");
      this.display.className = "donut-display";
      this.display.style.transform = `translate(${this.donutPos.x}px, ${this.donutPos.y}px)`;
      this.display.addEventListener("pointerdown", this.bound.pointerDown);
      this.display.addEventListener("pointermove", this.bound.pointerMove);
      this.display.addEventListener("pointerup", this.bound.pointerEnd);
      this.display.addEventListener("pointercancel", this.bound.pointerEnd);
      this.pre = document.createElement("pre");
      this.pre.className = "donut-ascii";
      this.pre.setAttribute("aria-hidden", "true");
      this.display.appendChild(this.pre);
      this.container.appendChild(this.display);
    }

    drawFrame() {
      this.bArray.fill(32);
      this.zArray.fill(0);

      const sinA = Math.sin(this.A);
      const cosA = Math.cos(this.A);
      const sinB = Math.sin(this.B);
      const cosB = Math.cos(this.B);

      for (let j = 0; j < 6.28; j += 0.07) {
        const sinJ = Math.sin(j);
        const cosJ = Math.cos(j);
        for (let i = 0; i < 6.28; i += 0.02) {
          const c = Math.sin(i);
          const l = Math.cos(i);
          const d = cosJ;
          const e = sinA;
          const f = sinJ;
          const g = cosA;
          const h = d + 2;
          const D = 1 / (c * h * e + f * g + 5);
          const m = cosB;
          const n = sinB;
          const t = c * h * g - f * e;

          const x = Math.floor(40 + 30 * D * (l * h * m - t * n));
          const y = Math.floor(12 + 15 * D * (l * h * n + t * m));
          const o = x + WIDTH * y;
          const N = Math.floor(
            8 * ((f * e - c * d * g) * m - c * d * e - f * g - l * d * n)
          );

          if (y > 0 && y < HEIGHT && x > 0 && x < WIDTH && D > this.zArray[o]) {
            this.zArray[o] = D;
            this.bArray[o] = CHARS.charCodeAt(Math.max(0, N));
          }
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
      if (this.prefersReducedMotion || this.isDragging) {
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
      this.A += BASELINE_VA;
      this.B += BASELINE_VB;
      this.animFrame = requestAnimationFrame((t) => this.renderFrame(t));
    }

    cancelAnim() {
      if (this.animFrame) {
        cancelAnimationFrame(this.animFrame);
        this.animFrame = 0;
      }
      if (this.inertiaFrame) {
        cancelAnimationFrame(this.inertiaFrame);
        this.inertiaFrame = 0;
      }
    }

    startAuto() {
      if (this.prefersReducedMotion || this.animFrame) return;
      this.lastFrameTime = 0;
      this.animFrame = requestAnimationFrame((t) => this.renderFrame(t));
    }

    handlePointerDown(e) {
      this.cancelAnim();
      this.activePointerId = e.pointerId;
      this.display.setPointerCapture(e.pointerId);
      this.lastPointerX = e.clientX;
      this.lastPointerY = e.clientY;
      this.velocityBuffer.length = 0;
      this.isDragging = true;
      this.isPositionalDrag = this.isShiftHeld || e.shiftKey;
      if (this.isPositionalDrag) {
        this.display.classList.add("is-positional");
      }
      this.display.classList.add("is-dragging");
    }

    handlePointerMove(e) {
      if (!this.isDragging || e.pointerId !== this.activePointerId) return;
      const dx = e.clientX - this.lastPointerX;
      const dy = e.clientY - this.lastPointerY;
      this.lastPointerX = e.clientX;
      this.lastPointerY = e.clientY;

      if (this.isPositionalDrag) {
        const clamped = this.clampPosition(
          this.donutPos.x + dx,
          this.donutPos.y + dy
        );
        this.donutPos = clamped;
        this.display.style.transform = `translate(${clamped.x}px, ${clamped.y}px)`;
      } else {
        this.B += dx * SENSITIVITY;
        this.A += dy * SENSITIVITY;
        this.drawFrame();
      }

      this.velocityBuffer.push({ dx, dy, t: performance.now() });
      if (this.velocityBuffer.length > VELOCITY_SAMPLES) {
        this.velocityBuffer.shift();
      }
    }

    handlePointerEnd(e) {
      if (e.pointerId !== this.activePointerId) return;
      try {
        this.display.releasePointerCapture(e.pointerId);
      } catch (_) {}
      this.activePointerId = null;
      this.display.classList.remove("is-dragging");
      this.display.classList.remove("is-positional");

      if (this.isPositionalDrag) {
        this.isPositionalDrag = false;
        this.isDragging = false;
        this.savePosition();
        this.startAuto();
        return;
      }

      this.isDragging = false;

      if (this.prefersReducedMotion) {
        this.velocityBuffer.length = 0;
        return;
      }

      let sumDx = 0;
      let sumDy = 0;
      for (const s of this.velocityBuffer) {
        sumDx += s.dx;
        sumDy += s.dy;
      }
      const count = this.velocityBuffer.length || 1;
      const vB = (sumDx / count) * SENSITIVITY;
      const vA = (sumDy / count) * SENSITIVITY;
      this.velocityBuffer.length = 0;

      const DECAY_MS = 600;
      const startTime = performance.now();
      const self = this;

      function inertiaLoop(now) {
        const t = Math.min(1, (now - startTime) / DECAY_MS);
        const ease = 1 - t;
        self.A += vA * ease + BASELINE_VA * t;
        self.B += vB * ease + BASELINE_VB * t;
        self.drawFrame();
        if (t < 1) {
          self.inertiaFrame = requestAnimationFrame(inertiaLoop);
        } else {
          self.inertiaFrame = 0;
          self.startAuto();
        }
      }
      this.inertiaFrame = requestAnimationFrame(inertiaLoop);
    }

    handleKeyDown(e) {
      if (e.key === "Shift") {
        this.isShiftHeld = true;
        this.display.classList.add("shift-ready");
      }
    }

    handleKeyUp(e) {
      if (e.key === "Shift") {
        this.isShiftHeld = false;
        this.display.classList.remove("shift-ready");
      }
    }

    clampPosition(x, y) {
      const rect = this.container.getBoundingClientRect();
      const dw = this.display.offsetWidth || 300;
      const dh = this.display.offsetHeight || 200;
      const margin = 8;
      const maxX = rect.width / 2 - dw / 2 + margin;
      const maxY = rect.height / 2 - dh / 2 + margin;
      return {
        x: Math.max(-maxX, Math.min(maxX, x)),
        y: Math.max(-maxY, Math.min(maxY, y)),
      };
    }

    loadPosition() {
      try {
        const saved = localStorage.getItem("donut-position");
        if (saved) {
          const parsed = JSON.parse(saved);
          if (typeof parsed.x === "number" && typeof parsed.y === "number") {
            this.donutPos = this.clampPosition(parsed.x, parsed.y);
          }
        }
      } catch (_) {}
    }

    savePosition() {
      try {
        localStorage.setItem(
          "donut-position",
          JSON.stringify(this.donutPos)
        );
      } catch (_) {}
    }

    setupMotionPreference() {
      const mq = window.matchMedia("(prefers-reduced-motion: reduce)");
      this.prefersReducedMotion = mq.matches;
      if (this.prefersReducedMotion) {
        this.drawFrame();
      }
      mq.addEventListener("change", this.bound.motionChange);
    }

    handleMotionChange(e) {
      if (e.matches) {
        this.cancelAnim();
        this.drawFrame();
      } else if (!this.isDragging && !this.animFrame) {
        this.startAuto();
      }
    }

    destroy() {
      this.cancelAnim();
      window.removeEventListener("keydown", this.bound.keyDown);
      window.removeEventListener("keyup", this.bound.keyUp);
      const mq = window.matchMedia("(prefers-reduced-motion: reduce)");
      mq.removeEventListener("change", this.bound.motionChange);
      this.display.removeEventListener("pointerdown", this.bound.pointerDown);
      this.display.removeEventListener("pointermove", this.bound.pointerMove);
      this.display.removeEventListener("pointerup", this.bound.pointerEnd);
      this.display.removeEventListener(
        "pointercancel",
        this.bound.pointerEnd
      );
    }
  }

  // Auto-init on all .donut-target elements
  function init() {
    const targets = document.querySelectorAll("[data-donut]");
    targets.forEach((el) => {
      if (!el._donut) {
        el._donut = new AsciiDonut(el);
      }
    });
  }

  if (document.readyState === "loading") {
    document.addEventListener("DOMContentLoaded", init);
  } else {
    init();
  }
})();
