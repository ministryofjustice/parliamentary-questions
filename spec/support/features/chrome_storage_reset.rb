module ChromeStorageReset
  def reset!
    if @browser
      switch_to_window(window_handles.first)
      uri = Addressable::URI.parse(current_url)
      @reset_storage_origin = uri.origin if %w[http https].include?(uri.scheme)
    end
    super
  ensure
    @reset_storage_origin = nil
  end

private

  def execute_cdp(command, params = {})
    return super unless command == "Storage.clearDataForOrigin" && params[:origin] == "*"

    super("Network.clearBrowserCookies")
    super(command, params.merge(origin: @reset_storage_origin)) if @reset_storage_origin
  end
end

# Chrome 158 rejects wildcard origins; remove when Capybara releases teamcapybara/capybara#2865.
Capybara::Selenium::Driver::ChromeDriver.prepend(ChromeStorageReset)
