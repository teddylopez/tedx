defmodule Tedx.ExperienceTest do
  use ExUnit.Case, async: true

  alias Tedx.Experience

  describe "years/1" do
    test "pulls the years out of a date range" do
      assert Experience.years("June 2018 – November 2020") == "2018 – 2020"
      assert Experience.years("May 2021 – Present") == "2021 – Present"
    end

    test "shows a single year when a range starts and ends in it" do
      assert Experience.years("February 2017 – September 2017") == "2017"
    end
  end

  test "every training group has a label and at least one course" do
    for {category, courses} <- Experience.training() do
      assert is_binary(Experience.label_category(category))
      assert courses != []
    end
  end
end
