class CreateProjects < ActiveRecord::Migration[8.0]
  def change
    create_table :projects do |t|
      t.string :name, null: false
      t.string :country
      t.string :organization
      t.string :status
      t.text :description
      t.decimal :area_size
      t.string :stage
      t.string :classification
      t.string :methodology
      t.decimal :carbon_potential
      t.integer :impact_beneficiaries
      t.st_point :lonlat, geographic: true, srid: 4326

      t.timestamps
    end

    add_index :projects, :lonlat, using: :gist
  end
end
