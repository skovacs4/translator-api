require 'rails_helper'

RSpec.describe Translation, type: :model do
  describe 'associations' do
    it { should belong_to(:glossary).optional }
  end

  describe 'validations' do
    it { should validate_presence_of(:source_language_code) }
    it { should validate_presence_of(:target_language_code) }
    it { should validate_presence_of(:source_text) }

    it { should validate_length_of(:source_text).is_at_most(5000) }
  end
end
