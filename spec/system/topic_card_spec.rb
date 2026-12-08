# frozen_string_literal: true

RSpec.describe "Topic card actions", system: true do
  fab!(:moderator)
  fab!(:topic, :topic_with_op)

  let(:card) { find(".topic-list-item[data-topic-id='#{topic.id}']") }

  before do
    upload_theme
    sign_in(moderator)
    visit("/latest")
  end

  it "opens one new tab for a modified title click" do
    tab = window_opened_by { card.find("a.title").click(:control) }
    within_window(tab) { expect(page).to have_css("#topic-title", text: topic.title) }
    expect(page).to have_current_path("/latest")
  end

  it "opens Share from the keyboard" do
    card.find_button("Share").send_keys(:space)
    expect(page).to have_css(".share-topic-modal")
  end

  it "selects topics from the card or checkbox in bulk mode" do
    find("button.bulk-select").click
    card.find(".reply-count").click
    expect(card).to have_checked_field("bulk-select-#{topic.id}")
    expect(page).to have_button(class: "bulk-select-topics-dropdown-trigger")

    card.find("input.bulk-select").click
    expect(card).to have_unchecked_field("bulk-select-#{topic.id}")
  end
end
