import RouteTemplate from "ember-route-template";
import { tracked } from "@glimmer/tracking";
import { action } from "@ember/object";
import { ajax } from "discourse/lib/ajax";
import { popupAjaxError } from "discourse/lib/ajax-error";
import { i18n } from "discourse-i18n";
import DButton from "discourse/components/d-button";
import CategoryChooser from "discourse/select-kit/components/category-chooser";
import MediaWikiUploader from "../../components/media-wiki-uploader";

class MediaWikiImportController {
  @tracked uploadedMediaWikiExportUrl = null;
  @tracked uploadedMediaWikiExportId = null;
  @tracked categoryId = null;
  @tracked errorMessageExportFile = null;
  @tracked errorMessageCategory = null;
  @tracked successMessage = null;
  @tracked importing = false;

  constructor() {
    this.importRunning();
  }

  importRunning(isImporting) {
    ajax("/media-wiki-import/import-running", { type: "GET" })
      .then((result) => {
        this.importing = result;

        if (result) {
          setTimeout(() => this.importRunning(), 10000);
        } else if (isImporting) {
          this.successMessage = "Import finished";
        }
      })
      .catch(popupAjaxError);
  }

  @action
  setCategoryId(value) {
    this.categoryId = value;
  }

  @action
  uploadComplete(result) {
    this.uploadedMediaWikiExportUrl = result.url;
    this.uploadedMediaWikiExportId = result.id;
  }

  @action
  import() {
    this.errorMessageExportFile = null;
    this.errorMessageCategory = null;
    this.successMessage = null;

    if (!this.uploadedMediaWikiExportUrl) {
      this.errorMessageExportFile = i18n(
        "media_wiki_import.import.error_missing_export_file"
      );
      return;
    }

    if (!this.categoryId) {
      this.errorMessageCategory = i18n(
        "media_wiki_import.import.error_missing_category"
      );
      return;
    }

    this.importing = true;

    ajax("/media-wiki-import/import", {
      type: "POST",
      data: {
        uploadedMediaWikiExportUrl: this.uploadedMediaWikiExportUrl,
        categoryId: this.categoryId,
      },
    })
      .then((result) => {
        this.successMessage = result;
        setTimeout(() => this.importRunning(this.importing), 5000);
      })
      .catch(popupAjaxError);
  }

  @action
  dummy(event) {
    event.preventDefault();
  }

  get parentCategories() {
    // return the list of parent categories
  }
}

export default RouteTemplate(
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
  </template>,
  () => new MediaWikiImportController()
);
