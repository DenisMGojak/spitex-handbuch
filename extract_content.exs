#!/usr/bin/env elixir

# Script to extract content from HTML files and generate updated seeds

import Floki

defmodule ContentExtractor do
  def extract_main_content(file_path) do
    case File.read(file_path) do
      {:ok, html} ->
        # Parse HTML and extract main content
        document = Floki.parse_document!(html)

        # Try to find main content area
        main_content =
          Floki.find(document, "main") ++
          Floki.find(document, ".main-content") ++
          Floki.find(document, ".content") ++
          Floki.find(document, "article")

        content = if main_content != [] do
          main_content |> hd() |> Floki.raw_html()
        else
          # Fallback: extract body content and remove navigation
          body = Floki.find(document, "body")
          if body != [] do
            body_content = hd(body)

            # Remove navigation elements
            cleaned = body_content
            |> Floki.filter_out("nav")
            |> Floki.filter_out("header")
            |> Floki.filter_out("footer")
            |> Floki.filter_out(".header")
            |> Floki.filter_out(".navigation")
            |> Floki.filter_out(".filters")
            |> Floki.filter_out("script")

            Floki.raw_html(cleaned)
          else
            "Content not found"
          end
        end

        # Extract title
        title = case Floki.find(document, "title") do
          [] -> "Untitled"
          title_elements ->
            title_elements
            |> hd()
            |> Floki.text()
            |> String.replace("Spitex-Handbuch Bemeda: ", "")
        end

        {title, content}

      {:error, reason} ->
        IO.puts("Error reading #{file_path}: #{reason}")
        {"Error", "Could not read file"}
    end
  end

  def generate_page_data(slug, file_path, page_type \\ "process", order \\ 0) do
    {title, content} = extract_main_content(file_path)

    %{
      title: title,
      slug: slug,
      content: content,
      description: "#{title} - Spitex Bemeda Handbuch",
      page_type: page_type,
      status: "published",
      order: order
    }
  end
end

# Define the pages to extract
pages_to_extract = [
  {"ablauf-verordnung", "priv/static/html/ablauf-verordnung.html", "process", 1},
  {"hygiene", "priv/static/html/hygiene.html", "process", 2},
  {"pflegeplanung", "priv/static/html/pflegeplanung.html", "process", 3},
  {"neue-klienten", "priv/static/html/neue-klienten.html", "process", 4},
  {"eintritt", "priv/static/html/eintritt.html", "process", 5},
  {"klienten-verua", "priv/static/html/klienten-verua.html", "process", 6},
  {"kontrollbesuch", "priv/static/html/kontrollbesuch.html", "process", 7},
  {"migrationssensitive-palliative-care", "priv/static/html/migrationssensitive-palliative-care.html", "process", 8},
  {"person-profile", "priv/static/html/person-profile.html", "template", 9},
  {"stunden-kuerzung", "priv/static/html/stunden-kuerzung.html", "process", 10},
  {"unterlagen-eintritt", "priv/static/html/unterlagen-eintritt.html", "process", 11},
  {"view-hierarchy", "priv/static/html/view-hierarchy.html", "view", 12},
  {"view-processes", "priv/static/html/view-processes.html", "view", 13},
  {"view-table", "priv/static/html/view-table.html", "view", 14}
]

# Extract content from all pages
IO.puts("Extracting content from HTML files...")

page_data = Enum.map(pages_to_extract, fn {slug, file_path, page_type, order} ->
  IO.puts("Processing: #{slug}")
  ContentExtractor.generate_page_data(slug, file_path, page_type, order)
end)

# Generate the new seeds file content
seeds_content = """
# Script for populating the database. You can run it as:
#
#     mix run priv/repo/seeds.exs
#
# Inside the script, you can read and write to any of your
# repositories directly:
#
#     SpitexHandbuch.Repo.insert!(%SpitexHandbuch.SomeSchema{})
#
# We recommend using the bang functions (`insert!`, `update!`
# and so on) as they will fail if something goes wrong.

alias SpitexHandbuch.Handbook.Page
alias SpitexHandbuch.Domain

# Create pages with real content from original HTML files
pages = #{inspect(page_data, pretty: true, limit: :infinity)}

# Insert pages
Enum.each(pages, fn page_attrs ->
  case Ash.create(Page, page_attrs, domain: Domain) do
    {:ok, page} ->
      IO.puts("Created page: \#{page.title}")
    {:error, changeset} ->
      IO.puts("Error creating page: \#{inspect(changeset.errors)}")
  end
end)
"""

# Write the new seeds file
File.write!("lib/spitex_handbuch/seeds_with_content.exs", seeds_content)

IO.puts("Generated new seeds file: lib/spitex_handbuch/seeds_with_content.exs")
IO.puts("You can run it with: mix run lib/spitex_handbuch/seeds_with_content.exs")