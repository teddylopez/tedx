defmodule Tedx.PortfolioProjects do
  @moduledoc """
  Portfolio projects shown on /portfolio, in display order.

  Each project's `name` is its URL slug and the base name of its images:
  `priv/static/images/thumbnails/<name>_thumb.webp` (600px wide) and
  `priv/static/images/portfolio/<name>.webp` (1720px) plus `<name>-860.webp`.

  `demo` is the live demo's URL, `:offline` for demos that went down with
  Heroku's free plans (the old URLs are in git history; worth reviving),
  or `nil` for projects that never had one. Only live demos get a button.
  `private: true` marks projects whose `git` repo isn't public, so the site
  doesn't link to it.
  """

  @projects [
    %{
      name: "scouted",
      title: "scouted",
      subtitle: "Not another baseball project!",
      desc:
        "A baseball scouting report app, first built in Ruby on Rails and rebuilt in Elixir and Phoenix as my way of learning both. The goal is a complete baseball operations site like the ones I build professionally for the Rays, and before that the Nationals. LiveView gives it the real-time feel of a React or Vue app without much JavaScript.",
      tech: ["Phoenix", "Elixir", "tailwindcss", "Alpine.js", "LiveView"],
      demo: :offline,
      private: true,
      git: "https://github.com/teddylopez/scouted"
    },
    %{
      name: "stat_lines",
      title: "Stat Lines",
      subtitle: "Good day at the plate",
      desc:
        "Stat Lines is a basic JavaScript application that displays baseball player stats for a given game. Data is initially fetched from the backend on page-load, and uses 'infinite scrolling' that fetches more data when a user scrolls to the bottom of the table. The stat table itself is a reusable component that has the flexibility to render different stat types depending on the player.",
      tech: ["React", "Node.js", "PostgreSQL"],
      demo: :offline,
      git: "https://github.com/teddylopez/stat-lines"
    },
    %{
      name: "pitcher_trends",
      title: "Pitcher Trends",
      subtitle: "I think his arm's about to fall off!",
      desc:
        "A simple Ruby on Rails data visualization application that displays baseball pitcher trends over the course of a season. It can help highlight potential performance irregularities or health risks. Built using Ruby on Rails, PostgreSQL, and JavaScript library ChartJS.",
      tech: ["Ruby on Rails", "PostgreSQL", "ChartJS"],
      demo: :offline,
      git: "https://github.com/teddylopez/pitcher_trends"
    },
    %{
      name: "tedsurf",
      title: "TedSurf",
      subtitle: "A Vue.js surf report application",
      desc:
        "It's firing! This simple desktop and mobile friendly Vue.js application gives you the surf forecast for three of my favorite surfing destinations. It retrieves data from a mainstream surf forecast provider's API that doesn't seem to be very secure.",
      tech: ["Vue.js", "JavaScript", "Responsive Design"],
      demo: :offline,
      git: "https://github.com/teddylopez/vue-surf"
    },
    %{
      name: "trailer_hitch",
      title: "trailer_hitch",
      subtitle: "I need a new toy!",
      desc:
        "trailer_hitch is a Ruby on Rails application that scrapes the popular vehicle auction website bringatrailer.com. I built a basic frontend to view upcoming auctions, but the primary purpose of the app is to compile them in an email that gets sent to my inbox every morning and evening when there are listings that expire within the next 12 hours that are under a certain pricepoint.",
      tech: ["Ruby on Rails"],
      demo: :offline,
      git: "https://github.com/teddylopez/trailer_hitch"
    },
    %{
      name: "tedtracker",
      title: "tedtracker",
      subtitle: "An enterprise-ready time management application",
      desc:
        "Big Brother Ted is watching. Enter your weekly hours or get fired! Employees submit billable hours and overtime requests, and admins approve or reject them from a dashboard. Scheduled jobs email reminders to log time and text admins through Twilio when submissions are waiting. Built with Ruby on Rails and PostgreSQL.",
      tech: ["Ruby on Rails", "PostgreSQL", "Twilio API"],
      demo: nil,
      git: "https://github.com/teddylopez/tedtracker"
    },
    %{
      name: "covid",
      title: "COVID-19 Tracker",
      subtitle: ":/",
      desc:
        "This desktop and mobile friendly data visualization app uses ChartJS and Leaflet to display worldwide COVID-19 data provided by the disease.sh API. I don't know what to believe anymore!",
      tech: ["React", "Firebase", "ChartJS", "Leaflet", "Responsive design"],
      demo: "https://covid-tracker-4acd6.web.app/",
      git: "https://github.com/teddylopez/covid-tracker"
    },
    %{
      name: "depth_chart",
      title: "Depth Chart",
      subtitle: "Who's on third?",
      desc:
        "Drag and drop players and rearrange them however you want to build your team! Depth charts are updated and saved to the backend via an AJAX request that is triggered when the chart gets updated.",
      tech: ["Ruby on Rails", "JavaScript"],
      demo: :offline,
      git: "https://github.com/teddylopez/depth-chart"
    },
    %{
      name: "tedtalks",
      title: "Ted Talks",
      subtitle: "My first portfolio website",
      desc:
        "This was the first portfolio website I made. I spent a lot of time building a website with a simple, clean, and streamlined look.",
      tech: ["Ruby on Rails"],
      demo: :offline,
      git: "https://github.com/teddylopez/portfolio"
    },
    %{
      name: "tedspace",
      title: "tedspace",
      subtitle: "My second portfolio website",
      desc:
        "tedspace is my second portfolio website built using Ruby on Rails and PostgreSQL. Photos and videos are hosted on AWS, blog posts were rarely updated, and there's an entire page dedicated to the worst of twitter.",
      tech: ["Ruby on Rails", "PostgreSQL", "AWS", "TwitterAPI"],
      demo: :offline,
      git: "https://github.com/teddylopez/tedspace"
    },
    %{
      name: "tedlopez",
      title: "tedlopez",
      subtitle: "My latest portfolio website... this one!",
      desc:
        "I rebuilt my last portfolio website into a concise, mobile-friendly and responsive website. Initially, I built it using JavaScript and React, and most recently redesigned it with Elixir and Phoenix. You can view both codebases on my github page.",
      tech: ["Elixir", "Phoenix", "JavaScript", "React"],
      demo: "https://www.tedlopez.us/",
      git: "https://github.com/teddylopez/tedx"
    },
    %{
      name: "amazon",
      title: "Amazon",
      subtitle: "A less evil Amazon made with React",
      desc:
        "This is a basic functionality ecommerce website built using React for the frontend, Firebase for the backend database, and stripe for payment processing. I built it primarily to learn and practice basic frontend development and styling with React",
      tech: ["React", "Firebase", "Stripe"],
      demo: "https://fir-6bf26.web.app/",
      git: "https://github.com/teddylopez/amazon-clone"
    },
    %{
      name: "beatsbyted",
      title: "BeatsByTed",
      subtitle: "A keyboard music player",
      desc: "Everybody hates a beatboxer, so go ahead and use this instead!",
      tech: ["JavaScript"],
      demo: :offline,
      git: "https://github.com/teddylopez/drum-kit"
    },
    %{
      name: "tedmetrics",
      title: "tedmetrics",
      subtitle: "Like Google Analytics if it was made by Ted",
      desc:
        "A website analytics app from the Bloc curriculum. Users add a JavaScript snippet to their own sites; each tracked event is sent as JSON to the tedmetrics API and charted with the Chartkick and Groupdate gems. Analyzing website data was a big part of my job at the time, and I wanted to see how those tools work.",
      tech: ["Ruby on Rails", "JavaScript", "ChartJS"],
      demo: :offline,
      git: "https://github.com/teddylopez/tedmetrics"
    },
    %{
      name: "tedness",
      title: "tedness",
      subtitle: "A music player app",
      desc:
        "A music player site built with React for Bloc's web development course. It has a landing page, an album library, and album pages, styled with Bootstrap to work on any screen. I'd built the same project in plain JavaScript, jQuery, and Angular first, so it was my first full project in React.",
      tech: ["JavaScript", "Angular", "React", "Bootstrap"],
      demo: :offline,
      git: "https://github.com/teddylopez/tedness"
    },
    %{
      name: "ted_weatherman",
      title: "Ted Weatherman",
      subtitle: "It can't be that cold out there",
      desc:
        "Forget the umbrella! This React application tells you the weather for whatever location you enter by fetching data from the OpenWeatherMap API.",
      tech: ["JavaScript", "React"],
      demo: :offline,
      git: "https://github.com/teddylopez/weatherman"
    },
    %{
      name: "monthlyvue",
      title: "monthlyVue",
      subtitle: "Let's reschedule... a calendar application using Vue.js",
      desc:
        "What's the action? Check your schedge with this calendar app built with Vue.js. It makes use of Vuetify for frontend styling and Google Firebase for its backend database.",
      tech: ["Vue.js", "Vuetify", "Firebase"],
      demo: :offline,
      git: "https://github.com/teddylopez/monthly-vue"
    },
    %{
      name: "tedtype",
      title: "TedType",
      subtitle: "A quick-search that finds cities using an external API",
      desc: "Keep mashing those keys until you find what you're looking for.",
      tech: ["JavaScript"],
      demo: "https://type-ahead.firebaseapp.com/",
      git: "https://github.com/teddylopez/type-ahead"
    },
    %{
      name: "teddygrams",
      title: "teddygrams",
      subtitle: "Photo sharing for Ted",
      desc:
        "teddygrams is a image sharing application that was built using React. I also incorporated Redux into the project to manage component state.",
      tech: ["React", "Redux"],
      demo: nil,
      git: "https://github.com/teddylopez/teddygrams"
    }
  ]

  @doc "All projects, in display order."
  def all, do: @projects

  @doc "Finds a project by its name (URL slug). Returns nil if there is none."
  def get(name) when is_binary(name), do: Enum.find(@projects, &(&1.name == name))

  @doc "Returns a project's 1-based position in display order and the total count."
  def position(%{name: name}) do
    {Enum.find_index(@projects, &(&1.name == name)) + 1, length(@projects)}
  end

  @doc """
  Returns `{previous, next}` for a project in display order, wrapping
  around at either end.
  """
  def neighbors(%{name: name}) do
    index = Enum.find_index(@projects, &(&1.name == name))
    count = length(@projects)

    {Enum.at(@projects, rem(index - 1 + count, count)), Enum.at(@projects, rem(index + 1, count))}
  end
end
