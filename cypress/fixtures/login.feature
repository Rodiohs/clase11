Feature: Login

    Scenario: Username is required
        Given I visit the login page
        When the user clicks the login button
        Then I should see the username error message "Required"

    Scenario: Password is required
        Given I visit the login page
        When I type in username "Admin"
        When the user clicks the login button
        Then I should see the password error message "Required"

    Scenario: Invalid credentials
        Given I visit the login page
        When I type in username "Admin"
        When I type in password "wrongpassword"
        When the user clicks the login button
        Then I should see the general error message "Invalid credentials"

    Scenario: Successful login
        Given I visit the login page
        When I type in username "Admin"
        When I type in password "admin123"
        When the user clicks the login button
        Then I should be redirected to the dashboard page

    Scenario Outline: Validate login with different username and password combinations
        Given I visit the login page
        When I type in username "<username>"
        When I type in password "<password>"
        When the user clicks the login button
        Then I should see the general error message "<error_message>"

        Examples:
            | username | password      | error_message       |
            | Admin    | wrongpassword | Invalid credentials |
            | Admin    | password123   | Invalid credentials |