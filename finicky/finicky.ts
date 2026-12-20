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
    {
      // Work domains (and their subdomains) clicked in Slack
      match: (url, { opener }) =>
        opener?.bundleId === "com.tinyspeck.slackmacgap" &&
        /(^|\.)(livingit|devingit)\.se$/.test(url.hostname),
      browser: zenSpace("{a202a3ee-7074-445d-8423-1efe3d812c36}"),
    },
    {
      // GitHub links clicked in Slack
      match: (url, { opener }) =>
        opener?.bundleId === "com.tinyspeck.slackmacgap" &&
        /(^|\.)github\.com$/.test(url.hostname),
      browser: "app.zen-browser.zen",
    },
    {
      // Links clicked in the Claude desktop app; Zen's Space Routing picks the Space
      match: (_url, { opener }) => opener?.bundleId === "com.anthropic.claudefordesktop",
      browser: "app.zen-browser.zen",
    },
  ],
} satisfies FinickyConfig;
