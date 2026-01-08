// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails
import "@hotwired/turbo-rails"
import "controllers"

/* railsではHTML から直接 JS を読み込む必要はない
👉 application.js に import すれば、自動で全ページに効く

HTML（erb）
   ↓
application.html.erb
   ↓
javascript_importmap_tags
   ↓
app/javascript/application.js
   ↓
import "./delete_confirm"
   ↓
delete_confirm.js が動く */

/* 削除　一回ウィンドウで警告表示からの削除
DOMContentLoaded	最初の1回だけ
turbo:load	ページ遷移のたびに */

document.addEventListener("turbo:load", () => {
    document.querySelectorAll(".delete-link").forEach((link) => {
        link.addEventListener("click", (e) => {
            e.preventDefault()

            const ok = window.confirm("本当に削除しますか？")
            if (!ok) return

            fetch(link.dataset.url, {
                method: "DELETE",
                headers: {
                    "X-CSRF-Token": document
                        .querySelector("meta[name='csrf-token']")
                        .content
                }
            }).then(() => {
                link.closest("tr")?.remove()
            })
        })
    })
})
