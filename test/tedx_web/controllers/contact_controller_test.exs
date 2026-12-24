defmodule TedxWeb.ContactControllerTest do
  # Not async: one test swaps the mailer adapter in the application env.
  use TedxWeb.ConnCase, async: false

  import Swoosh.TestAssertions

  @valid %{"name" => "ted", "email" => "ted@example.com", "message" => "hi there"}

  test "the home page renders the contact form", %{conn: conn} do
    html = conn |> get(~p"/") |> html_response(200)

    assert html =~ ~s(id="contact-form")
    assert html =~ ~s(action="/contact#contact")
    assert html =~ ~s(name="hate_mail[website]")
  end

  test "a valid submission sends the mail and redirects back to the form", %{conn: conn} do
    conn = post(conn, ~p"/contact", hate_mail: @valid)

    assert redirected_to(conn) == "/#contact"
    assert Phoenix.Flash.get(conn.assigns.flash, :info) == "Hate mail sent!"
    assert_email_sent(subject: "Hate Mail")
  end

  test "an invalid submission re-renders the form with errors and the input kept",
       %{conn: conn} do
    html =
      conn
      |> post(~p"/contact", hate_mail: %{@valid | "email" => "nope", "message" => ""})
      |> html_response(422)

    assert html =~ "has invalid format"
    assert html =~ "can&#39;t be blank"
    assert html =~ ~s(value="ted")
    assert_no_email_sent()
  end

  test "a honeypot submission looks successful but sends nothing", %{conn: conn} do
    conn = post(conn, ~p"/contact", hate_mail: Map.put(@valid, "website", "spam"))

    assert redirected_to(conn) == "/#contact"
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
      html = conn |> post(~p"/contact", hate_mail: @valid) |> html_response(503)

      assert html =~ "couldn&#39;t be sent"
      assert html =~ "hi there"
    end
  end
end
