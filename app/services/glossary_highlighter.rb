class GlossaryHighlighter
  Result = Struct.new(:text, :matched_terms)

  def self.call(text:, glossary:)
    return Result.new(text, []) if glossary.nil?

    matched_terms = []

    highlighted = text.dup

    glossary.terms.each do |term|
      if highlighted.include?(term.source_term)
        highlighted.gsub!(
          term.source_term,
          "<HIGHLIGHT>#{term.source_term}</HIGHLIGHT>"
        )
        matched_terms << term
      end
    end

    Result.new(highlighted, matched_terms)
  end
end
