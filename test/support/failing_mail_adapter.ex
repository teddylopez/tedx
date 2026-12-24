defmodule Tedx.FailingMailAdapter do
  @moduledoc "A Swoosh adapter whose deliveries always fail, for testing error handling."
  use Swoosh.Adapter

  @impl true
  def deliver(_email, _config), do: {:error, :smtp_unavailable}
end
