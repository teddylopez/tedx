defmodule TedxWeb.CoreComponents do
  @moduledoc """
  Shared UI components. Site chrome (nav, sidebar, footer) lives in
  `TedxWeb.Layouts`.
  """
  use Phoenix.Component

  @doc """
  Renders a flash message for the given kind. Clicking it dismisses it
  (see `assets/js/flash.js`).
  """
  attr :flash, :map, required: true, doc: "the map of flash messages"
  attr :kind, :atom, values: [:info, :error], required: true

  def flash(assigns) do
    ~H"""
    <p
      :if={msg = Phoenix.Flash.get(@flash, @kind)}
      id={"flash-#{@kind}"}
      class={["alert", @kind == :info && "alert-info", @kind == :error && "alert-danger"]}
      role="alert"
      data-flash
    >
      {msg}
    </p>
    """
  end

  @doc """
  Renders the info and error flash messages.
  """
  attr :flash, :map, required: true, doc: "the map of flash messages"

  def flash_group(assigns) do
    ~H"""
    <div id="flash-group" aria-live="polite">
      <.flash kind={:info} flash={@flash} />
      <.flash kind={:error} flash={@flash} />
    </div>
    """
  end
end
