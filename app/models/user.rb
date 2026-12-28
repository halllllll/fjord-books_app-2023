# frozen_string_literal: true

class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  validates :zipcode, presence: false, numericality: { only_integer: true, allow_nil: true }, length: { is: 7, allow_nil: true }
end
