defmodule TedxWeb.CoreComponents do
  @moduledoc """
  Shared UI components: site navigation, mobile sidebar, footer, page
  sections, and flash messages.

  Interactive behaviour (mobile menu, scrolled nav, flash dismissal) is
  plain JavaScript in `assets/js`, wired up through `data-*` attributes.
  """
  use Phoenix.Component

  def nav(assigns) do
    ~H"""
    <nav
      id="nav"
      class="fixed top-0 w-full text-white bg-transparent h-20 flex justify-center items-center text-base z-50 transition-all duration-[800ms] ease-linear"
    >
      <div class="inner-content flex justify-between items-center z-1 w-full px-6 max-w-[1100px]">
        <a
          class="brand opacity-100 text-white justify-self-start cursor-pointer text-xl flex items-center ml-6 font-bold no-underline"
          style="text-shadow: 3px 3px 0px #000, -1px -1px 0px #000, 1px -1px 0px #000, -1px 1px 0px #000, 3px 3px 0px #000;"
          href="#"
        >
          tedlopez
        </a>
        <button
          type="button"
          id="mobile-icon"
          data-menu-toggle
          aria-controls="sidebar"
          aria-expanded="false"
          aria-label="Open menu"
          class="hidden filter drop-shadow-md md:hidden sticky top-0 right-0 transform translate-x-[-100%] translate-y-[10%] text-3xl text-white cursor-pointer"
        >
          <svg
            stroke="currentColor"
            fill="currentColor"
            stroke-width="0"
            viewBox="0 0 512 512"
            height="1em"
            width="1em"
            xmlns="http://www.w3.org/2000/svg"
          >
            <path d="M294.396 52.127c-17.944.066-35.777 1.834-52.886 4.746-86.727 14.76-135.612 53.467-161.99 107.824 31.215-2.434 62.002-5.024 91.966-4.838 24.114.15 47.696 2.097 70.54 7.37 15.15 3.5 24.652 16.647 27.607 31.735 2.954 15.088.858 32.92-5.055 51.553l-.287.904-.468.826c-7.762 13.64-24.263 24.498-45.295 35.994-21.032 11.497-46.695 22.693-72.27 32.428-25.574 9.735-51.012 17.98-71.575 23.437-7.254 1.925-13.85 3.48-19.735 4.657 2.275 31.13 6.562 63.38 12.008 95.98 140.118-38.25 273.5-79.888 403.51-123.254 25.935-44.457 29.927-86.448 16.967-126.734-22.393-69.605-60.9-107.048-105.215-126.168-27.696-11.95-57.913-16.57-87.82-16.46zM130.184 179.205c-9.06.51-18.265 1.156-27.532 1.836L59.31 329.386c3.384-.79 6.936-1.663 10.754-2.676 4.004-1.063 8.27-2.27 12.66-3.554 10.022-31.07 43.3-131.415 47.46-143.95zm-46.7 3.262c-10.868.826-21.824 1.654-32.908 2.37-.32.445-.714.947-1.318 2.267-1.58 3.45-3.375 9.418-4.912 16.724-3.075 14.612-5.37 34.727-6.705 54.877-1.333 20.15-1.73 40.438-1.193 55.582.268 7.572.79 13.905 1.442 17.96.048.306.078.312.13.59.46-.01 1.033-.044 1.546-.064l43.918-150.306zM224 183c-15.596 0-28.66 12.582-28.66 28.152s13.064 28.155 28.66 28.155 28.66-12.584 28.66-28.155c0-15.57-13.064-28.152-28.66-28.152zm0 18c6.12 0 10.66 4.567 10.66 10.152 0 5.586-4.54 10.155-10.66 10.155s-10.66-4.57-10.66-10.155c0-5.585 4.54-10.152 10.66-10.152zm230.19 144.865C330.383 386.852 203.285 426.23 70.054 462.56c.413 2.317.81 4.63 1.232 6.948 147.607-26.65 255.974-68.965 371.36-109.164 4.118-4.857 7.947-9.68 11.546-14.48z">
            </path>
          </svg>
        </button>
        <ul id="nav-menu" class="nav-menu flex items-center list-none text-center -mr-[22px]">
          <.nav_item href="#about-me" classes="about-me">
            About Me
          </.nav_item>
          <.nav_item href="#skills" classes="skills">
            Skills
          </.nav_item>
          <.nav_item href="#experience" classes="experience">
            Experience
          </.nav_item>
          <.nav_item href="#contact" classes="contact">
            Contact
          </.nav_item>
        </ul>
        <div class="hidden md:block bg-[#ff1744] px-3 py-1 rounded-full text-black text-sm">
          Portfolio
        </div>
      </div>
    </nav>
    """
  end

  attr :href, :string, required: true
  attr :classes, :string, default: nil
  slot :inner_block, required: true

  def nav_item(assigns) do
    ~H"""
    <li class={"h-20 #{@classes}"}>
      <a href={@href} class="text-white flex items-center no-underline px-4 h-full cursor-pointer">
        {render_slot(@inner_block)}
      </a>
    </li>
    """
  end

  def sidebar(assigns) do
    ~H"""
    <div
      id="sidebar"
      class="closed text-[rgb(255,255,255)] fixed z-[999] w-full h-full bg-[rgb(13,13,13)] transition-all duration-300 ease-in-out opacity-100 hidden"
    >
      <div class="frown flex justify-end p-[25px] px-12 text-2xl text-white">
        <button type="button" data-menu-toggle aria-label="Close menu">
          <svg
            class="cursor-pointer"
            stroke="currentColor"
            fill="none"
            stroke-width="0"
            viewBox="0 0 24 24"
            height="1em"
            width="1em"
            xmlns="http://www.w3.org/2000/svg"
          >
            <path
              d="M9 11C9.55228 11 10 10.5523 10 10C10 9.44772 9.55228 9 9 9C8.44772 9 8 9.44772 8 10C8 10.5523 8.44772 11 9 11Z"
              fill="currentColor"
            >
            </path>
            <path
              d="M14 17C14 15.8954 13.1046 15 12 15C10.8954 15 10 15.8954 10 17H8C8 14.7909 9.79086 13 12 13C14.2091 13 16 14.7909 16 17H14Z"
              fill="currentColor"
            >
            </path>
            <path
              d="M16 10C16 10.5523 15.5523 11 15 11C14.4477 11 14 10.5523 14 10C14 9.44772 14.4477 9 15 9C15.5523 9 16 9.44772 16 10Z"
              fill="currentColor"
            >
            </path>
            <path
              fill-rule="evenodd"
              clip-rule="evenodd"
              d="M22 12C22 17.5228 17.5228 22 12 22C6.47715 22 2 17.5228 2 12C2 6.47715 6.47715 2 12 2C17.5228 2 22 6.47715 22 12ZM20 12C20 16.4183 16.4183 20 12 20C7.58172 20 4 16.4183 4 12C4 7.58172 7.58172 4 12 4C16.4183 4 20 7.58172 20 12Z"
              fill="currentColor"
            >
            </path>
          </svg>
        </button>
      </div>
      <div class="flex justify-center items-center">
        <div>
          <ul class="text-center">
            <.sidebar_item href="#">
              tedlopez
            </.sidebar_item>
            <.sidebar_item href="#">
              Portfolio
            </.sidebar_item>
            <.sidebar_item href="#">
              Github
            </.sidebar_item>
            <.sidebar_item href="#">
              LinkedIn
            </.sidebar_item>
          </ul>
        </div>
      </div>
    </div>
    """
  end

  attr :href, :string, required: true
  slot :inner_block, required: true

  def sidebar_item(assigns) do
    ~H"""
    <li class="flex items-center justify-center text-[1.5rem] list-none transition-all duration-200 ease-in-out no-underline text-[rgb(255,255,255)] cursor-pointer m-[70px]">
      <a href={@href} data-menu-close class="h-full flex items-center no-underline">
        {render_slot(@inner_block)}
      </a>
    </li>
    """
  end

  def footer(assigns) do
    ~H"""
    <footer class="bg-[rgb(1,6,6)] h-20 py-5 px-48 mb-0 flex items-center">
      <div class="flex flex-col justify-center items-center w-full">
        <section class="w-full">
          <div class="inner-content text-white flex justify-between items-center ">
            <div>tedlopez</div>
            <div class="details flex flex-col">
              <small>240-271-7135 · tedmlopez@gmail.com</small>
              <small>tedlopez ©️ 2021 All Rights Reserved</small>
            </div>
            <div class="icons flex justify-between items-center w-[240px]">
              <a
                href="https://www.linkedin.com/in/tedmlopez/"
                target="_blank"
                aria-label="LinkedIn"
                class="text-white justify-start cursor-pointer no-underline text-[1rem] flex items-center font-bold"
              >
                <svg
                  stroke="currentColor"
                  fill="currentColor"
                  stroke-width="0"
                  viewBox="0 0 448 512"
                  height="1.5rem"
                  width="1.5rem"
                  xmlns="http://www.w3.org/2000/svg"
                >
                  <path d="M416 32H31.9C14.3 32 0 46.5 0 64.3v383.4C0 465.5 14.3 480 31.9 480H416c17.6 0 32-14.5 32-32.3V64.3c0-17.8-14.4-32.3-32-32.3zM135.4 416H69V202.2h66.5V416zm-33.2-243c-21.3 0-38.5-17.3-38.5-38.5S80.9 96 102.2 96c21.2 0 38.5 17.3 38.5 38.5 0 21.3-17.2 38.5-38.5 38.5zm282.1 243h-66.4V312c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9V416h-66.4V202.2h63.7v29.2h.9c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9V416z">
                  </path>
                </svg>
              </a>
              <a
                href="https://github.com/teddylopez"
                target="_blank"
                aria-label="GitHub"
                class="text-white justify-start cursor-pointer no-underline text-[1rem] flex items-center font-bold"
              >
                <svg
                  stroke="currentColor"
                  fill="currentColor"
                  stroke-width="0"
                  version="1.1"
                  viewBox="0 0 32 32"
                  height="2rem"
                  width="2rem"
                  xmlns="http://www.w3.org/2000/svg"
                >
                  <path d="M16 5.343c-6.196 0-11.219 5.023-11.219 11.219 0 4.957 3.214 9.162 7.673 10.645 0.561 0.103 0.766-0.244 0.766-0.54 0-0.267-0.010-1.152-0.016-2.088-3.12 0.678-3.779-1.323-3.779-1.323-0.511-1.296-1.246-1.641-1.246-1.641-1.020-0.696 0.077-0.682 0.077-0.682 1.126 0.078 1.72 1.156 1.72 1.156 1.001 1.715 2.627 1.219 3.265 0.931 0.102-0.723 0.392-1.219 0.712-1.498-2.49-0.283-5.11-1.246-5.11-5.545 0-1.226 0.438-2.225 1.154-3.011-0.114-0.285-0.501-1.426 0.111-2.97 0 0 0.941-0.301 3.085 1.15 0.894-0.25 1.854-0.373 2.807-0.377 0.953 0.004 1.913 0.129 2.809 0.379 2.14-1.453 3.083-1.15 3.083-1.15 0.613 1.545 0.227 2.685 0.112 2.969 0.719 0.785 1.153 1.785 1.153 3.011 0 4.31-2.624 5.259-5.123 5.537 0.404 0.348 0.761 1.030 0.761 2.076 0 1.5-0.015 2.709-0.015 3.079 0 0.299 0.204 0.648 0.772 0.538 4.455-1.486 7.666-5.69 7.666-10.645 0-6.195-5.023-11.219-11.219-11.219z">
                  </path>
                </svg>
              </a>
            </div>
          </div>
        </section>
      </div>
    </footer>
    """
  end

  attr :id, :string, required: false, default: nil
  attr :dark, :string, required: false, default: "true"
  attr :class, :string, default: nil
  slot :inner_block, required: true

  def content_container(assigns) do
    ~H"""
    <div
      id={@id}
      class={"#{if @dark == "true", do: "bg-black text-white", else: "bg-white text-black"}
              #{ @class}"}
    >
      {render_slot(@inner_block)}
    </div>
    """
  end

  attr :id, :string, required: true
  attr :dark, :string, required: false, default: "true"
  slot :left_slot, required: true
  slot :right_slot, required: true

  def content_section(assigns) do
    ~H"""
    <div
      id={@id}
      class="grid grid-cols-1 md:grid-cols-2 gap-4 h-screen flex justify-center py-32 mx-44 content-center"
    >
      <div class="content-left">
        {render_slot(@left_slot)}
      </div>
      <div class="content-right">
        {render_slot(@right_slot)}
      </div>
    </div>
    """
  end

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
