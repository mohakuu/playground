require "test_helper"

class QuestionsControllerTest < ActionDispatch::IntegrationTest
  test "lists questions" do
    question = questions(:one)
    get questions_url

    assert_response :success
    assert_select "a[href=?]", question_path(question), text: question.title
  end

  test "shows a question and its answer form" do
    question = questions(:one)
    get question_url(question)

    assert_response :success
    assert_select "h2", text: question.title
    assert_select "form[action=?]", question_answers_path(question)
  end

  test "renders a new question form" do
    get new_question_url

    assert_response :success
    assert_select "form[action=?]", questions_path
  end

  test "renders the form for an existing question" do
    question = questions(:one)
    get edit_question_url(question)

    assert_response :success
    assert_select "form[action=?]", question_path(question) do
      assert_select "input[name='question[title]'][value=?]", question.title
    end
  end
end
