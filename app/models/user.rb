class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :omniauthable and :rememberable
  devise :database_authenticatable, :registerable,
         :recoverable, :validatable, :confirmable,
         :lockable, :trackable, :timeoutable

  # Enum user roles, default is :blocked (integer: 0)
  enum :role, {
    blocked:   0,
    inventory: 1,
    sales:     2,
    manager:   3,
    admin:     4
  }

  # Validations, database not null constraints are in place as well
  validates :first_name, presence: true, length: { minimum: 2, maximum: 35 }
  validates :last_name, presence: true, length: { minimum: 2, maximum: 35 }
  validates :role, presence: true

  def full_name
    "#{first_name} #{last_name}"
  end
end
