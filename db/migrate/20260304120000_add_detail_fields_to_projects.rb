class AddDetailFieldsToProjects < ActiveRecord::Migration[8.0]
  def change
    add_column :projects, :area_of_interest, :string
    add_column :projects, :area_size,        :decimal, precision: 10, scale: 3
    add_column :projects, :project_type,     :string
    add_column :projects, :project_lead,     :string
    add_column :projects, :stage,            :string
    add_column :projects, :partners,         :text
    add_column :projects, :climate_impact, :string
    add_column :projects, :community_impact,   :string
    add_column :projects, :biodiversity_impact, :string
    add_column :projects, :organization_logo,  :string
  end
end
