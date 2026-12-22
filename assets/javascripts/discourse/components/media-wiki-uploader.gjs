import Component from "@glimmer/component";
import { tracked } from "@glimmer/tracking";
import didInsert from "@ember/render-modifiers/modifiers/did-insert";
import UppyUpload from "discourse/lib/uppy/uppy-upload";
import dIcon from "discourse/ui-kit/helpers/d-icon";
import { i18n } from "discourse-i18n";

export default class MediaWikiUploader extends Component {
  @tracked uploadedDisplayName = null;

  uppyUpload = new UppyUpload(this, {
    id: "media-wiki-import-upload",
    type: "mediawiki-export",
    validateUploadedFilesOptions: { skipValidation: true },
    uploadDone: (upload) => {
      this.uploadedDisplayName = `${upload.original_filename} (${upload.human_filesize})`;
      this.args.done?.(upload);
    },
  });

  <template>
    <span>
      <label
        class="btn"
        disabled={{this.uppyUpload.uploading}}
        title={{i18n "media_wiki_import.uploader.title"}}
      >
        {{dIcon "upload"}}
        {{#if this.uppyUpload.uploading}}
          {{i18n "uploading"}}
          {{this.uppyUpload.uploadProgress}}%
        {{else}}
          {{i18n "upload"}}
        {{/if}}
        <input
          {{didInsert this.uppyUpload.setup}}
          id={{@id}}
          class="hidden-upload-field"
          disabled={{this.uppyUpload.uploading}}
          type="file"
          accept=".xml"
        />
      </label>

      {{this.uploadedDisplayName}}
    </span>
  </template>
}
