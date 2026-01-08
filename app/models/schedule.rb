class Schedule < ApplicationRecord
    # schedulesテーブル1行分を扱う設計図
    # DB(DataBase)とRubyをつなぐ存在

    validates :title, presence: { message: "title can't be blank" }, length: { maximum: 20 } # タイトルが空なら保存させない+20文字まで
    validates :start_date, presence: { message: "start at can't be blank" } # 開始日・終了日は必須
    validates :end_date, presence: { message: "end at can't be blank" } # 開始日・終了日は必須
    validates :memo, length: { maximum: 500 }, allow_blank: true # メモは空でもOK 書くなら500文字以内
    validate :end_date_after_start_date # これは「自分で作ったチェック方法を使う」という意味 validate 単数形

    private

    def end_date_after_start_date # 終了日は開始日より後か？
    return if start_date.blank? || end_date.blank? # どっちか空ならチェックしない（presenceで別に弾かれるから）

    if end_date < start_date
      errors.add(
        :end_date,
        "must be on or after the start date"
    )
    end
  end
end
