class Api::V1::ProjectsController < ApplicationController
  skip_before_action :verify_authenticity_token
  before_action :set_project, only: %i[show update destroy]

  # GET /api/v1/projects
  def index
    @projects = Project.all
    @projects = @projects.where("name ILIKE ?", "%#{params[:search]}%") if params[:search].present?
    @projects = @projects.where(country: params[:country])             if params[:country].present?
    @projects = @projects.where(status: params[:status])               if params[:status].present?
    @projects = @projects.page(params[:page]).per(params[:per_page] || 10)

    render json: {
      data: @projects.as_json(methods: [:lat, :lon]),
      meta: {
        total: @projects.total_count,
        page: @projects.current_page,
        per_page: @projects.limit_value,
        total_pages: @projects.total_pages
      }
    }
  end

  # GET /api/v1/projects/:id
  def show
    render json: @project.as_json(methods: [:lat, :lon])
  end

  # POST /api/v1/projects
  def create
    @project = Project.new(project_params)
    set_lonlat

    if @project.save
      render json: @project.as_json(methods: [:lat, :lon]), status: :created
    else
      render json: { errors: @project.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /api/v1/projects/:id
  def update
    @project.assign_attributes(project_params)
    set_lonlat

    if @project.save
      render json: @project.as_json(methods: [:lat, :lon])
    else
      render json: { errors: @project.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # DELETE /api/v1/projects/:id
  def destroy
    @project.destroy
    head :no_content
  end

  private

  def set_project
    @project = Project.find(params[:id])
  rescue ActiveRecord::RecordNotFound
    render json: { error: "Project not found" }, status: :not_found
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
