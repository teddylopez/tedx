defmodule Tedx.HateMailTest do
  use ExUnit.Case, async: true

  import Swoosh.TestAssertions

  alias Tedx.HateMail

  @valid %{"name" => "ted", "email" => "ted@example.com", "message" => "hi"}

  describe "validation_errors/1" do
    test "accepts a valid submission" do
      assert HateMail.validation_errors(@valid) == nil
    end

    test "requires every field" do
      errors = HateMail.validation_errors(%{})

      assert errors[:name] == {"can't be blank", []}
      assert errors[:email] == {"can't be blank", []}
      assert errors[:message] == {"can't be blank", []}
    end

    test "treats whitespace-only fields as blank" do
      assert HateMail.validation_errors(%{@valid | "name" => "   "})[:name] ==
               {"can't be blank", []}
    end

    test "checks the email and message" do
      errors = HateMail.validation_errors(%{@valid | "email" => "nope", "message" => "x"})

      assert errors[:email] == {"invalid format", []}
      assert errors[:message] == {"should be at least 2 character(s)", []}
    end

    test "rejects links in the name and message" do
      for spam <- [
            "love 4 porn https://spam.example/?x",
            "visit http://spam.example",
            "go to www.spam.example",
            "Хорошее место. <a href=https://spam.example/>текст</a>",
            "[url=https://spam.example]x[/url]"
          ] do
        errors = HateMail.validation_errors(%{@valid | "name" => spam, "message" => spam})

        assert errors[:name] == {"can't contain links (spam filter)", []}, spam
        assert errors[:message] == {"can't contain links (spam filter)", []}, spam
      end
    end

    test "allows words that merely mention the web" do
      assert HateMail.validation_errors(%{@valid | "message" => "Saw your site on GitHub, nice"}) ==
               nil
    end
  end

  describe "submit/1" do
    test "sends a valid submission to the site owner" do
      assert HateMail.submit(@valid) == :ok

      assert_email_sent(
        subject: "Hate Mail",
        to: "tedmlopez@gmail.com",
        reply_to: {"ted", "ted@example.com"}
      )
    end

    test "returns errors and sends nothing for an invalid submission" do
      assert {:error, :invalid, errors} = HateMail.submit(%{})
      assert Keyword.has_key?(errors, :name)
      assert_no_email_sent()
    end

    @tag :capture_log
    test "drops submissions that fill in the honeypot" do
      assert HateMail.submit(Map.put(@valid, "website", "http://spam.example")) == :ok
      assert_no_email_sent()
    end

    @tag :capture_log
    test "drops submissions sent faster than a person could type" do
      assert HateMail.submit(@valid, form_age: 800) == :ok
      assert_no_email_sent()
    end

    test "sends submissions that took a human amount of time" do
      assert HateMail.submit(@valid, form_age: 20_000) == :ok
      assert_email_sent(subject: "Hate Mail")
    end

    test "does not send messages with links" do
      assert {:error, :invalid, errors} =
               HateMail.submit(%{@valid | "message" => "https://spam.example"}, form_age: 20_000)

      assert errors[:message] == {"can't contain links (spam filter)", []}
      assert_no_email_sent()
    end
  end

  test "email/1 escapes submitted text in the HTML body" do
    email = HateMail.email(%{@valid | "message" => "<script>alert(1)</script>"})

    assert email.html_body =~ "&lt;script&gt;alert(1)&lt;/script&gt;"
    refute email.html_body =~ "<script>"
    assert email.text_body =~ "<script>alert(1)</script>"
  end
end
