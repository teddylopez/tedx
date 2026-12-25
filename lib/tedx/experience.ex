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

  @doc "Courses, grouped for the Training list on the home page."
  def training do
    [
      elixir: [
        %{
          link:
            "https://www.udemy.com/course/the-complete-elixir-and-phoenix-bootcamp-and-tutorial/",
          title: "The Complete Elixir and Phoenix Bootcamp"
        },
        %{
          link: "https://pragmaticstudio.com/courses/elixir",
          title: "Elixir & OTP"
        },
        %{
          link: "https://pragmaticstudio.com/courses/phoenix-liveview",
          title: "Phoenix LiveView"
        },
        %{
          link: "https://thinkingelixir.com/available-courses/",
          title: "Pattern Matching"
        },
        %{
          link: "https://thinkingelixir.com/available-courses/",
          title: "Code Flow"
        },
        %{
          link: "https://codestool.coding-gnome.com/courses/elixir-for-programmers-2",
          title: "Elixir for Programmers, Second Edition"
        },
        %{
          link: "https://pragprog.com/titles/wmecto/programming-ecto/",
          title: "Programming Ecto"
        }
      ],
      ruby_on_rails: [
        %{
          link: "https://www.udemy.com/comprehensive-ruby-programming-tutorial/",
          title: "Comprehensive Ruby Programming"
        },
        %{
          link: "https://www.udemy.com/professional-rails-5-development-course/",
          title: "Dissecting Ruby on Rails 5: Become a Professional Developer"
        },
        %{
          link: "https://www.udemy.com/professional-ruby-on-rails-coding-course/",
          title: "Professional Rails Code Along"
        },
        %{
          link: "https://www.udemy.com/course/ruby-metaprogramming/",
          title: "Ruby Metaprogramming - Complete Course"
        }
      ],
      javascript: [
        %{
          link: "https://www.udemy.com/jquery-course",
          title: "The Complete jQuery Course: Beginner to Professional"
        },
        %{
          link: "https://codewithmosh.com/p/the-complete-node-js-course",
          title: "The Complete Node.js Course"
        },
        %{
          link: "https://www.udemy.com/react-2nd-edition/",
          title: "The Complete React Web Developer Course (with Redux)"
        },
        %{
          link: "https://codewithmosh.com/p/mastering-react",
          title: "Mastering React"
        },
        %{
          link: "https://www.udemy.com/understand-javascript/",
          title: "JavaScript: Understanding the Weird Parts"
        },
        %{
          link: "https://codewithmosh.com/p/ultimate-redux",
          title: "The Ultimate Redux Course"
        }
      ],
      other: [
        %{
          link: "https://www.udemy.com/ios11-app-development-bootcamp/",
          title: "iOS 11 & Swift 4: The Complete iOS App Development Bootcamp"
        },
        %{
          link: "https://www.udemy.com/course/100-days-of-code/",
          title: "100 Days of Code - The Complete Python Pro Bootcamp for 2021"
        },
        %{
          link: "https://codewithmosh.com/p/complete-sql-mastery",
          title: "Complete SQL Mastery"
        }
      ]
    ]
  end

  def label_category(:elixir), do: "Elixir & Phoenix"
  def label_category(:ruby_on_rails), do: "Ruby on Rails"
  def label_category(:javascript), do: "JavaScript"
  def label_category(:other), do: "Other"
end
