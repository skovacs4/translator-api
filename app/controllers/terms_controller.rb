class TermsController < ApplicationController
  def create
    glossary = Glossary.find(params[:glossary_id])
    term = glossary.terms.new(term_params)

    if term.save
      render json: term, status: :created
    else
      render json: { errors: term.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def term_params
    params.permit(:source_term, :target_term)
  end
end
