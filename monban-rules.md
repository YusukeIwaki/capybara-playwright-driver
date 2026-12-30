# Rules for issues and pull requests in capybara-playwright-driver

[hisho](https://github.com/YusukeIwaki/hisho) does a first-pass check of new issues and pull requests here.
It applies the general [AI policy](https://github.com/YusukeIwaki/hisho/blob/main/AI_POLICY.md) and, on top of it, the rules below.

This driver exists for people who run Capybara system tests, mostly in Rails, and want them to be reliable on Playwright.

- Reports from a real test suite are the most useful thing a contributor can bring: what the test does, what happened, what the Selenium or Cuprite driver does in the same situation if you know it.
- A reporter does not need to know the cause or propose a fix. A small page and a few Capybara calls that reproduce the failure are enough.
- Behaviour should match what Capybara users expect from other drivers. A change that makes this driver behave differently from them needs a reason.
- Fixes for problems nobody has met in a test suite, found by reading the code, are not wanted from outside contributors.
