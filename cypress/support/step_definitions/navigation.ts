import { When, Then, Given, Before, After } from "@badeball/cypress-cucumber-preprocessor";

Given('I visit the login page', () => {
    cy.visit('https://opensource-demo.orangehrmlive.com/web/index.php/auth/login');
});

When('I type in username {string}', (username: string) => {
    cy.get('input[name="username"]').type(username);
});

When('I type in password {string}', (password: string) => {
    cy.get('input[name="password"]').type(password);
});

When('the user clicks the login button', () => {
    cy.get('button[type="submit"]').click();
});

Then('I should be redirected to the dashboard page', () => {
    cy.url().should('eq', 'https://opensource-demo.orangehrmlive.com/web/index.php/dashboard/index');
});

Given('I am on the dashboard page', () => {
    cy.visit('https://opensource-demo.orangehrmlive.com/web/index.php/dashboard/index');
});

When('I go to the "Recruitment" section', () => {
    cy.get('a[href="/web/index.php/recruitment/viewRecruitmentModule"]').click();
});

When('I select the second filter', () => {
    cy.get('div.oxd-select-text').eq(1).click();
});

When('I filter by "Vacancy"', () => {
    cy.get('div.oxd-select-dropdown').find('span').contains('Senior Support Specialist').click();
});

When('I apply the filter', () => {
    cy.get('button[type="submit"]').click();
});

When('I open the first result details', () => {
    cy.get('div.oxd-table-card').first().click();
});

Then('I should see a non empty email address', () => {
    cy.get('div.oxd-table-card').first().find('div.oxd-table-cell:nth-child(3)').invoke('text').should('not.be.empty');
});