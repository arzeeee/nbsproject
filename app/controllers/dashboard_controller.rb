class DashboardController < ApplicationController
  def index
    @all_countries = Project.distinct.order(:country).pluck(:country).compact_blank
    @all_organizations = Project.distinct.order(:organization).pluck(:organization).compact_blank

    scope = Project.all
    scope = scope.where(country: params[:country]) if params[:country].present?
    scope = scope.where(organization: params[:organization]) if params[:organization].present?

    @projects_for_map = scope.all
    @projects = scope.page(params[:page]).per(5)
  end
end
