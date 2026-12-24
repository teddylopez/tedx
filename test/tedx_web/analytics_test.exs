defmodule TedxWeb.AnalyticsTest do
  # Not async: changes application env.
  use TedxWeb.ConnCase, async: false

  test "no analytics script unless a Umami website ID is configured", %{conn: conn} do
    refute conn |> get(~p"/") |> html_response(200) =~ "cloud.umami.is"
  end

  describe "with a Umami website ID" do
    setup do
      Application.put_env(:tedx, :umami_website_id, "test-website-id")
      on_exit(fn -> Application.delete_env(:tedx, :umami_website_id) end)
    end

    test "every page loads the Umami script", %{conn: conn} do
      for path <- [~p"/", ~p"/portfolio", ~p"/portfolio/scouted"] do
        html = conn |> get(path) |> html_response(200)

        assert html =~ ~s(src="https://cloud.umami.is/script.js")
        assert html =~ ~s(data-website-id="test-website-id")
      end
    end
  end

  test "key clicks are tagged as Umami events", %{conn: conn} do
    home = conn |> get(~p"/") |> html_response(200)
    assert home =~ ~s(data-umami-event="view-my-work")
    assert home =~ ~s(data-umami-event="contact-submit")
    assert home =~ ~s(data-umami-event="nav-portfolio")

    project = conn |> get(~p"/portfolio/covid") |> html_response(200)
    assert project =~ ~s(data-umami-event="live-demo")
    assert project =~ ~s(data-umami-event="source-code")
    assert project =~ ~s(data-umami-event-project="covid")
  end
end
