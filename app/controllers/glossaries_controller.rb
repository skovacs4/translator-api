class GlossariesController < ApplicationController
  def create
    glossary = Glossary.new(glossary_params)

    if glossary.save
      render json: glossary, status: :created
    else
      render json: { errors: glossary.errors.full_messages }, status: :unprocessable_entity
    end
  end

    def index
    glossaries = Glossary.includes(:terms)
    render json: glossaries.as_json(include: :terms)
    end


    def show
    glossary = Glossary.includes(:terms).find(params[:id])
    render json: glossary.as_json(include: :terms)
    end


  private

  def glossary_params
    params.permit(:source_language_code, :target_language_code)
  end
end
