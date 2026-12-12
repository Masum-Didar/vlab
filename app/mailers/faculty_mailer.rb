class FacultyMailer < ApplicationMailer
  default from: 'no-reply@vlab.com'

  def approved_email(faculty)
    @faculty = faculty
    @school = faculty.school
    mail(to: @faculty.email, subject: "Your Faculty Account at #{@school&.name || 'VLab'} is Approved")
  end

  def rejected_email(email, school_name)
    @school_name = school_name
    mail(to: email, subject: "Registration Update for #{@school_name || 'VLab'}")
  end
end
