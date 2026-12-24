defmodule TedxWeb.SEOTest do
  use TedxWeb.ConnCase, async: true

  alias Tedx.PortfolioProjects
  alias TedxWeb.SEO

  defp meta(html, attr, name) do
    case Regex.run(~r{<meta #{attr}="#{Regex.escape(name)}" content="([^"]*)"}, html) do
      [_, content] -> unescape(content)
      nil -> nil
    end
  end

  # Attribute values are HTML-escaped; compare against the real text.
  defp unescape(text) do
    text
    |> String.replace("&#39;", "'")
    |> String.replace("&quot;", ~s("))
    |> String.replace("&lt;", "<")
    |> String.replace("&gt;", ">")
    |> String.replace("&amp;", "&")
  end

  test "the home page has a description, canonical URL, and share card", %{conn: conn} do
    html = conn |> get(~p"/") |> html_response(200)

    assert meta(html, "name", "description") == SEO.default_description()
    assert html =~ ~s(<link rel="canonical" href="#{TedxWeb.Endpoint.url()}/">)
    assert meta(html, "property", "og:title") == "Ted López · Full Stack Developer"
    assert meta(html, "property", "og:image") =~ ~r{^http.*/images/og/home\.jpg}
    assert meta(html, "name", "twitter:card") == "summary_large_image"
    assert html =~ ~s("@type":"Person")
  end

  test "project pages describe the project and use its card", %{conn: conn} do
    project = PortfolioProjects.get("tedness")
    html = conn |> get(~p"/portfolio/tedness") |> html_response(200)

    description = meta(html, "name", "description")
    assert String.length(description) <= 160
    assert String.starts_with?(project.desc, String.trim_trailing(description, "…"))
    refute String.ends_with?(description, "…")
    assert meta(html, "property", "og:title") == "tedness · Ted López"
    assert meta(html, "property", "og:image") =~ ~r{/images/og/tedness\.jpg}
    assert html =~ ~s(<link rel="canonical" href="#{TedxWeb.Endpoint.url()}/portfolio/tedness">)
  end

  test "the portfolio page has its own description and card", %{conn: conn} do
    html = conn |> get(~p"/portfolio") |> html_response(200)

    assert meta(html, "name", "description") =~ "projects by Ted López"
    assert meta(html, "property", "og:image") =~ ~r{/images/og/portfolio\.jpg}
  end

  test "every page has a share card image" do
    for id <- ["home", "portfolio" | Enum.map(PortfolioProjects.all(), & &1.name)] do
      assert File.exists?("priv/static/images/og/#{id}.jpg"), "missing og/#{id}.jpg"
    end
  end

  test "sitemap.xml lists every page", %{conn: conn} do
    conn = get(conn, "/sitemap.xml")

    assert response_content_type(conn, :xml)
    body = response(conn, 200)
    assert body =~ "<loc>#{TedxWeb.Endpoint.url()}/</loc>"
    assert body =~ "<loc>#{TedxWeb.Endpoint.url()}/portfolio/scouted</loc>"
    assert length(Regex.scan(~r/<loc>/, body)) == length(PortfolioProjects.all()) + 2
  end

  test "robots.txt allows everything and points at the sitemap", %{conn: conn} do
    body = conn |> get("/robots.txt") |> response(200)

    assert body =~ "Allow: /"
    assert body =~ "Sitemap: https://www.tedlopez.us/sitemap.xml"
  end

  test "every project's meta description fits and ends on a whole sentence" do
    for %{name: name, desc: desc} <- PortfolioProjects.all() do
      description = SEO.truncate(desc)

      assert String.length(description) <= 160, name
      assert String.ends_with?(description, [".", "!", "?"]), "#{name}: #{description}"
    end
  end

  test "the default description fits in search results" do
    assert String.length(SEO.default_description()) <= 160
  end

  describe "truncate/2" do
    test "leaves short text alone" do
      assert SEO.truncate("Short.", 160) == "Short."
    end

    test "ends on the last whole sentence that fits" do
      text =
        "First sentence here, long enough to stand on its own as a description. " <>
          "Second sentence is fine too. " <> String.duplicate("and on ", 30) <> "forever."

      assert SEO.truncate(text, 120) ==
               "First sentence here, long enough to stand on its own as a description. " <>
                 "Second sentence is fine too."
    end

    test "doesn't split on dots inside words like disease.sh or Vue.js" do
      text =
        "Uses data from the disease.sh API and Vue.js for the interface, which is " <>
          "described here in enough detail to matter. " <>
          String.duplicate("and on ", 30) <> "forever."

      assert SEO.truncate(text, 160) ==
               "Uses data from the disease.sh API and Vue.js for the interface, which is " <>
                 "described here in enough detail to matter."
    end

    test "cuts long text at a word boundary with an ellipsis" do
      text = String.duplicate("word ", 50)
      result = SEO.truncate(text, 20)

      assert String.length(result) <= 20
      assert String.ends_with?(result, "word…")
    end
  end
end
