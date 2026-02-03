# Translator API

This project is an API-only Ruby on Rails application that manages glossaries and translations. It was implemented as a technical assignment to demonstrate object-oriented design, test-driven development, and clean API modeling.

The application exposes endpoints for creating glossaries, managing glossary terms, and creating translations with optional glossary-based term highlighting.

The translation itself is not performed by this application; instead, the API focuses on validation, structure, and glossary matching logic.

---

## Technology stack

* Ruby 3.3.x
* Ruby on Rails (API-only mode)
* PostgreSQL
* RSpec for testing
* FactoryBot and Shoulda Matchers for test support
* Docker for containerized execution

---

## Application structure and design

The application is built in Rails API-only mode. All responses are JSON. There is no server-side rendering or frontend.

The core domain models are:

* Glossary
* Term
* Translation

Responsibilities are clearly separated:

* Glossary is responsible for language pairing and term ownership
* Term belongs to a glossary and represents a source → target mapping
* Translation represents a translation request and optional glossary usage

Domain rules are enforced at the model level through validations and custom logic.

---

## ISO 639-1 language validation

Glossaries require valid ISO 639-1 language codes for both source and target languages.

The list of valid language codes is provided as a CSV file and loaded via a custom validator.

Important design decision:

* ISO validation is enforced only on Glossary
* Translation validates presence of language codes but does not enforce ISO validity directly
* When a glossary is used in a translation, language consistency is enforced instead

This avoids over-coupling translations to glossary rules while still maintaining correctness.

---

## Models

### Glossary

Attributes:

* source_language_code
* target_language_code

Associations:

* has many terms
* has many translations

Validations:

* presence of source_language_code
* presence of target_language_code
* ISO 639-1 validity for both language codes
* uniqueness of source_language_code scoped to target_language_code

A database-level unique index enforces the same uniqueness constraint.

---

### Term

Attributes:

* source_term
* target_term
* glossary_id

Associations:

* belongs to glossary

Validations:

* source_term must be present
* target_term must be present

Each term represents a glossary entry used for highlighting.

---

### Translation

Attributes:

* source_language_code
* target_language_code
* source_text
* glossary_id (optional)

Associations:

* belongs to glossary (optional)

Validations:

* presence of source_language_code
* presence of target_language_code
* presence of source_text
* source_text length maximum 5000 characters
* if glossary is present, language codes must match the glossary

Translations do not enforce uniqueness and can be created multiple times with the same data.

---

## Highlighting logic

When a translation is created with a glossary:

* The source text is scanned for glossary source terms
* Each matching term is wrapped in `<HIGHLIGHT></HIGHLIGHT>`
* A list of matched glossary terms is included in the response

Example:

Source text:
This is a recruitment task.

Glossary term:
recruitment

Highlighted output:
This is a `<HIGHLIGHT>recruitment</HIGHLIGHT>` task.

This logic is encapsulated cleanly and tested at the request level.

---

## API endpoints

### Create a glossary

POST /glossaries

Request body:

```json
{
  "source_language_code": "en",
  "target_language_code": "fr"
}
```

Rules:

* Language codes must be valid ISO 639-1
* The language pair must be unique

---

### Get all glossaries

GET /glossaries

Returns all glossaries including their terms.

---

### Get a glossary by ID

GET /glossaries/:id

Returns a single glossary with its terms.

---

### Add a term to a glossary

POST /glossaries/:id/terms

Request body:

```json
{
  "source_term": "recruitment",
  "target_term": "recrutement"
}
```

Rules:

* Both fields must be present

---

### Create a translation

POST /translations

Request body without glossary:

```json
{
  "source_language_code": "en",
  "target_language_code": "fr",
  "source_text": "This is a recruitment task."
}
```

Request body with glossary:

```json
{
  "source_language_code": "en",
  "target_language_code": "fr",
  "source_text": "This is a recruitment task.",
  "glossary_id": 1
}
```

Rules:

* Required fields must be present
* If glossary_id is provided, language codes must match the glossary
* Source text length must not exceed 5000 characters

---

### Get a translation

GET /translations/:id

Returns the translation including:

* original source text
* highlighted source text (if glossary used)
* list of matched terms

---

## Testing approach

RSpec is used for both model and request tests.

Covered areas include:

* model validations
* associations
* glossary uniqueness
* ISO language validation
* translation constraints
* glossary language matching
* API request/response behavior
* highlighting behavior

Factories are used to generate consistent test data.

All tests pass and were used throughout development to validate changes.

---

## Running the application locally

Install dependencies:

```bash
bundle install
```

Create and migrate the database:

```bash
rails db:create
rails db:migrate
```

Start the server:

```bash
rails server
```

The API will be available at:
[http://localhost:3000](http://localhost:3000)

---

## Testing the API manually

The API can be tested using Postman or curl.

Key routes:

* POST /glossaries
* POST /glossaries/:id/terms
* POST /translations
* GET /translations/:id

---

## Docker support

A production-ready Dockerfile is included.

It uses:

* multi-stage builds
* a slim Ruby base image
* non-root execution
* Bootsnap precompilation
* PostgreSQL client support

Build the image:

```bash
docker build -t translator_api .
```

Run the container:

```bash
docker run -p 3000:80 translator_api
```

---

## Final notes

The project intentionally focuses on:

* correct domain modeling
* clear separation of responsibilities
* strict but appropriate validations
* test-driven development
* clean API design

The implementation satisfies all required and bonus criteria of the assignment.
