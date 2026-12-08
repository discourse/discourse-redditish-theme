import Component from "@glimmer/component";
import { action } from "@ember/object";
import { service } from "@ember/service";
import CreateTopicButton from "discourse/components/create-topic-button";
import avatar from "discourse/helpers/avatar";

export default class FakeInputCreate extends Component {
  @service composer;
  @service currentUser;
  @service routeContext;

  @action
  createTopic() {
    const editor = document.querySelector(".d-editor-input");

    if (editor) {
      editor.focus();
      return;
    }

    this.composer.openNewTopic({
      category: this.routeContext.category,
      tags: this.routeContext.tag?.name,
    });
  }

  <template>
    {{#if this.currentUser.can_create_topic}}
      <div class="custom-post-bar">
        <div class="custom-post-bar-contents">
          <a href="/u/{{this.currentUser.username}}">
            {{avatar this.currentUser imageSize="medium"}}
          </a>
          <CreateTopicButton
            @action={{this.createTopic}}
            @btnClass="custom-post-bar-input"
            @btnId="custom-post-bar-create-topic"
            @canCreateTopic={{this.currentUser.can_create_topic}}
            @label={{themePrefix "post_input_placeholder"}}
            @showDrafts={{this.currentUser.draft_count}}
          />
        </div>
      </div>
    {{/if}}
  </template>
}
