class CreateProjects < ActiveRecord::Migration[8.0]
  def change
    create_table :projects do |t|
      t.string :name, null: false
      t.string :country
      t.string :organization
      t.string :status
      t.text :description
      t.string :methodology
      t.st_point :lonlat, geographic: true, srid: 4326

      t.timestamps
    end

    add_index :projects, :lonlat, using: :gist
  end
end
