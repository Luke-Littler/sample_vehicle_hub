FactoryBot.define do
  factory :user do
    first_name { "Test" }
    last_name  { "User" }
    email      { Faker::Internet.unique.email(domain: "vehiclehub.co.uk") }
    password   { "password" }
    confirmed_at { Time.current }
    
    trait :admin do
      role { :admin }
    end

    trait :manager do
      role { :manager }
    end

    trait :sales do
      role { :sales }
    end

    trait :inventory do
      role { :inventory }
    end

    trait :blocked do
      role { :blocked }
    end
  end
end
