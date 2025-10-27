import {Before, After, BeforeAll, AfterAll, Status} from "@cucumber/cucumber";
import {CustomWorld} from "./world";

Before(async function (this: CustomWorld) {
    await this.init();
});

After(async function (this: CustomWorld, {result, pickle}) {
    if (result?.status === Status.FAILED) {
        const screenshot = await this.page?.screenshot({
            path: `screenshots/${pickle.name}-${Date.now()}.png`,
        });

        if (screenshot) {
            this.attach(screenshot, 'image/png');
        }
    }

    await this.cleanup();
});