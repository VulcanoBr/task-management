module Api
  module V1

    class ProjectsController < Api::BaseController

      include Authenticatable

      before_action :load_project, only: %i[ show update destroy ]

      # GET /projects
      def index
        @projects = @current_user.projects.order(:name) # Project.order(:name)

        render json: @projects, each_serializer: Api::V1::ProjectSerializer
      end

      # GET /projects/1
      def show
        render json: @project, serializer: Api::V1::ProjectSerializer
      end

      # POST /projects
      def create
        @project = Project.new(project_params)
        @project.user = @current_user

        if @project.save
          render json: @project, serializer: Api::V1::ProjectSerializer, status: :created, location: api_v1_project_url(@project)
        else
          render json: { erros: @project.errors }, status: :unprocessable_entity
        end
      end

      # PATCH/PUT /projects/1
      def update
        if @project.update(project_params)
          render json: @project, serializer: Api::V1::ProjectSerializer
        else
          render json: { erros: @project.errors }, status: :unprocessable_entity
        end
      end

      # DELETE /projects/1
      def destroy
        @project.destroy!
      end

      private
        # Use callbacks to share common setup or constraints between actions.
        def load_project
          @project = Project.find(params[:id])
        end

        # Only allow a list of trusted parameters through.
        def project_params
          params.require(:project).permit(:name, :description, :start_date, :end_date, :status)
        end
    end

  end
end
