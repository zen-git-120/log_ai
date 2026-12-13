class RecordsController < ApplicationController
  before_action :authenticate_user!
  before_action :load_choices, only: [ :new, :create ]

  def index
    @records = current_user.records
      .includes(:ais, :purposes)
      .order(used_on: :desc, created_at: :desc, id: :desc)
      .to_a
  end

  def show
    @record = current_user.records.find(params[:id])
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

  private

  def load_choices
    @ais = Ai.order(:id)
    @purposes = Purpose.order(:id)
  end

  def record_params
    params.require(:record).permit(:used_on, :body, ai_ids: [], purpose_ids: [])
  end
end
