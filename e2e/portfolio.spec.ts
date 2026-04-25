import { test, expect } from '@playwright/test';

test.describe('Portfolio visual & embeds', () => {
  test('homepage loads with live embedded works', async ({ page }) => {
    await page.goto('/');
    await expect(page).toHaveTitle(/Stüssy Senik/);
    const iframes = page.locator('iframe');
    await expect(iframes).toHaveCount(6);
  });

  test('works page loads with live embeds', async ({ page }) => {
    await page.goto('/works');
    await expect(page.locator('h1')).toHaveText('Works');
    const iframes = page.locator('iframe');
    const count = await iframes.count();
    expect(count).toBeGreaterThanOrEqual(1);
  });

  test('work show page embeds project', async ({ page }) => {
    await page.goto('/works');
    const card = page.locator('article').first();
    const title = await card.locator('h3').textContent();
    await card.locator('h3').click();
    await expect(page.locator('h1')).toHaveText(title!);
    await expect(page.locator('iframe')).toBeVisible();
  });

  test('navigation works across main pages', async ({ page }) => {
    await page.goto('/');
    await page.locator('nav >> text=Works').click();
    await expect(page).toHaveURL(/\/works/);
    await page.locator('nav >> text=CV').click();
    await expect(page).toHaveURL(/\/cv/);
    await page.locator('nav >> text=Process').click();
    await expect(page).toHaveURL(/\/process/);
    await page.locator('nav >> text=Blog').click();
    await expect(page).toHaveURL(/\/blog/);
    await page.locator('nav >> text=Hire').click();
    await expect(page).toHaveURL(/\/hire/);
  });
});

test.describe('Interaction to Next Paint (INP)', () => {
  test('click interaction latency is acceptable', async ({ page }) => {
    await page.goto('/');

    // Inject INP measurement script
    await page.evaluate(() => {
      (window as any).__inpEntries = [];
      const observer = new PerformanceObserver((list) => {
        for (const entry of list.getEntries()) {
          if ((entry as any).interactionId > 0) {
            (window as any).__inpEntries.push({
              name: entry.name,
              duration: (entry as any).duration,
              startTime: entry.startTime,
              interactionId: (entry as any).interactionId,
            });
          }
        }
      });
      observer.observe({ type: 'event', buffered: true } as any);
    });

    // Perform several interactions
    const nav = page.locator('nav >> text=Works');
    await nav.click();
    await page.waitForURL(/\/works/);

    await page.locator('nav >> text=CV').click();
    await page.waitForURL(/\/cv/);

    await page.locator('nav >> text=Process').click();
    await page.waitForURL(/\/process/);

    // Read measured interactions
    const interactions = await page.evaluate(() => (window as any).__inpEntries);
    expect(interactions.length).toBeGreaterThan(0);

    const maxDuration = Math.max(...interactions.map((i: any) => i.duration));
    console.log('Max interaction duration (ms):', maxDuration);
    // INP should ideally be < 200ms for "Good". Allow 500ms in dev.
    expect(maxDuration).toBeLessThan(500);
  });
});

test.describe('Performance paint metrics', () => {
  test('LCP and FCP are recorded', async ({ page }) => {
    await page.goto('/', { waitUntil: 'load' });

    const paintMetrics = await page.evaluate(() => {
      return performance.getEntriesByType('paint').map((entry) => ({
        name: entry.name,
        startTime: entry.startTime,
      }));
    });

    const fcp = paintMetrics.find((m) => m.name === 'first-contentful-paint');
    const lcp = await page.evaluate(() => {
      const entries = performance.getEntriesByType('largest-contentful-paint') as any;
      return entries.length ? entries[entries.length - 1].startTime : null;
    });

    expect(fcp).toBeDefined();
    expect(fcp!.startTime).toBeLessThan(3000);
    console.log('FCP:', fcp!.startTime, 'LCP:', lcp);
  });
});
