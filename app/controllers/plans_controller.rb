class PlansController < ApplicationController

  before_action :set_plan, only: [:show, :edit, :update, :destroy]

  def index
    @plans = Plan.all
    @date = Date.today
  end

  def show

  end

  def new
    @plan = Plan.new
  end

  def create
    @plan = Plan.new(plan_params)
    if @plan.save
      redirect_to plans_path, notice: "スケジュールを登録しました"
    else
      flash.now[:alert] = "スケジュールの登録に失敗しました"
      render "new", status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @plan.update(plan_params)
      redirect_to plans_path,notice:"スケジュールを更新しました"
    else
      flash.now[:alert] = "スケジュールの更新に失敗しました"
      render "edit", status: :unprocessable_entity
    end
  end

  def destroy
    @plan.destroy
    redirect_to plans_path,notice:"スケジュールを削除しました"
  end

  private
  def plan_params
    params.require(:plan).permit(:title, :start_date, :end_date, :all_day, :plan_memo)
  end

  def set_plan
    @plan = Plan.find(params[:id])
  end
end
