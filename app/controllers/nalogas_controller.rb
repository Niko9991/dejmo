class NalogasController < ApplicationController
before_action :set_goal, only: %i[new create show edit update destroy]
  before_action :set_naloga, only: %i[show edit update destroy ]
  before_action :set_week

  # GET /nalogas or /nalogas.json
  def index
    @nalogas = Naloga.all
  end

  # GET /nalogas/1 or /nalogas/1.json
  def show
  end


 def new
    @naloga = @goal.nalogas.build
  end

  # GET /nalogas/1/edit
  def edit
  end

  # POST /nalogas or /nalogas.json
  def create
    @naloga = @goal.nalogas.build(naloga_params)
   if @naloga.save
      redirect_to [ @goal, @naloga ], notice: "Naloga created."
   else
       render :new, status: :unprocessable_entity
   end
  end

  # PATCH/PUT /nalogas/1 or /nalogas/1.json
  def update
    respond_to do |format|
      if @naloga.update(naloga_params)
        format.html { redirect_to [ @goal, @naloga ], notice: "Naloga was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @naloga }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @naloga.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /nalogas/1 or /nalogas/1.json
  def destroy
    @naloga.destroy!

    respond_to do |format|
      format.html { redirect_to goal_path(@goal), notice: "Naloga was successfully destroyed.", status: :see_other }

      format.json { head :no_content }
    end
  end

  private

   def toggle_completed
    @naloga = @goal.nalogas.find(params[:id])
    @naloga.update(completed: !@naloga.completed)
    redirect_to goal_path(@goal), notice: "Naloga status updated."
   end


     # Use callbacks to share common setup or constraints between actions.
     def set_goal
       @goal = Goal.find(params[:goal_id])
     end

     def set_naloga
       @naloga = @goal.nalogas.find(params[:id])
     end

    # Only allow a list of trusted parameters through.
    def naloga_params
      params.require(:naloga).permit(:week, :description, :comment, :completed, :goal_id)
    end

     def set_week
      cas = Time.now
      @week = (cas.strftime("%V").to_i + 1) % 53
      @week = 1 if @week == 0  # wrap around to week 1 if we pass 52
     end
end
