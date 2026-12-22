import { hash } from "@ember/helper";
import { on } from "@ember/modifier";
import CategoryChooser from "discourse/select-kit/components/category-chooser";
import DBreadcrumbsItem from "discourse/ui-kit/d-breadcrumbs-item";
import DButton from "discourse/ui-kit/d-button";
import { i18n } from "discourse-i18n";
import MediaWikiUploader from "discourse/plugins/discourse-media-wiki-import/discourse/components/media-wiki-uploader";

export default <template>
  <DBreadcrumbsItem
    @label={{i18n "media_wiki_import.import.nav_label"}}
    @path="/admin/plugins/discourse-media-wiki-import/import"
  />

  <form class="media-wiki-import" {{on "submit" @controller.dummy}}>
    <div>
      <label for="file">
        {{i18n "media_wiki_import.import.file_label"}}
      </label>
      <MediaWikiUploader
        @id="file"
        @done={{@controller.uploadComplete}}
      />
      {{#if @controller.errorMessageExportFile}}
        <p class="error-description">{{@controller.errorMessageExportFile}}</p>
      {{/if}}
    </div>

    <br />

    <div>
      <label>
        {{i18n "media_wiki_import.import.category_label"}}
      </label>
      <CategoryChooser
        @value={{@controller.categoryId}}
        @onChange={{@controller.setCategoryId}}
        @options={{hash
          none="category.none"
          allowSubCategories=true
          allowUncategorized=false
        }}
      />
      {{#if @controller.errorMessageCategory}}
        <p class="error-description">{{@controller.errorMessageCategory}}</p>
      {{/if}}
    </div>

    <br />

    <div>
      <DButton
        class="btn-primary"
        @action={{@controller.import}}
        @type="submit"
        @disabled={{@controller.importing}}
        @label="media_wiki_import.import.submit_label"
      />
      {{#if @controller.successMessage}}
        <p class="success-description">{{@controller.successMessage}}</p>
      {{/if}}
      {{#if @controller.importing}}
        <p class="progress-description">
          {{i18n "media_wiki_import.import.importing_label"}}
        </p>
      {{/if}}
    </div>
  </form>
</template>
