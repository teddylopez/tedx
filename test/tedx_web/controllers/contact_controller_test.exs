defmodule TedxWeb.ContactControllerTest do
  # Not async: one test swaps the mailer adapter in the application env.
  use TedxWeb.ConnCase, async: false

  import Swoosh.TestAssertions

  @valid %{"name" => "ted", "email" => "ted@example.com", "message" => "hi there"}

  # A submission whose form was rendered `seconds_ago`.
  defp form(params \\ @valid, seconds_ago \\ 20) do
    started = System.system_time(:millisecond) - seconds_ago * 1000

    token =
      Phoenix.Token.sign(TedxWeb.Endpoint, "contact form", started, signed_at: div(started, 1000))

    Map.put(params, "started", token)
  end

  test "the home page renders the contact form", %{conn: conn} do
    html = conn |> get(~p"/") |> html_response(200)

    assert html =~ ~s(id="contact-form")
    assert html =~ ~s(action="/contact#contact")
    assert html =~ ~s(name="hate_mail[website]")
    assert [_, token] = Regex.run(~r/name="hate_mail\[started\]" value="([^"]+)"/, html)
    assert TedxWeb.Home.Contact.form_age(token) in 0..5_000
  end

  test "a valid submission sends the mail and redirects back to the form", %{conn: conn} do
    conn = post(conn, ~p"/contact", hate_mail: form())

    assert redirected_to(conn) == "/#contact"
    assert Phoenix.Flash.get(conn.assigns.flash, :info) == "Hate mail sent!"
    assert_email_sent(subject: "Hate Mail")
  end

  test "an invalid submission re-renders the form with errors and the input kept",
       %{conn: conn} do
    html =
      conn
      |> post(~p"/contact", hate_mail: form(%{@valid | "email" => "nope", "message" => ""}))
      |> html_response(422)

    assert html =~ "invalid format"
    assert html =~ "can&#39;t be blank"
    assert html =~ ~s(value="ted")
    assert_no_email_sent()
  end

  @tag :capture_log
  test "a honeypot submission looks successful but sends nothing", %{conn: conn} do
    conn = post(conn, ~p"/contact", hate_mail: form(Map.put(@valid, "website", "spam")))

    assert redirected_to(conn) == "/#contact"
    assert_no_email_sent()
  end

  @tag :capture_log
  test "a submission sent seconds after the page loaded looks successful but sends nothing",
       %{conn: conn} do
    conn = post(conn, ~p"/contact", hate_mail: form(@valid, 1))

    assert redirected_to(conn) == "/#contact"
    assert_no_email_sent()
  end

  test "a message with a link is sent back with an error", %{conn: conn} do
    spam = %{@valid | "message" => "love 4 porn https://spam.example/?x"}
    html = conn |> post(~p"/contact", hate_mail: form(spam)) |> html_response(422)

    assert html =~ "can&#39;t contain links"
    assert_no_email_sent()
  end

  test "a missing, forged or week-old timestamp asks the visitor to send again",
       %{conn: conn} do
    for params <- [@valid, Map.put(@valid, "started", "forged"), form(@valid, 8 * 86_400)] do
      html = conn |> post(~p"/contact", hate_mail: params) |> html_response(422)

      assert html =~ "that form expired"
      assert html =~ "hi there"
    end

    assert_no_email_sent()
  end

  describe "when the mail server fails" do
    setup do
      original = Application.fetch_env!(:tedx, Tedx.Mailer)
      Application.put_env(:tedx, Tedx.Mailer, adapter: Tedx.FailingMailAdapter)
      on_exit(fn -> Application.put_env(:tedx, Tedx.Mailer, original) end)
    end

    @tag :capture_log
    test "it says so and keeps what the visitor typed", %{conn: conn} do
      html = conn |> post(~p"/contact", hate_mail: form()) |> html_response(503)

      assert html =~ "couldn&#39;t be sent"
      assert html =~ "hi there"
    end
  end
end
