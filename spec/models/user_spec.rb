require "rspec"

RSpec.describe User do
    describe 'age' do
        it "returns the correct age in years" do
            expect(User.mock.age).to eq(25)
        end
    end

    describe 'mentee?' do
        it "is a mentee" do
            expect(User.mock.is_mentee?).to be true
            expect(User.mock.is_mentor?).to be false
        end
    end

    describe 'authenticate' do
        context 'when correct credentials are provided' do
            it 'returns an authorised user' do
                expect(User.authenticate("test@sheffield.ac.uk", "Sinatra")).to eq(User.mock)
            end
        end

        context 'when an incorrect password is provided' do
            it 'raises an exception' do
                expect {User.authenticate("test@sheffield.ac.uk", "Incorrect")}.to raise_error(CredentialError, 'Incorrect Password, Inauthenticated')
            end
        end

        context 'when an email is provided that is not found' do
            it 'raises an exception' do
                expect {User.authenticate("nonexistent@sheffield.ac.uk", "Irrelevant")}.to raise_error(CredentialError, 'Incorrect Email, User not found')
            end
        end
    end
end