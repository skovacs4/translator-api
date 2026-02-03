require 'csv'

class IsoLanguageCodeValidator < ActiveModel::EachValidator
  ISO_CODES = begin
    path = Rails.root.join('lib', 'language-codes.csv')

    CSV.read(path, headers: true)
       .map { |row| row['code'] }
       .compact
       .map(&:downcase)
  end.freeze

  def validate_each(record, attribute, value)
    return if value.blank?
    return if ISO_CODES.include?(value.downcase)

    record.errors.add(attribute, 'is not a valid ISO 639-1 code')
  end
end
