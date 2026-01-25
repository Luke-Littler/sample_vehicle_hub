require "rails_helper"

RSpec.describe User, type: :model do
  subject(:user) { build(:user) }

  describe "validations" do
    it { is_expected.to validate_presence_of(:first_name) }
    it { is_expected.to validate_length_of(:first_name).is_at_least(2).is_at_most(35) }

    it { is_expected.to validate_presence_of(:last_name) }
    it { is_expected.to validate_length_of(:last_name).is_at_least(2).is_at_most(35) }

    it { is_expected.to validate_presence_of(:role) }
  end

  describe "enums" do
    it "defines roles" do
      expect(described_class.roles).to include(
        "blocked" => 0,
        "inventory" => 1,
        "sales" => 2,
        "manager" => 3,
        "admin" => 4
      )
    end

    it "supports role predicates" do
      user.role = :admin
      expect(user).to be_admin
      expect(user).not_to be_blocked
    end
  end

  describe "full_name" do
    it "joins first and last name" do
      user.first_name = "Luke"
      user.last_name  = "Littler"
      expect(user.full_name).to eq("Luke Littler")
    end
  end
end
