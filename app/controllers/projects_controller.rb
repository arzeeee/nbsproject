class ProjectsController < ApplicationController
  def index
    @projects = Project.all
    render json: @projects
  end

  def show
    @project = Project.find(params[:id])
  end

  def create
    @project = Project.new(project_params)
    if @project.save
      render json: @project, status: :created
    else
      render json: @project.errors, status: :unprocessable_entity
    end
  end

  private

  def project_params
    params.require(:project).permit(
      :name, :country, :organization, :organization_logo,
      :status, :description, :area_of_interest, :area_size,
      :project_type, :project_lead, :stage, :partners,
      :methodology, :climate_impact, :community_impact,
      :biodiversity_impact, :lonlat
    )
  end
end