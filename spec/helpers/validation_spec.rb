RSpec.describe Validation do
  include described_class

  describe "#str_email_address?" do
    context "when str is an email address" do
      it "returns true" do
        expect(str_email_address?("p.mcminn@sheffield.ac.uk")).to be(true)
      end
    end

    context "when str is not an email address" do
      it "returns false" do
        expect(str_digits?("not an email address")).to be(false)
      end
    end
  end

  describe "#str_digits?" do
    context "when str contains digits only" do
      it "returns true" do
        expect(str_digits?("10")).to be(true)
      end
    end

    context "when str is a str" do
      it "returns false" do
        expect(str_digits?("not a number")).to be(false)
      end
    end
  end

  describe "#str_length?" do
    context "when str is the given length" do
      it "returns true" do
        expect(str_length?("10", 2)).to be(true)
      end
    end

    context "when str is not the given length" do
      it "returns false" do
        expect(str_length?("1", 2)).to be(false)
      end
    end
  end

  describe "#str_min_length?" do
    context "when str is the min length" do
      it "returns true" do
        expect(str_min_length?("10", 1)).to be(true)
      end
    end

    context "when str is not the min length" do
      it "returns false" do
        expect(str_min_length?("10", 3)).to be(false)
      end
    end
  end

  describe "#str_max_length?" do
    context "when str is the max length" do
      it "returns true" do
        expect(str_max_length?("10", 3)).to be(true)
      end
    end

    context "when str is not the max length" do
      it "returns false" do
        expect(str_max_length?("10", 1)).to be(false)
      end
    end
  end

  describe "#str_uk_telephone?" do
    context "when str is a telephone number" do
      it "returns true" do
        expect(str_uk_telephone?("0114 222 1826")).to be(true)
      end
    end

    context "when str is not an telephone number" do
      it "returns false" do
        expect(str_uk_telephone?("8798789")).to be(false)
      end
    end
  end

  describe "#str_yyyy_mm_dd_date?" do
    context "when str is a valid date" do
      it "returns true" do
        expect(str_yyyy_mm_dd_date?("1978-04-25")).to be(true)
        expect(str_yyyy_mm_dd_date?("1978-4-25")).to be(true)
      end
    end

    context "when str is not a valid date" do
      it "returns false" do
        expect(str_yyyy_mm_dd_date?("not a date")).to be(false)
        expect(str_yyyy_mm_dd_date?("78-04-25")).to be(false)
        expect(str_yyyy_mm_dd_date?("2023/04/31")).to be(false)
        expect(str_yyyy_mm_dd_date?("2023 04 25")).to be(false)
        expect(str_yyyy_mm_dd_date?("2023-04-31")).to be(false)
        expect(str_yyyy_mm_dd_date?("2023-04-31-10")).to be(false)
      end
    end
  end

  describe "#valid_name?" do
    context "when string is valid" do
      it "returns true" do
        expect(valid_name?("name")).to be(true)
      end
    end

    context "when string is null/empty" do
      it "raises error" do
        expect { valid_name?(nil) }.to raise_error(NameError, "cannot be empty.")
        expect { valid_name?("") }.to raise_error(NameError, "cannot be empty.")
      end
    end

    context "when string contains integer or symbols" do
      it "raises error" do
        expect { valid_name?("name!123") }.to raise_error(NameError, "cannot enter numbers or symbols.")
      end
    end
  end

  describe "#valid_image?" do
    context "when valid image uploaded" do
      let(:image) { { tempfile: Tempfile.new("image.jpg"), size: 4.megabytes } }

      it "returns true" do
        expect(valid_image?(image)).to be(true)
      end
    end

    context "when image is null" do
      let(:image) { nil }

      it "raises error" do
        expect { valid_image?(image) }.to raise_error(ImageError, "no image uploaded.")
      end
    end

    context "when image is larger than 5 megabytes" do
      let(:image) { { tempfile: Tempfile.new("image.jpg"), size: 6.megabytes } }

      it "raises error" do
        expect { valid_image?(image) }.to raise_error(ImageError, "file size too large.")
      end
    end
  end

  describe "valid_bio?" do
    context "when string is valid" do
      it "returns true" do
        expect(valid_bio?("This is a valid bio.")).to be(true)
      end
    end

    context "when string is null" do
      it "raises error" do
        expect { valid_bio?(nil) }.to raise_error(BioError, "cannot be empty.")
        expect { valid_bio?("") }.to raise_error(BioError, "cannot be empty.")
      end
    end

    context "when string is not the given length" do
      it "raises error" do
        expect { valid_bio?("My bio") }.to raise_error(BioError, "must be at least 10 characters long.")
      end
    end
  end

  describe "#valid_reason?" do
    context "when the string is the given length" do
      it "return true" do
        expect(valid_reason?("reason")).to be(true)
      end
    end

    context "when the string is not the given length" do
      it "raises error" do
        expect { valid_reason?("bad") }.to raise_error(ReasonError, "reason must be at least 5 characters long.")
      end
    end

    context "when the string is null" do
      it "raises error" do
        expect { valid_reason?(nil) }.to raise_error(ReasonError, "reason cannot be empty.")
        expect { valid_reason?("") }.to raise_error(ReasonError, "reason cannot be empty.")
      end
    end
  end

  describe "#valid_max_mentees?" do
    context "when max_mentees is a valid maximum amount" do
      it "To return true" do
        mentor = Mentor.with_pk!(7)
        expect(valid_max_mentees?(mentor, 4)).to be true
      end
    end

    context "when max_mentees is higher than global maximum" do
      it "raises a MaxMenteeError" do
        mentor = Mentor.with_pk!(7)
        expect do
          valid_max_mentees?(mentor, 7)
        end.to raise_error(MaxMenteeError, 'this exceeds the global maximum mentee count you can set')
      end
    end

    context "when max_mentees is lower than mentors current mentee count" do
      it "raises a MaxMenteeError" do
        mentor = Mentor.with_pk!(7)
        expect do
          valid_max_mentees?(mentor, 1)
        end.to raise_error(MaxMenteeError, 'already have more mentees than this number')
      end
    end

    context "when max_mentees is lower than 1" do
      it "raises a MaxMenteeError" do
        mentor = Mentor.with_pk!(7)
        expect do
          valid_max_mentees?(mentor, 0)
        end.to raise_error(MaxMenteeError, 'you must have a minimum of 1 for your mentee cap')
      end
    end

    context "when global setting is not set" do
      it "raises a MaxMenteeError" do
        setting = AppSetting.with_pk!('max_mentees')
        setting.destroy

        mentor = Mentor.with_pk!(7)
        expect do
          valid_max_mentees?(mentor, 5)
        end.to raise_error(MaxMenteeError,
                           'no max amount of mentees has been set by the admins / exists in the database')
      end
    end
  end
end
