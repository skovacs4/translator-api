FactoryBot.define do
  factory :term do
    glossary { nil }
    source_term { "MyString" }
    target_term { "MyString" }
  end
end
