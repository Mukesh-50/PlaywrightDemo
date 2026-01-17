Feature: Amazon Login Page

  As a user
  I want to log in to my Amazon account
  So that I can access my account features

  Background:
    Given I am on the Amazon homepage

  Scenario: Successful login with valid credentials
    When I click on the "Sign in" button
    And I enter a valid email address or phone number
    And I click on the "Continue" button
    And I enter a valid password
    And I click on the "Sign in" button
    Then I should be logged in to my Amazon account
    And I should see my account dashboard

  Scenario: Unsuccessful login with invalid email
    When I click on the "Sign in" button
    And I enter an invalid email address
    And I click on the "Continue" button
    Then I should see an error message "We cannot find an account with that email address"

  Scenario: Unsuccessful login with invalid password
    When I click on the "Sign in" button
    And I enter a valid email address
    And I click on the "Continue" button
    And I enter an invalid password
    And I click on the "Sign in" button
    Then I should see an error message "Your password is incorrect"

  Scenario: Login with new password after password reset
    Given I have requested a password reset
    And I have received the reset email
    When I click on the password reset link in the email
    And I enter a new password
    And I confirm the new password
    And I click on the "Reset Password" button
    Then I should be able to log in with the new password

  Scenario: Login using "Keep me signed in" option
    When I click on the "Sign in" button
    And I enter valid credentials
    And I check the "Keep me signed in" checkbox
    And I click on the "Sign in" button
    Then I should remain logged in for an extended period

  Scenario: Login from mobile device
    Given I am accessing Amazon from a mobile device
    When I navigate to the Amazon mobile site
    And I click on the mobile sign in option
    And I enter valid credentials
    Then I should be logged in successfully on mobile