class WplansController < ApplicationController
  before_action :set_wplan, only: %i[ show edit update destroy ]

  # GET /wplans or /wplans.json
  def index
    @wplans = Wplan.all
  end

  # GET /wplans/1 or /wplans/1.json
  def show
  @week_number = params[:week].to_i if params[:week].present?
  @wplan = Wplan.find_by(week_number: @week_number)

  unless @wplan
    flash.now[:notice] = "No plan found for week #{@week_number}"
  end
  end



  # GET /wplans/new
  def new
    @wplan = Wplan.new
  end

  # GET /wplans/1/edit
  def edit
  end

  # POST /wplans or /wplans.json
  def create
    @wplan = Wplan.new(wplan_params)

    respond_to do |format|
      if @wplan.save
        format.html { redirect_to @wplan, notice: "Wplan was successfully created." }
        format.json { render :show, status: :created, location: @wplan }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @wplan.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /wplans/1 or /wplans/1.json
  def update
    respond_to do |format|
      if @wplan.update(wplan_params)
        format.html { redirect_to @wplan, notice: "Wplan was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @wplan }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @wplan.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /wplans/1 or /wplans/1.json
  def destroy
    @wplan.destroy!

    respond_to do |format|
      format.html { redirect_to wplans_path, notice: "Wplan was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
   # Use callbacks to share common setup or constraints between actions.
   def set_wplan
   @wplan = Wplan.find(params[:id])
   end

  def wplan_params
  params.require(:wplan).permit(:year, :week_number, :goal_one_id, :goal_two_id, :goal_three_id)
  end


    def show_week
       @week = params[:week]&.to_i || Date.today.cweek
       @year = params[:year]&.to_i || Date.today.cwyear
       @wplan = Wplan.find_by(year: @year, week_number: @week)
       @goals = @wplan&.goals || []
    end
end
