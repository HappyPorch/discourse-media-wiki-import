import RouteTemplate from "ember-route-template";
import { i18n } from "discourse-i18n";
import DButton from "discourse/components/d-button";
import CategoryChooser from "discourse/select-kit/components/category-chooser";
import MediaWikiUploader from "../../components/media-wiki-uploader";

export default RouteTemplate(
  <template>
    <form class="media-wiki-import" {{on "submit" @controller.dummy}}>
      <div>
        <label for="file">
          {{i18n "media_wiki_import.import.file_label"}}
        </label>
        <MediaWikiUploader
          @id="file"
          @uploadedMediaWikiExportUrl={{@controller.uploadedMediaWikiExportUrl}}
          @uploadedMediaWikiExportId={{@controller.uploadedMediaWikiExportId}}
          @done={{@controller.uploadComplete}}
        />
        {{#if @controller.errorMessageExportFile}}
          <p class="error-description">{{@controller.errorMessageExportFile}}</p>
        {{/if}}
      </div>

      <br />

      <div>
        <label for="category">
          {{i18n "media_wiki_import.import.category_label"}}
        </label>
        <CategoryChooser
          @id="category"
          @rootNone={{true}}
          @value={{@controller.categoryId}}
          @categories={{@controller.parentCategories}}
          @allowSubCategories={{true}}
          @allowUncategorized={{false}}
          @onChange={{@controller.setCategoryId}}
        />
        {{#if @controller.errorMessageCategory}}
          <p class="error-description">{{@controller.errorMessageCategory}}</p>
        {{/if}}
      </div>

      <br />

      <div>
        <DButton
          @class="btn-primary"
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
  </template>,
);
