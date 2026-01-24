require 'rails_helper'

RSpec.describe VehicleMake, type: :model do
  describe "it works" do 
    it "creates a vehicle make" do 
      make = create(:vehicle_make)
      expect(make.name).to eq("Test Make")
    end
  end
end
