import type { FinickyConfig } from "/Applications/Finicky.app/Contents/Resources/finicky.d.ts";

// Opens a URL in a given Zen Space, by UUID (names work too, but this repo is public).
// `-n` goes to `open`: without it, macOS drops the arguments when Zen is already running.
const zenSpace = (uuid: string) => (url: URL) => ({
  name: "app.zen-browser.zen",
  appType: "bundleId" as const,
  args: ["-n", "--args", "--space", uuid, url.href],
});

export default {
  defaultBrowser: "Safari",
  options: {
    // Logs contain every opened URL; only enable while debugging rules
    logRequests: false,
  },
  // First match wins
  handlers: [
    {
      // Links clicked in Microsoft Teams
      match: (_url, { opener }) => opener?.bundleId === "com.microsoft.teams2",
      browser: zenSpace("{6abc79a0-e973-46a9-9940-bd07b5187bca}"),
    },
  ],
} satisfies FinickyConfig;
