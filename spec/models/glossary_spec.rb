require 'rails_helper'

class Glossary < ApplicationRecord
  has_many :terms, dependent: :destroy
  has_many :translations

  validates :source_language_code, presence: true, iso_language_code: true
  validates :target_language_code, presence: true, iso_language_code: true

  validates :source_language_code, uniqueness: { scope: :target_language_code }
end


