require 'rails_helper'

RSpec.describe 'Glossaries API', type: :request do
  describe 'POST /glossaries' do
    let(:valid_params) do
      {
        source_language_code: 'en',
        target_language_code: 'fr'
      }
    end

    it 'creates a glossary' do
      post '/glossaries', params: valid_params

      expect(response).to have_http_status(:created)

      json = JSON.parse(response.body)
      expect(json['source_language_code']).to eq('en')
      expect(json['target_language_code']).to eq('fr')
    end

    it 'returns errors for invalid params' do
      post '/glossaries', params: { source_language_code: 'xx' }

      expect(response).to have_http_status(:unprocessable_entity)
    end
  end

  describe 'GET /glossaries/:id' do
  it 'returns a glossary with terms' do
    glossary = create(:glossary)
    create(:term, glossary: glossary)

    get "/glossaries/#{glossary.id}"

    expect(response).to have_http_status(:ok)

    json = JSON.parse(response.body)
    expect(json['terms'].length).to eq(1)
  end
end


    describe 'GET /glossaries' do
    it 'returns all glossaries with terms' do
        glossary = create(:glossary)
        create(:term, glossary: glossary)

        get '/glossaries'

        expect(response).to have_http_status(:ok)

        json = JSON.parse(response.body)
        expect(json.first['terms'].length).to eq(1)
    end
    end
end


