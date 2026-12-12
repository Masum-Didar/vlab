require "test_helper"

class Admin::UsersControllerTest < ActionDispatch::IntegrationTest
  setup do
    @admin = users(:faculty_one) # Has administrator/faculty role
    sign_in @admin
    @student = users(:one)
  end

  test "should get index" do
    get admin_users_url
    assert_response :success
  end

  test "should get show" do
    get admin_user_url(@student)
    assert_response :success
  end

  test "should get new" do
    get new_admin_user_url
    assert_response :success
  end

  test "should create student user" do
    assert_difference("User.count") do
      post admin_users_url, params: { user: { first_name: "Jane", last_name: "Doe", email: "jane.doe@example.com", role: "student", password: "password123", password_confirmation: "password123" } }
    end
    assert_redirected_to admin_users_path
  end

  test "should get edit" do
    get edit_admin_user_url(@student)
    assert_response :success
  end

  test "should update user" do
    patch admin_user_url(@student), params: { user: { first_name: "UpdatedName" } }
    assert_redirected_to admin_users_path
    @student.reload
    assert_equal "UpdatedName", @student.first_name
  end

  test "should destroy user" do
    assert_difference("User.count", -1) do
      delete admin_user_url(@student)
    end
    assert_redirected_to admin_users_path
  end
end
