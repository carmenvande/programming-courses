require 'test_helper'

class AssignmentControllerTest < ActionDispatch::IntegrationTest
  test "should get recipe" do
    get assignment_recipe_url
    assert_response :success
  end

end
