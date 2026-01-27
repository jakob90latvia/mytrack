require "test_helper"

class TimersControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get timers_index_url
    assert_response :success
  end

  test "should get start" do
    get timers_start_url
    assert_response :success
  end

  test "should get stop" do
    get timers_stop_url
    assert_response :success
  end

  test "should get switch" do
    get timers_switch_url
    assert_response :success
  end
end
