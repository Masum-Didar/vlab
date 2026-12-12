class Admin::UsersController < Admin::BaseController
  before_action :set_user, only: [:show, :edit, :update, :destroy]

  def index
    @users = User.where(role: [:student, :faculty])
    if params[:role].present?
      @users = @users.where(role: params[:role])
    end
    @users = @users.order(created_at: :desc)
  end

  def show
  end

  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)
    @user.school = current_tenant if respond_to?(:current_tenant) && current_tenant
    @user.is_approved = true # Pre-approve since created by Admin

    if @user.save
      redirect_to admin_users_path, notice: "User '#{@user.full_name}' was successfully created as a #{@user.role}."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    # If password fields are blank, don't update them
    params_to_update = user_params
    if params_to_update[:password].blank?
      params_to_update.delete(:password)
      params_to_update.delete(:password_confirmation)
    end

    if @user.update(params_to_update)
      redirect_to admin_users_path, notice: "User information updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    name = @user.full_name
    @user.destroy
    redirect_to admin_users_path, alert: "User '#{name}' was deleted."
  end

  private

  def set_user
    @user = User.find(params[:id])
  end

  def user_params
    params.require(:user).permit(:first_name, :last_name, :email, :role, :password, :password_confirmation, :department_id)
  end
end
