require 'rails_helper'

RSpec.describe Glossary, type: :model do
  subject do
    described_class.new(
      source_language_code: 'en',
      target_language_code: 'fr'
    )
  end

  describe 'associations' do
    it { should have_many(:terms).dependent(:destroy) }
    it { should have_many(:translations) }
  end

  describe 'validations' do
    it { should validate_presence_of(:source_language_code) }
    it { should validate_presence_of(:target_language_code) }

    it do
      should validate_uniqueness_of(:source_language_code)
        .scoped_to(:target_language_code)
    end
  end

  describe 'language codes' do
    it 'is valid with ISO 639-1 codes' do
      expect(subject).to be_valid
    end

    it 'is invalid with non-ISO codes' do
      subject.source_language_code = 'english'
      expect(subject).not_to be_valid
    end
  end
end
