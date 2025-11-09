class GoalsController < ApplicationController
  before_action :set_goal, only: %i[ show edit update destroy add_to_wplan ]
  # Only load @wplan when needed; don't call it for every action
  before_action :set_wplan, only: %i[show add_to_wplan]

  # GET /goals or /goals.json
  def index
   if params[:status] == "archived"
     @goals = Goal.where(status: "archived")
   else
     @goals = Goal.where(status: "active")
   end
  end


  # GET /goals/1 or /goals/1.json
  def show
  end

  def archived
    @goals = Goal.all
  end


  # GET /goals/new
  def new
    @goal = Goal.new
  end

  # GET /goals/1/edit
  def edit
  end

  # POST /goals or /goals.json
  def create
    @goal = Goal.new(goal_params)

    respond_to do |format|
      if @goal.save
        format.html { redirect_to @goal, notice: "Goal was successfully created." }
        format.json { render :show, status: :created, location: @goal }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @goal.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /goals/1 or /goals/1.json
  def update
    respond_to do |format|
      if @goal.update(goal_params)
        format.html { redirect_to @goal, notice: "Goal was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @goal }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @goal.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /goals/1 or /goals/1.json
  def destroy
    @goal.destroy!

    respond_to do |format|
      format.html { redirect_to goals_path, notice: "Goal was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  def add_to_wplan
    # now @goal is already set by :set_goal
    # optionally, use @wplan if you loaded it
    wplan = @wplan || Wplan.find_or_create_by(year: Date.today.cwyear, week_number: Date.today.cweek)

    if wplan.goals.include?(@goal)
      redirect_to @goal, alert: "Goal already in this week's plan." and return
    end

    if wplan.goal_one.nil?
      wplan.update(goal_one: @goal)
    elsif wplan.goal_two.nil?
      wplan.update(goal_two: @goal)
    elsif wplan.goal_three.nil?
      wplan.update(goal_three: @goal)
    else
      replaced_goal = wplan.goal_one
      wplan.update(goal_one: @goal)
      redirect_to @goal, notice: "Replaced '#{replaced_goal.name}' with '#{@goal.name}'." and return
    end

    redirect_to @goal, notice: "Goal added to this week's plan!"
  end


  private
    # Use callbacks to share common setup or constraints between actions.
    def set_goal
      if params[:status].present?
        @goal = Goal.find_by(id: params[:id], status: params[:status])
      else
        @goal = Goal.find(params[:id])
      end
      rescue ActiveRecord::RecordNotFound
      redirect_to goals_path, alert: "Goal not found."
    end


    # Only allow a list of trusted parameters through.
    def goal_params
      params.expect(goal: [ :name, :description, :status ])
    end

    def set_wplan
     @wplan = Wplan.find_or_create_by(year: Date.today.cwyear, week_number: Date.today.cweek)
    end
end
