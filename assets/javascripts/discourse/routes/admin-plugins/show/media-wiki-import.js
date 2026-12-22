import DiscourseRoute from "discourse/routes/discourse";
import { i18n } from "discourse-i18n";

export default class AdminPluginsShowMediaWikiImportRoute extends DiscourseRoute {
  setupController(controller) {
    super.setupController(...arguments);
    controller.importRunning();
  }

  titleToken() {
    return i18n("media_wiki_import.import.nav_label");
  }
}
