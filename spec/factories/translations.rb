FactoryBot.define do
  factory :translation do
    source_language_code { "MyString" }
    target_language_code { "MyString" }
    source_text { "MyText" }
    glossary { nil }
  end
end
