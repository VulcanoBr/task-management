module Api
  module V1

    class TasksController < Api::BaseController

      include Authenticatable

      before_action :load_project
      before_action :load_task, only: %i[ show update destroy ]

      # GET /tasks
      def index
        @tasks = @project.tasks.order(created_at: :asc)

        render json: @tasks, each_serializer: Api::V1::TaskSerializer
      end

      # GET /tasks/1
      def show
        render json: @task, serializer: Api::V1::TaskSerializer
      end

      # POST /tasks
      def create
        @task = @project.tasks.new(task_params)

        if @task.save
          render json: @task, serializer: Api::V1::TaskSerializer, status: :created, location: api_v1_project_task_url(@project, @task)
        else
          render json: { erros: @task.errors }, status: :unprocessable_entity
        end
      end

      # PATCH/PUT /tasks/1
      def update
        if @task.update(task_params)
          render json: @task, serializer: Api::V1::TaskSerializer
        else
          render json:  { erros: @task.errors }, status: :unprocessable_entity
        end
      end

      # DELETE /tasks/1
      def destroy
        @task.destroy!
      end

      private
        # Use callbacks to share common setup or constraints between actions.

        def load_project
          @project = Project.find(params[:project_id])
        end

        def load_task
          @task = @project.tasks.find(params[:id])
        end

        # Only allow a list of trusted parameters through.
        def task_params
          params.require(:task).permit(:name, :percentage, :user_id)
        end
    end


  end
end
