defmodule TedxWeb.Home.Experience do
  use TedxWeb, :html

  alias Tedx.Experience

  def experience(assigns) do
    assigns =
      assign(assigns,
        jobs:
          Enum.map(
            Experience.jobs(),
            &%{org: &1.company, title: &1.title, timeline: &1.timeline, details: &1.details}
          ),
        education:
          Enum.map(
            Experience.education(),
            &%{org: &1.school, title: &1.about, timeline: &1.timeline, details: &1.details}
          ),
        training: Experience.training()
      )

    ~H"""
    <div id="experience" class="section dark">
      <div class="resume">
        <h2 class="header">Experience</h2>
        <.timeline entries={@jobs} />

        <h2 class="header">Education</h2>
        <.timeline entries={@education} />

        <h2 class="header">Training</h2>
        <div class="training-list">
          <div :for={{category, courses} <- @training} class="category-group">
            <h3>{Experience.label_category(category)}</h3>
            <ul class="course-list">
              <li :for={course <- courses} class="course-link">
                <a href={course.link} target="_blank" rel="noopener">{course.title}</a>
              </li>
            </ul>
          </div>
        </div>
      </div>
    </div>
    """
  end

  attr :entries, :list, required: true, doc: "maps with :org, :title, :timeline, :details"

  # Dates and organization on the left, role and description on the right,
  # joined by a vertical line with a dot per entry (see home.css).
  defp timeline(assigns) do
    ~H"""
    <ol class="timeline">
      <li :for={entry <- @entries} class="timeline-entry">
        <div class="timeline-when">
          <p class="timeline-years">{Experience.years(entry.timeline)}</p>
          <p class="timeline-org">{entry.org}</p>
          <p class="timeline-dates">{entry.timeline}</p>
        </div>
        <div class="timeline-what">
          <h3 class="timeline-title">{entry.title}</h3>
          <p :if={entry.details != ""} class="timeline-desc">{entry.details}</p>
        </div>
      </li>
    </ol>
    """
  end
end
