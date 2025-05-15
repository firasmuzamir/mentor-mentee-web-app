require "rspec"

RSpec.feature "T&Cs Page" do
  scenario "Contains the expected content" do
    sign_in_mentee(1)

    visit "/termsandconditions"
    expect(page).to have_content "UniConnect Terms & Conditions"
    expect(page).to have_content "By using this app, you agree to our following terms." # T&Cs start like so
  end
end
