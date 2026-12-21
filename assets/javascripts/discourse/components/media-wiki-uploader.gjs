import Component from "@glimmer/component";
import { tracked } from "@glimmer/tracking";
import { action } from "@ember/object";
import { inject as service } from "@ember/service";
import { i18n } from "discourse-i18n";
import DIcon from "discourse/components/d-icon";
import Uppy from "@uppy/core";
import { uploadOnce } from "discourse/lib/uppy/uppy-upload";

export default class MediaWikiUploader extends Component {
  @service siteSettings;

  @tracked uploading = false;
  @tracked uploadProgress = 0;
  @tracked uploadedMediaWikiExportUrl = null;
  @tracked uploadedMediaWikiExportId = null;
  @tracked uploadedMediaWikiExportDisplayName = null;

  get data() {
    return { user_id: this.args.userId };
  }

  validateUploadedFilesOptions() {
    return { skipValidation: true };
  }

  @action
  async onFileSelected(event) {
    const file = event.target.files?.[0];
    if (!file) {
      return;
    }

    this.uploading = true;
    this.uploadProgress = 0;

    try {
      const upload = await uploadOnce(file, {
        type: "mediawiki-export",
        url: "/uploads.json",
        data: this.data,
        onProgress: (progress) => {
          this.uploadProgress = Math.round(progress * 100);
        },
      });

      this.uploadedMediaWikiExportUrl = upload.url;
      this.uploadedMediaWikiExportId = upload.id;
      this.uploadedMediaWikiExportDisplayName = `${upload.original_filename} (${upload.human_filesize})`;

      this.args.done?.();
    } finally {
      this.uploading = false;
    }
  }

  <template>
    <span>
      <label
        class="btn"
        disabled={{this.uploading}}
        title={{i18n "media_wiki_import.uploader.title"}}
      >
        <DIcon @icon="upload" />
        {{#if this.uploading}}
          {{i18n "uploading"}} {{this.uploadProgress}}%
        {{else}}
          {{i18n "upload"}}
        {{/if}}
        <input
          id={{@id}}
          class="hidden-upload-field"
          disabled={{this.uploading}}
          type="file"
          accept=".xml"
          {{on "change" this.onFileSelected}}
        />
      </label>

      {{this.uploadedMediaWikiExportDisplayName}}
    </span>
  </template>
}
