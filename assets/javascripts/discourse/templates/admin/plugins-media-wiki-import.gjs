import Component from "@glimmer/component";
import { tracked } from "@glimmer/tracking";
import { action } from "@ember/object";
import { i18n } from "discourse-i18n";
import DButton from "discourse/ui-kit/d-button";
import CategoryChooser from "discourse/select-kit/components/category-chooser";
import MediaWikiUploader from "../../components/media-wiki-uploader";

export default class MediaWikiImport extends Component {
  @tracked uploadedMediaWikiExportUrl = null;
  @tracked uploadedMediaWikiExportId = null;
  @tracked categoryId = null;
  @tracked errorMessageExportFile = null;
  @tracked errorMessageCategory = null;
  @tracked successMessage = null;
  @tracked importing = false;

  @action
  dummy(event) {
    event.preventDefault();
  }

  @action
  uploadComplete(result) {
    // your upload-complete logic here
  }

  @action
  setCategoryId(value) {
    this.categoryId = value;
  }

  @action
  import() {
    // your import logic here
  }

  get parentCategories() {
    // return the list of parent categories
  }

  <template>
    <form class="media-wiki-import" {{on "submit" this.dummy}}>
      <div>
        <label for="file">
          {{i18n "media_wiki_import.import.file_label"}}
        </label>
        <MediaWikiUploader
          @id="file"
          @uploadedMediaWikiExportUrl={{this.uploadedMediaWikiExportUrl}}
          @uploadedMediaWikiExportId={{this.uploadedMediaWikiExportId}}
          @done={{this.uploadComplete}}
        />

        {{#if this.errorMessageExportFile}}
          <p class="error-description">{{this.errorMessageExportFile}}</p>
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
          @value={{this.categoryId}}
          @categories={{this.parentCategories}}
          @allowSubCategories={{true}}
          @allowUncategorized={{false}}
          @onChange={{this.setCategoryId}}
        />

        {{#if this.errorMessageCategory}}
          <p class="error-description">{{this.errorMessageCategory}}</p>
        {{/if}}
      </div>

      <br />

      <div>
        <DButton
          @class="btn-primary"
          @action={{this.import}}
          @type="submit"
          @disabled={{this.importing}}
          @label="media_wiki_import.import.submit_label"
        />

        {{#if this.successMessage}}
          <p class="success-description">{{this.successMessage}}</p>
        {{/if}}

        {{#if this.importing}}
          <p class="progress-description">
            {{i18n "media_wiki_import.import.importing_label"}}
          </p>
        {{/if}}
      </div>
    </form>
  </template>
}