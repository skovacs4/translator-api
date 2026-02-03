require 'rails_helper'

RSpec.describe 'Translations API', type: :request do
  describe 'POST /translations' do
    let(:params) do
      {
        source_language_code: 'en',
        target_language_code: 'fr',
        source_text: 'This is a recruitment task.'
      }
    end

    it 'creates a translation without glossary' do
      post '/translations', params: params

      expect(response).to have_http_status(:created)
      json = JSON.parse(response.body)
      expect(json['source_text']).to eq(params[:source_text])
    end

    it 'creates a translation with glossary and highlights terms' do
    glossary = create(:glossary)
    create(:term, glossary: glossary, source_term: 'recruitment')

    post '/translations', params: {
        source_language_code: glossary.source_language_code,
        target_language_code: glossary.target_language_code,
        source_text: 'This is a recruitment task.',
        glossary_id: glossary.id
    }

    expect(response).to have_http_status(:created)

    json = JSON.parse(response.body)

    expect(json['highlighted_source_text'])
        .to include('<HIGHLIGHT>recruitment</HIGHLIGHT>')

    expect(json['matched_terms'].length).to eq(1)
    end

  end
end
