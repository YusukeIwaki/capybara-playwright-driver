# frozen_string_literal: true

require 'spec_helper'

RSpec.describe 'resetting a Playwright session', type: :feature do
  it 'closes the browser context before propagating a screenshot error' do
    session = Capybara::Session.new(:playwright)
    session.driver.on_save_raw_screenshot_before_reset {}
    session.visit('about:blank')

    playwright_page = session.driver.with_playwright_page { |page| page }
    browser_context = playwright_page.context
    browser = browser_context.browser
    allow(playwright_page).to receive(:screenshot).and_raise(
      Playwright::Error.new(message: 'Unable to capture screenshot'),
    )

    expect { session.reset! }.to raise_error(Playwright::Error, 'Unable to capture screenshot') do
      expect(browser.contexts).not_to include(browser_context)
    end
  end
end
