class ProjectsController < ApplicationController
  before_action :set_project, only: %i[show edit update destroy]
  before_action :require_login, only: %i[new edit create update destroy]

  def index
    @projects = Project.all
    render json: @projects
  end

  def show
    @project = Project.find(params[:id])
  end

  def new
    @project = Project.new
  end

  def edit
  end

  def create
    @project = Project.new(project_params)
    set_lonlat

    if @project.save
      redirect_to @project, notice: "Project was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    @project.assign_attributes(project_params)
    set_lonlat

    if @project.save
      redirect_to @project, notice: "Project was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @project.destroy
    redirect_to root_path, notice: "Project was successfully deleted."
  end

  private

  def set_project
    @project = Project.find(params[:id])
  end

  def set_lonlat
    lat = params.dig(:project, :lat)
    lon = params.dig(:project, :lon)
    if lat.present? && lon.present?
      @project.lonlat = "POINT(#{lon.to_f} #{lat.to_f})"
    end
  end

  def project_params
    params.require(:project).permit(
      :name, :country, :organization, :organization_logo,
      :status, :description, :area_of_interest, :area_size,
      :project_type, :project_lead, :stage, :partners,
      :methodology, :climate_impact, :community_impact, :biodiversity_impact
    )
  end
end