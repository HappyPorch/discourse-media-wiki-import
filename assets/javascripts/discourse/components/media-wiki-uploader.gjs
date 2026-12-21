import Component from "@glimmer/component";
import { tracked } from "@glimmer/tracking";
import { action } from "@ember/object";
import { service } from "@ember/service";
import { i18n } from "discourse-i18n";
import dIcon from "discourse/ui-kit/helpers/d-icon";
import { UppyUpload } from "discourse/lib/uppy/uppy-upload";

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
    
    const uppyUpload = new UppyUpload(this, {
      id: "media-wiki-import-upload",
      type: "mediawiki-export",
      uploadUrl: "/uploads.json",
      uploadDone: (upload) => {
        this.uploadedMediaWikiExportUrl = upload.url;
        this.uploadedMediaWikiExportId = upload.id;
        this.uploadedMediaWikiExportDisplayName = `${upload.original_filename} (${upload.human_filesize})`;

        this.args.done?.();
        this.uploading = false;
      },
      onProgressUploadsChanged: (inProgressUploads) => {
        this.uploadProgress = Math.round(inProgressUploads * 100);
      }
    });
  }

  <template>
    <span>
      <label
        class="btn"
        disabled={{this.uploading}}
        title={{i18n "media_wiki_import.uploader.title"}}
      >
        {{dIcon "upload"}}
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
