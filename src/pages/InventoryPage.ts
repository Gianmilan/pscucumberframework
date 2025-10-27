import {Page, Locator} from "@playwright/test";

export class InventoryPage {
    readonly page: Page;
    readonly inventorySideBurger: Locator;

    constructor(page: Page) {
        this.page = page;
        this.inventorySideBurger = page.locator('#react-burger-menu-btn');
    }
}