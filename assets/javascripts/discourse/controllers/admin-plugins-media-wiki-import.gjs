import { tracked } from "@glimmer/tracking";
import Controller from "@ember/controller";
import { action } from "@ember/object";
import { ajax } from "discourse/lib/ajax";
import { popupAjaxError } from "discourse/lib/ajax-error";
import { i18n } from "discourse-i18n";

export default class MediaWikiImportController extends Controller {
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
