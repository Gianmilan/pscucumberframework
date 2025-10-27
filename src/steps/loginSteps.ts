import {Given, When, Then} from '@cucumber/cucumber'
import {expect} from "@playwright/test";
import {CustomWorld} from "../support/world";
import {LoginPage} from "../pages/LoginPage";

/*class loginSteps {
//    constructor(world: CustomWorld) {
//        const loginPage = new LoginPage(world.page!);
//    }
}*/

Given('I am on the login page', async function (this: CustomWorld) {
    const loginPage = new LoginPage(this.page!);
    await loginPage.navigate();
})

When('I enter username {string} and password {string}', async function (this: CustomWorld, username: string, password: string) {
    const loginPage = new LoginPage(this.page!);
    await loginPage.usernameInput.fill(username);
    await loginPage.passwordInput.fill(password);
})

When('I click the login button', async function (this: CustomWorld) {
    const loginPage = new LoginPage(this.page!);
    await loginPage.loginButton.click();
})

Then('I should be redirected to the inventory', async function (this: CustomWorld) {
    await expect(this.page!).toHaveURL(/.*inventory/);
})

Then('I should see an error message {string}', async function (this: CustomWorld, expectedError: string) {
    const loginPage = new LoginPage(this.page!);
    const actualError = await loginPage.getErrorMessage();
    expect(actualError).toBe(expectedError);
})