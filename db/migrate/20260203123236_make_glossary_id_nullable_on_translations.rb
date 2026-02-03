class MakeGlossaryIdNullableOnTranslations < ActiveRecord::Migration[7.1]
  def change
    change_column_null :translations, :glossary_id, true
  end
end
