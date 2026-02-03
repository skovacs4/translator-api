require 'rails_helper'

RSpec.describe 'Terms API', type: :request do
  describe 'POST /glossaries/:id/terms' do
    it 'creates a term for a glossary' do
      glossary = create(:glossary)

      post "/glossaries/#{glossary.id}/terms", params: {
        source_term: 'recruitment',
        target_term: 'recrutement'
      }

      expect(response).to have_http_status(:created)
      expect(glossary.terms.count).to eq(1)
    end
  end
end
