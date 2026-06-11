import { test as base } from '@playwright/test';

type AuthFixture = {
  authenticatedPage: any;
};

export const test = base.extend<AuthFixture>({
  authenticatedPage: async ({ page }, use) => {
    const username = process.env.TEST_USERNAME || 'admin';
    const password = process.env.TEST_PASSWORD || 'admin123';

    await page.goto('/login');
    await page.fill('[data-testid="username"]', username);
    await page.fill('[data-testid="password"]', password);
    await page.click('[data-testid="login-btn"]');

    await use(page);
  },
});

export { expect } from '@playwright/test';
