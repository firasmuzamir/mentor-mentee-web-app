require "rspec"

RSpec.describe "T&Cs Page" do
  it "Contains the expected content" do
    visit "/login"
    fill_in "email", with: "mentee@test.com"
    fill_in "password", with: "mentee1"
    click_on "Submit"

    visit "/termsandconditions"
    expect(page).to have_content "UniConnect Terms & Conditions"
    expect(page).to have_content "By using this app, you agree to our following terms." # T&Cs start like so
  end
end
