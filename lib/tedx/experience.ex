defmodule Tedx.Experience do
  def jobs do
    [
      %{
        title: "Software Developer, Baseball Systems — Baseball Operations",
        company: "Tampa Bay Rays",
        timeline: "May 2021 – Present",
        details:
          "Design and develop web applications in support of the Tampa Bay Rays Major League Baseball team."
      },
      %{
        title: "Developer, Baseball Research & Development",
        company: "Washington Nationals Baseball Club",
        timeline: "June 2018 – November 2020",
        details:
          "Designed and built web applications for the Baseball R&D department, including a private internal site for player analysis, the MLB draft, scouting reports, trade inquiries, and game video and data. Built with Ruby on Rails, JavaScript, and PostgreSQL."
      },
      %{
        title: "Web Developer",
        company: "Advisory Board Company",
        timeline: "June 2014 – June 2018",
        details:
          "Built and deployed features for the website of a global research, technology, and consulting firm specializing in health care and higher education, including interactive JavaScript tools. Administered Sitecore and ran its advanced training for web editors, coordinated deployments with internal and external teams, and owned QA, testing plans, and time-sensitive fixes."
      },
      %{
        title: "International Affairs Associate",
        company: "Abt Associates",
        timeline: "March 2013 – May 2014",
        details:
          "Data analyst at one of the world's largest government and business research and consulting firms. Managed program budgets and project data, and was a main point of contact for two of Abt's largest international conferences, from travel logistics to day-of technical support."
      },
      %{
        title: "External Affairs Intern",
        company: "In-Q-Tel",
        timeline: "October 2012 – March 2013",
        details:
          "Intern at the government-sponsored venture capital firm that develops technology for US defense and intelligence agencies. Produced presentations, reports, newsletters, and event materials for In-Q-Tel and its portfolio companies, helped plan its annual conference, and maintained the company website and SharePoint portal. Background-investigated for handling confidential materials."
      }
    ]
  end

  def education do
    [
      %{
        school: "Bloc",
        about: "Web Development Online Bootcamp",
        timeline: "February 2017 – September 2017",
        details:
          "Immersive full stack web development course. Built projects with Ruby on Rails, Angular, and React, including website analytics, APIs, and databases."
      },
      %{
        school: "Pennsylvania State University",
        about: "B.A. College of Communications, Minor in Business",
        timeline: "August 2009 – May 2012",
        details: ""
      }
    ]
  end

  @doc """
  The years of a timeline like `"June 2018 – November 2020"`, for the left
  column of the résumé: `"2018 – 2020"`, `"2021 – Present"`, or `"2017"`
  when it starts and ends in the same year.
  """
  def years(timeline) do
    case Regex.scan(~r/\d{4}|Present/, timeline) |> List.flatten() do
      [same, same] -> same
      [from, to] -> "#{from} – #{to}"
      [only] -> only
      _ -> timeline
    end
  end
end
