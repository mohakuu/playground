require "test_helper"

class UsersControllerTest < ActionDispatch::IntegrationTest
  test "lists users" do
    user = users(:one)
    get users_url

    assert_response :success
    assert_select "li", text: "#{user.id},#{user.age},#{user.name}"
  end
end
