require "test_helper"

class PostTest < ActiveSupport::TestCase
  test "is invalid without a title" do
    post = Post.new(body: "Body text")

    assert_not post.valid?
    assert_includes post.errors[:title], "can't be blank"
  end

  test "is invalid without a body" do
    post = Post.new(title: "Title text")

    assert_not post.valid?
    assert_includes post.errors[:body], "can't be blank"
  end
end
