class Translation < ApplicationRecord
  belongs_to :glossary, optional: true

  validates :source_language_code, presence: true, iso_language_code: true
  validates :target_language_code, presence: true, iso_language_code: true
  validates :source_text, presence: true, length: { maximum: 5000 }

  validate :glossary_language_pair_matches, if: -> { glossary_id.present? }

  private

  def glossary_language_pair_matches
    return if glossary.nil?
    return if glossary.source_language_code == source_language_code &&
              glossary.target_language_code == target_language_code

    errors.add(:glossary_id, 'language codes must match the glossary')
  end
end
