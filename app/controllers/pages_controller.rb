class PagesController < ApplicationController
  def home
    @post_count = Post.count
    @recent_posts = Post.recent_first.limit(3)
    @feature_tracks = [
      {
        name: "Publishing",
        status: "Live now",
        summary: "A working Post CRUD is ready. Create, edit, view, and delete records from the browser.",
        label: "Open posts",
        path: posts_path
      },
      {
        name: "Catalog",
        status: "Next up",
        summary: "Add products or services as the second core resource once your content flow feels right.",
        label: "Plan product model",
        path: nil
      },
      {
        name: "Accounts",
        status: "Next up",
        summary: "Add authentication and roles when the app needs private dashboards or owner-only actions.",
        label: "Add auth later",
        path: nil
      }
    ]
  end
end
