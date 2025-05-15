require "rspec"

RSpec.describe "Contact Page" do
  context "when logged in" do
    before do
      visit "/login"
      fill_in "email", with: "mentee@test.com"
      fill_in "password", with: "mentee1"
      click_on "Submit"
    end

    context "when on the contact us page" do
      it "displays Frank's email" do
        visit "/contactus"
        expect(page).to have_content "fkirkham1@sheffield.ac.uk"
      end

      it "displays Frank's name" do
        visit "/contactus"
        expect(page).to have_content "Frank"
      end

      it "displays Ben's email" do
        visit "/contactus"
        expect(page).to have_content "brford1@sheffield.ac.uk"
      end

      it "displays Ben's name" do
        visit "/contactus"
        expect(page).to have_content "Ben"
      end

      it "displays Firas' email" do
        visit "/contactus"
        expect(page).to have_content "mfbmohamadmuzamir1@sheffield.ac.uk"
      end

      it "displays Firas' name" do
        visit "/contactus"
        expect(page).to have_content "Firas"
      end

      it "displays Maddie's email" do
        visit "/contactus"
        expect(page).to have_content "mbuchanan2@sheffield.ac.uk"
      end

      it "displays Maddie's name" do
        visit "/contactus"
        expect(page).to have_content "Maddie"
      end

      it "displays Alice's email" do
        visit "/contactus"
        expect(page).to have_content "alean1@sheffield.ac.uk"
      end

      it "displays Alice's name" do
        visit "/contactus"
        expect(page).to have_content "Alice"
      end

      it "displays Meor's email" do
        visit "/contactus"
        expect(page).to have_content "mazainalabidin1@sheffield.ac.uk"
      end

      it "displays Meor's name" do
        visit "/contactus"
        expect(page).to have_content "Meor"
      end
    end
  end
end
