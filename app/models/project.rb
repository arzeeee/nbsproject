class Project < ApplicationRecord
  validates :name, :country, :organization, :status, :description, presence: true
  validates :lonlat, presence: true

  def lat
    lonlat&.y
  end

  def lon
    lonlat&.x
  end

  def threatened_species_list
    return [] if threatened_species.blank?
    threatened_species.split(";").map(&:strip)
  end
end