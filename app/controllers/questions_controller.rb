class QuestionsController < ApplicationController
  def ask
    # Cette action affiche simplement le formulaire pour poser une question.
  end

  def answer
    @question = params[:question].strip

    if @question == "I am going to work"
      @answer = "Great!"
    elsif @question.end_with?("?")
      @answer = "Silly question, get dressed and go to work!"
    else
      @answer = "I don't care, get dressed and go to work!"
    end
  end
end

# .strip supprime les espaces devant et derrière la string
