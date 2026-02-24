class ExpensesController < ApplicationController
     before_action :set_expense, only: [:show, :update, :destroy]

  def index
    expenses = Expense.order(created_at: :desc)
    render json: expenses
  end

  def show
    render json: @expense
  end

  def create
    expense = Expense.new(expense_params)
    if expense.save
      render json: expense, status: :created
    else
      render json: { errors: expense.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    if @expense.update(expense_params)
      render json: @expense
    else
      render json: { errors: @expense.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    @expense.destroy
    head :no_content
  end

  private

  def set_expense
    @expense = Expense.find(params[:id])
  end

  def expense_params
    params.require(:expense).permit(:amount, :category, :note, :spent_on)
  end
end
