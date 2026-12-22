Feature: Search movies by title
  As a parent
  So that I can decide whether my child can watch a movie
  I want to search for a movie by its title and see its rating

  Background:
    Given a movie "Men In Black" rated "PG-13" released in 1997 is in the catalog
    And a movie "Alien" rated "R" released in 1979 is in the catalog

  Scenario: Happy path - the movie with that title is shown with its rating
    When I search movies by title "Alien"
    Then I should see "Alien"
    And I should not see "Men In Black"
    And I should see the rating "R"

  Scenario: Sad path - no movie has that title
    When I search movies by title "Frozen 99"
    Then I should see no movies
