class Admin::MasterQuizzesController < Admin::BaseController
  before_action :set_experiment
  before_action :set_master_quiz, only: [:show, :edit, :update, :destroy]

  def index
    @master_quizzes = @experiment.master_quizzes.order(:phase_step_id, :created_at)
  end

  def show
  end

  def new
    @master_quiz = @experiment.master_quizzes.build
    @phase_steps = @experiment.experiment_phases.includes(:phase_steps).flat_map(&:phase_steps)
  end

  def create
    @master_quiz = @experiment.master_quizzes.build(master_quiz_params)
    @master_quiz.school = current_tenant if respond_to?(:current_tenant) && current_tenant

    # Parse options JSON array from comma separated string or multiple inputs
    @master_quiz.options = parse_options(params[:options_raw])

    if @master_quiz.save
      redirect_to admin_experiment_master_quizzes_path(@experiment), notice: "Quiz question created successfully!"
    else
      @phase_steps = @experiment.experiment_phases.includes(:phase_steps).flat_map(&:phase_steps)
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @phase_steps = @experiment.experiment_phases.includes(:phase_steps).flat_map(&:phase_steps)
    @options_raw = @master_quiz.options.join(", ")
  end

  def update
    @master_quiz.options = parse_options(params[:options_raw])

    if @master_quiz.update(master_quiz_params)
      redirect_to admin_experiment_master_quizzes_path(@experiment), notice: "Quiz question updated!"
    else
      @phase_steps = @experiment.experiment_phases.includes(:phase_steps).flat_map(&:phase_steps)
      @options_raw = @master_quiz.options.join(", ")
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @master_quiz.destroy
    redirect_to admin_experiment_master_quizzes_path(@experiment), alert: "Quiz question removed."
  end

  private

  def set_experiment
    @experiment = Experiment.find(params[:experiment_id])
  end

  def set_master_quiz
    @master_quiz = @experiment.master_quizzes.find(params[:id])
  end

  def master_quiz_params
    params.require(:master_quiz).permit(:phase_step_id, :question, :correct_answer, :points, :question_type)
  end

  def parse_options(options_string)
    return [] if options_string.blank?
    options_string.split(",").map(&:strip).reject(&:blank?)
  end
end
