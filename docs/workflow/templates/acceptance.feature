# Example for a LifeOS inbox. Replace with the approved behavior for the change.
Feature: Save a reviewed inbox item

  @S01
  Scenario: Confirm a suggested task
    Given I have entered "Book a bike tune-up"
    When I review and save the suggested task
    Then "Book a bike tune-up" appears in my task inbox

  @S02
  Scenario: Retry after a save fails
    Given I have reviewed a suggested task titled "Book a bike tune-up"
    And the next save attempt will fail
    When I try to save the task
    Then I see that the task could not be saved
    And the draft remains available to retry
    When I retry and saving succeeds
    Then exactly one "Book a bike tune-up" task appears in my inbox
