require "rspec"

RSpec.describe "Contact Page" do
  it "Contains the expected content" do
    visit "/login"
    fill_in "email", with: "mentee@test.com"
    fill_in "password", with: "mentee1"
    click_on "Submit"

    visit "/contactus"
    expect(page).to have_content "fkirkham1@sheffield.ac.uk"
    expect(page).to have_content "Frank"
    expect(page).to have_content "brford1@sheffield.ac.uk"
    expect(page).to have_content "Ben"
    expect(page).to have_content "mfbmohamadmuzamir1@sheffield.ac.uk"
    expect(page).to have_content "Firas"
    expect(page).to have_content "mbuchanan2@sheffield.ac.uk"
    expect(page).to have_content "Maddie"
    expect(page).to have_content "alean1@sheffield.ac.uk"
    expect(page).to have_content "Alice"
    expect(page).to have_content "mazainalabidin1@sheffield.ac.uk"
    expect(page).to have_content "Meor"
  end
end
