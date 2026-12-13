class RecordsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_record, only: [ :show, :edit, :update, :destroy ]
  before_action :load_choices, only: [ :new, :create, :edit, :update ]

  def index
    @records = current_user.records
      .includes(:ais, :purposes)
      .order(used_on: :desc, created_at: :desc, id: :desc)
      .to_a
  end

  def show
  end

  def new
    @record = current_user.records.build(used_on: Time.zone.today)
  end

  def create
    @record = current_user.records.build(record_params)

    if @record.save
      redirect_to dashboard_path, notice: t("records.create.success"), status: :see_other
    else
      render :new, status: :unprocessable_content
    end
  end

  def edit
  end

  def update
    if @record.update(record_params)
      redirect_to record_path(@record), notice: t("records.update.success"), status: :see_other
    else
      render :edit, status: :unprocessable_content
    end
  end

  def destroy
    @record.destroy!
    redirect_to records_path, notice: t("records.destroy.success"), status: :see_other
  end

  private

  def set_record
    @record = current_user.records.find(params[:id])
  end


  def load_choices
    @ais = Ai.order(:id)
    @purposes = Purpose.order(:id)
  end

  def record_params
    params.require(:record).permit(:used_on, :body, ai_ids: [], purpose_ids: [])
  end
end
