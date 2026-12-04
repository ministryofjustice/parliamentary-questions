require "feature_helper"

describe "Browser session reset", :js do
  it "clears cookies and storage before the next session" do
    visit new_user_session_path
    page.execute_script(<<~JS)
      document.cookie = "reset_test=value; path=/";
      localStorage.setItem("reset_test", "value");
      sessionStorage.setItem("reset_test", "value");
    JS

    page.reset!
    visit new_user_session_path

    expect(page.evaluate_script("document.cookie")).not_to include("reset_test=")
    expect(page.evaluate_script('localStorage.getItem("reset_test")')).to be_nil
    expect(page.evaluate_script('sessionStorage.getItem("reset_test")')).to be_nil
  end
end
