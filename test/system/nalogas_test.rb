require "application_system_test_case"

class NalogasTest < ApplicationSystemTestCase
  setup do
    @naloga = nalogas(:one)
  end

  test "visiting the index" do
    visit nalogas_url
    assert_selector "h1", text: "Nalogas"
  end

  test "should create naloga" do
    visit nalogas_url
    click_on "New naloga"

    fill_in "Comment", with: @naloga.comment
    fill_in "Description", with: @naloga.description
    fill_in "Goal", with: @naloga.goal_id
    fill_in "Week", with: @naloga.week
    click_on "Create Naloga"

    assert_text "Naloga was successfully created"
    click_on "Back"
  end

  test "should update Naloga" do
    visit naloga_url(@naloga)
    click_on "Edit this naloga", match: :first

    fill_in "Comment", with: @naloga.comment
    fill_in "Description", with: @naloga.description
    fill_in "Goal", with: @naloga.goal_id
    fill_in "Week", with: @naloga.week
    click_on "Update Naloga"

    assert_text "Naloga was successfully updated"
    click_on "Back"
  end

  test "should destroy Naloga" do
    visit naloga_url(@naloga)
    click_on "Destroy this naloga", match: :first

    assert_text "Naloga was successfully destroyed"
  end
end
