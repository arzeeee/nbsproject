class Project < ApplicationRecord
  validates :name, :country, :organization, :status, :description, presence: true
  validates :lonlat, presence: true

  def lat
    lonlat&.y
  end

  def lon
    lonlat&.x
  end

  def biodiversity_impact_list
    return [] if biodiversity_impact.blank?
    biodiversity_impact.split(";").map(&:strip)
  end
end