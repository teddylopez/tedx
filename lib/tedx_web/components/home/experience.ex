defmodule TedxWeb.Home.Experience do
  use TedxWeb, :html

  alias Tedx.Experience

  def experience(assigns) do
    assigns =
      assign(assigns,
        jobs: Experience.jobs(),
        education: Experience.education(),
        training: Experience.training()
      )

    ~H"""
    <div id="experience" class="section dark">
      <div>
        <h1 class="header">Experience</h1>
        <div :for={job <- @jobs} class="job-details">
          <h2>{job.title}</h2>
          <h3>{job.company}</h3>
          <h3>{job.timeline}</h3>
          <div class="job-description">{job.details}</div>
        </div>

        <h1 class="header">Education</h1>
        <div :for={school <- @education} class="job-details">
          <h2>{school.school}</h2>
          <h3>{school.about}</h3>
          <h3>{school.timeline}</h3>
          <div class="job-description">{school.details}</div>
        </div>

        <h1 class="header">Training</h1>
        <div class="training-list">
          <div :for={{category, courses} <- @training} class="category-group">
            <h2>{Experience.label_category(category)}</h2>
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
end
