class Project < ApplicationRecord
  validates :name, :country, :organization, :status, :description, presence: true
  validates :lonlat, presence: true

  def lat
    lonlat&.y
  end

  def lon
    lonlat&.x
  end
end