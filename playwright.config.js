import { defineConfig } from '@playwright/test';

const baseURL = 'http://127.0.0.1:' + (process.env.PORT || '3000');

export default defineConfig({
  testDir: './tests',
  testMatch: '**/*.spec.js',
  fullyParallel: false,
  reporter: [['list'], ['html', { open: 'never' }]],
  use: {
    baseURL,
    launchOptions: { executablePath: process.env.CHROMIUM_PATH || undefined },
    browserName: 'chromium',
    trace: 'retain-on-failure'
  },
  webServer: {
    command: 'npm start',
    url: baseURL,
    reuseExistingServer: false,
    timeout: 30000
  }
});
