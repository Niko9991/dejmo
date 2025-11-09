require "test_helper"

class WplansControllerTest < ActionDispatch::IntegrationTest
  setup do
    @wplan = wplans(:one)
  end

  test "should get index" do
    get wplans_url
    assert_response :success
  end

  test "should get new" do
    get new_wplan_url
    assert_response :success
  end

  test "should create wplan" do
    assert_difference("Wplan.count") do
      post wplans_url, params: { wplan: { goal_one_id: @wplan.goal_one_id, goal_three_id: @wplan.goal_three_id, goal_two_id: @wplan.goal_two_id, week_number: @wplan.week_number, year: @wplan.year } }
    end

    assert_redirected_to wplan_url(Wplan.last)
  end

  test "should show wplan" do
    get wplan_url(@wplan)
    assert_response :success
  end

  test "should get edit" do
    get edit_wplan_url(@wplan)
    assert_response :success
  end

  test "should update wplan" do
    patch wplan_url(@wplan), params: { wplan: { goal_one_id: @wplan.goal_one_id, goal_three_id: @wplan.goal_three_id, goal_two_id: @wplan.goal_two_id, week_number: @wplan.week_number, year: @wplan.year } }
    assert_redirected_to wplan_url(@wplan)
  end

  test "should destroy wplan" do
    assert_difference("Wplan.count", -1) do
      delete wplan_url(@wplan)
    end

    assert_redirected_to wplans_url
  end
end
