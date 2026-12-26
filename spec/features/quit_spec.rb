# frozen_string_literal: true

require 'spec_helper'

RSpec.describe 'quitting a Playwright session', type: :feature do
  let(:session) { Capybara::Session.new(:playwright) }
  let!(:driver) { session.driver }
  let!(:playwright_browser) do
    session.visit('about:blank')
    driver.with_playwright_page { |page| page.context.browser }
  end

  after do
    # Session#quit drops its reference to the driver, so release the browser explicitly.
    driver.send(:quit)
  end

  it 'disconnects the browser' do
    session.quit

    expect(playwright_browser).not_to be_connected
  end

  it 'lets the driver quit again afterwards, as the at_exit cleanup does' do
    session.quit

    expect { driver.quit }.not_to raise_error
  end
end
