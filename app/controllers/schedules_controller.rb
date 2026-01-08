class SchedulesController < ApplicationController
  # Controllerは「ブラウザから来たリクエストを受けて
  # DBからデータを取ったりビューに渡す」役割


  # 一覧ページ
  def index
    @schedules = Schedule.all # allメソッドはschedulesテーブルのレコードを全て取得できるメソッド
  end

  # 新規作成ページ
  # new アクションは「新規フォームページを表示するだけ」
  # そのフォームで入力した値を create アクションで受け取って保存する
  def new
    # @schedule = Schedule.new は ビューに渡す変数
    # new.html.erb で <%= form_with model: @schedule %> と書くと、自動的に空のフォームが表示される
    @schedule = Schedule.new
  end

  # 実際にDBに保存する処理
  def create
    # create アクションでは、この @schedule にフォームのデータを入れて DB に保存する
    @schedule = Schedule.new(schedule_params)
    if @schedule.save
      redirect_to schedules_path, notice: "予定を作成しました"
    else
      # スケジュールデータの作成/編集に成功or失敗した場合には、フラッシュメッセージを表示してください
      flash.now[:alert] = "予定を作成できませんでした"
      render :new, status: :unprocessable_entity
    end
  end

  # 詳細ページ
  def show
    @schedule = Schedule.find(params[:id])
  end

  # 編集ページ
  def edit
    @schedule = Schedule.find(params[:id])
  end

  # 更新処理
  def update
    @schedule = Schedule.find(params[:id])
    if @schedule.update(schedule_params)
      redirect_to schedules_path, notice: "予定を更新しました"
    else
      # スケジュールデータの作成/編集に成功or失敗した場合には、フラッシュメッセージを表示してください
      flash.now[:alert] = "予定を更新できませんでした"
      render :edit, status: :unprocessable_entity
    end
  end

  # 削除処理
  def destroy
    @schedule = Schedule.find(params[:id])
    @schedule.destroy
    redirect_to schedules_path, notice: "予定を削除しました"
  end

  private

  #   @schedule は編集対象の1件分のレコード
  # schedule_params でフォームから送られてくるデータを受け取る
  # 更新成功 → 一覧ページにリダイレクト
  # 更新失敗 → edit ページを再表示
  def set_schedule
    @schedule = Schedule.find(params[:id])
  end

  def schedule_params
    params.require(:schedule).permit(:title, :start_date, :end_date, :memo, :all_day)
  end
end
