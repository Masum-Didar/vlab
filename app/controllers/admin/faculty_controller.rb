class Admin::FacultyController < Admin::BaseController
  def index
    @faculty = User.where(role: :faculty).order(created_at: :desc)
  end

  def approve
    @faculty = User.where(role: :faculty).find(params[:id])
    if @faculty.update(is_approved: true)
      FacultyMailer.approved_email(@faculty).deliver_later
      notice_msg = "#{@faculty.full_name} approved and notified."
    else
      notice_msg = "Failed to approve #{@faculty.full_name}."
    end
    redirect_to admin_faculty_index_path, notice: notice_msg
  end

  def reject
    @faculty = User.where(role: :faculty).find(params[:id])
    email = @faculty.email
    school_name = @faculty.school&.name
    @faculty.destroy
    FacultyMailer.rejected_email(email, school_name).deliver_later
    redirect_to admin_faculty_index_path, notice: "#{email} rejected and removed."
  end
end
