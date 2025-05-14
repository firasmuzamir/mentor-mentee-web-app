require "rspec"

RSpec.describe "Admin Create Account" do
  context "When trying directly to access create admin page" do
    it "Types the URL" do
      visit "/admincreation"
      assert_capybara_redirect("/adminlogin")
    end
  end

  context "When valid email is matches the requested email and password matches" do
    it "Sends the request" do
      visit "/adminlogin"
      fill_in "email", with: "admin@test.com"
      fill_in "password", with: "admin1"
      click_on "Submit"

      visit "/adminchangepassword"
      fill_in "new_password", with: "Password123!"
      fill_in "confirm_new_password", with: "Password123!"
      click_on "Submit"

      assert_capybara_redirect("/admin_dashboard")

      visit "/admincreation"
      fill_in "email", with: "adminrequestfail@test.com"
      fill_in "username", with: "admin2"
      fill_in "password", with: "admin2"
      fill_in "confirm_password", with: "admin2"
      click_on "Submit"

      expect(page).to have_content "Admin account successfully created"
    end
  end

  context "When valid email is matches the requested email and random generated password matches" do
    it "Sends the request" do
      visit "/adminlogin"
      fill_in "email", with: "admin@test.com"
      fill_in "password", with: "admin1"
      click_on "Submit"

      visit "/adminchangepassword"
      fill_in "new_password", with: "Password123!"
      fill_in "confirm_new_password", with: "Password123!"
      click_on "Submit"

      assert_capybara_redirect("/admin_dashboard")

      visit "/admincreation"
      fill_in "email", with: "adminrequestfail@test.com"
      click_on "Generate random password"
      click_on "Submit"

      assert_capybara_redirect("/admincreation")
    end
  end

  context "When passwords do not match" do
    it "Sends the request" do
      visit "/adminlogin"
      fill_in "email", with: "admin@test.com"
      fill_in "password", with: "admin1"
      click_on "Submit"

      visit "/adminchangepassword"
      fill_in "new_password", with: "Password123!"
      fill_in "confirm_new_password", with: "Password123!"
      click_on "Submit"

      assert_capybara_redirect("/admin_dashboard")

      visit "/admincreation"
      fill_in "email", with: "admin2@test.com"
      fill_in "password", with: "password"
      fill_in "confirm_password", with: "passwordnotthesame"
      click_on "Submit"

      expect(page).to have_content "Passwords do not match."
    end
  end

  context "When email entered not in the list" do
    it "Sends the request" do
      visit "/adminlogin"
      fill_in "email", with: "admin@test.com"
      fill_in "password", with: "admin1"
      click_on "Submit"

      visit "/adminchangepassword"
      fill_in "new_password", with: "Password123!"
      fill_in "confirm_new_password", with: "Password123!"
      click_on "Submit"

      assert_capybara_redirect("/admin_dashboard")

      visit "/admincreation"
      fill_in "email", with: "adminnotonthelist@test.com"
      fill_in "password", with: "password"
      fill_in "confirm_password", with: "password"
      click_on "Submit"

      expect(page).to have_content "Email is not on the admin request list."
    end
  end
end
