import { withPluginApi } from "discourse/lib/plugin-api";

const PLUGIN_ID = "discourse-media-wiki-import";

export default {
  name: "media-wiki-import-admin-plugin-configuration-nav",

  initialize(container) {
    const currentUser = container.lookup("service:current-user");
    if (!currentUser?.admin) {
      return;
    }

    withPluginApi((api) => {
      api.setAdminPluginIcon(PLUGIN_ID, "file-arrow-up");
      api.addAdminPluginConfigurationNav(PLUGIN_ID, [
        {
          label: "media_wiki_import.import.nav_label",
          route: "adminPlugins.show.media-wiki-import",
        },
      ]);
    });
  },
};
