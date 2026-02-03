class TranslationsController < ApplicationController
  def create
    translation = Translation.new(translation_params)

    if translation.save
      highlight = GlossaryHighlighter.call(
        text: translation.source_text,
        glossary: translation.glossary
      )

      render json: translation_response(translation, highlight),
             status: :created
    else
      render json: { errors: translation.errors.full_messages },
             status: :unprocessable_entity
    end
  end

  def show
    translation = Translation.find(params[:id])

    highlight = GlossaryHighlighter.call(
      text: translation.source_text,
      glossary: translation.glossary
    )

    render json: translation_response(translation, highlight)
  end

  private

  def translation_params
    params.permit(
      :source_language_code,
      :target_language_code,
      :source_text,
      :glossary_id
    )
  end

  def translation_response(translation, highlight)
    {
      id: translation.id,
      source_language_code: translation.source_language_code,
      target_language_code: translation.target_language_code,
      source_text: translation.source_text,
      highlighted_source_text: highlight.text,
      matched_terms: highlight.matched_terms.map do |term|
        {
          source_term: term.source_term,
          target_term: term.target_term
        }
      end
    }
  end
end
