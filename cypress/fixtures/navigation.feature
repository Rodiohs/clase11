Feature: Navigation

    Scenario: Successful login
        Given I visit the login page
        When I type in username "Admin"
        When I type in password "admin123"
        When the user clicks the login button
        Then I should be redirected to the dashboard page

    Scenario: Navigate and filter by vacant
        Given I am on the dashboard page
        When I type in username "Admin"
        When I type in password "admin123"
        When the user clicks the login button
        Then I should be redirected to the dashboard page
        When I go to the "Recruitment" section
        When I select the second filter
        When I filter by "Vacancy"
        When I apply the filter
        When I open the first result details
        Then I should see a non empty email address

    Scenario: Invalid Credentials
        Given I am on the dashboard page
        When I go to the Maintenance page
        When I type in password "wrong_password"
        When I click on the confirm button
        Then I should see an error message "Invalid Credentials"

    Scenario: Check the assigned immigration records
        Given I am on the MyInfo page
        When I go to Immigration
        Then I should see the assigned immigration records

    Scenario: Change telephone work number
        Given I am on the dashboard page
        When I navigate to MyInfo
        When I click in Contact Details
        When I change the telephone work number to "123456789"
        When Then I should see the message "Successfully Updated"

    Scenario: Add Employee
        Given I visit the Pim page
        When the user clicks the add button
        When I type in first name "Juan"
        When I type in Middle name "Alberto"
        When I type in last name "Rodriguez"
        When I type in employee id "12345"
        When The user click on the save button
        Then I should see the employee list page url