# frozen_string_literal: true

RSpec.describe "Creating a topic from the custom post bar", system: true do
  let!(:theme) { upload_theme }
  let(:composer) { PageObjects::Components::Composer.new }

  # without refreshing auto groups the user isn't in trust_level_0, so
  # can_create_topic? is false and the post bar renders nothing
  fab!(:user) { Fabricate(:user, refresh_auto_groups: true) }

  before { sign_in(user) }

  it "opens the composer when the post bar is clicked" do
    visit("/latest")

    find(".custom-post-bar-input").click

    expect(composer).to be_opened
  end

  it "shows saved drafts beside the create button" do
    topic = Fabricate(:topic_with_op)
    Draft.set(user, "topic_#{topic.id}", 0, { reply: "A saved reply" }.to_json)
    visit("/latest")

    find(".custom-post-bar .topic-drafts-menu-trigger").click
    expect(page).to have_css(".topic-drafts-item", text: topic.title)
  end

  it "opens the composer from the native button on mobile", mobile: true do
    SiteSetting.mobile_footer_navigation = false
    visit("/latest")

    find_button("New Topic", id: "create-topic").click
    expect(composer).to be_opened
  end
end
