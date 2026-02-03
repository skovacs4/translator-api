class CreateTranslations < ActiveRecord::Migration[8.1]
  def change
    create_table :translations do |t|
      t.string :source_language_code
      t.string :target_language_code
      t.text :source_text
      t.references :glossary, null: false, foreign_key: true

      t.timestamps
    end
  end
end
