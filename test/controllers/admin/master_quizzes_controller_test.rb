require "test_helper"

class Admin::MasterQuizzesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @admin = users(:faculty_one)
    sign_in @admin
    @experiment = experiments(:one)
    @phase_step = phase_steps(:one)
    @master_quiz = @experiment.master_quizzes.create!(
      phase_step: @phase_step,
      question: "What is DNA?",
      correct_answer: "Deoxyribonucleic acid",
      options: ["Deoxyribonucleic acid", "Ribonucleic acid"],
      points: 10,
      question_type: "mcq",
      school: schools(:one)
    )
  end

  test "should get index" do
    get admin_experiment_master_quizzes_url(@experiment)
    assert_response :success
  end

  test "should get new" do
    get new_admin_experiment_master_quiz_url(@experiment)
    assert_response :success
  end

  test "should create master quiz" do
    assert_difference("MasterQuiz.count") do
      post admin_experiment_master_quizzes_url(@experiment), params: {
        master_quiz: {
          phase_step_id: @phase_step.id,
          question: "New question?",
          correct_answer: "Yes",
          points: 10,
          question_type: "mcq"
        },
        options_raw: "Yes, No"
      }
    end
    assert_redirected_to admin_experiment_master_quizzes_path(@experiment)
  end

  test "should get edit" do
    get edit_admin_experiment_master_quiz_url(@experiment, @master_quiz)
    assert_response :success
  end

  test "should update master quiz" do
    patch admin_experiment_master_quiz_url(@experiment, @master_quiz), params: {
      master_quiz: { question: "Updated question?" },
      options_raw: "Yes, No, Maybe"
    }
    assert_redirected_to admin_experiment_master_quizzes_path(@experiment)
    @master_quiz.reload
    assert_equal "Updated question?", @master_quiz.question
    assert_equal ["Yes", "No", "Maybe"], @master_quiz.options
  end

  test "should destroy master quiz" do
    assert_difference("MasterQuiz.count", -1) do
      delete admin_experiment_master_quiz_url(@experiment, @master_quiz)
    end
    assert_redirected_to admin_experiment_master_quizzes_path(@experiment)
  end
end
