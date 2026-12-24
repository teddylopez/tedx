defmodule TedxWeb.SEO do
  @moduledoc """
  Page metadata for search engines and link previews.

  Controllers may assign `:page_title`, `:meta_description`, and `:og_image`
  (the base name of a card in `priv/static/images/og/`, e.g. `"covid"`). The
  root layout fills in anything missing from the defaults here.

  Share cards are 1200x630 JPEGs generated from the `/dev/og/:id` pages; see
  the README.
  """

  @default_title "Ted López · Full Stack Developer"
  # Kept under ~160 characters, the length search results show.
  @default_description "Software engineer and web developer in St. Petersburg, Florida, " <>
                         "building tools for baseball R&D, healthcare, defense, and tech."

  def default_title, do: @default_title
  def default_description, do: @default_description

  @doc "Title for a page: `\"<page> · Ted López\"`."
  def title(page), do: "#{page} · Ted López"

  @doc """
  Shortens `text` to at most `max` characters for a meta description (search
  engines show roughly the first 160).

  Prefers ending on a complete sentence. If even the first sentence is too
  long, or the sentences that fit are too short to say much, it breaks at a
  word and adds an ellipsis instead.
  """
  def truncate(text, max \\ 160) do
    if String.length(text) <= max do
      text
    else
      case whole_sentences(text, max) do
        fitting when byte_size(fitting) >= 60 -> fitting
        _ -> at_word(text, max)
      end
    end
  end

  # The longest run of leading sentences that fits in `max` characters.
  defp whole_sentences(text, max) do
    text
    |> String.split(~r/(?<=[.!?])\s+/)
    |> Enum.reduce_while("", fn sentence, acc ->
      candidate = if acc == "", do: sentence, else: acc <> " " <> sentence
      if String.length(candidate) <= max, do: {:cont, candidate}, else: {:halt, acc}
    end)
  end

  defp at_word(text, max) do
    text
    |> String.slice(0, max - 1)
    |> String.replace(~r/\s+\S*$/, "")
    |> String.trim_trailing(",.;:-")
    |> Kernel.<>("…")
  end
end
