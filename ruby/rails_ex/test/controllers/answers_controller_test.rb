require "test_helper"

class AnswersControllerTest < ActionDispatch::IntegrationTest
  test "renders an answer form for the question" do
    answer = answers(:one)
    get edit_question_answer_url(answer.question, answer)

    assert_response :success
    assert_select "form[action=?]", question_answer_path(answer.question, answer) do
      assert_select "textarea[name='answer[content]']", text: answer.content
    end
  end
end
