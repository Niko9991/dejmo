require "application_system_test_case"

class WplansTest < ApplicationSystemTestCase
  setup do
    @wplan = wplans(:one)
  end

  test "visiting the index" do
    visit wplans_url
    assert_selector "h1", text: "Wplans"
  end

  test "should create wplan" do
    visit wplans_url
    click_on "New wplan"

    fill_in "Goal one", with: @wplan.goal_one_id
    fill_in "Goal three", with: @wplan.goal_three_id
    fill_in "Goal two", with: @wplan.goal_two_id
    fill_in "Week number", with: @wplan.week_number
    fill_in "Year", with: @wplan.year
    click_on "Create Wplan"

    assert_text "Wplan was successfully created"
    click_on "Back"
  end

  test "should update Wplan" do
    visit wplan_url(@wplan)
    click_on "Edit this wplan", match: :first

    fill_in "Goal one", with: @wplan.goal_one_id
    fill_in "Goal three", with: @wplan.goal_three_id
    fill_in "Goal two", with: @wplan.goal_two_id
    fill_in "Week number", with: @wplan.week_number
    fill_in "Year", with: @wplan.year
    click_on "Update Wplan"

    assert_text "Wplan was successfully updated"
    click_on "Back"
  end

  test "should destroy Wplan" do
    visit wplan_url(@wplan)
    click_on "Destroy this wplan", match: :first

    assert_text "Wplan was successfully destroyed"
  end
end
