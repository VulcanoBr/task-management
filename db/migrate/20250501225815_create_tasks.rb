class CreateTasks < ActiveRecord::Migration[7.2]
  def change
    create_table :tasks do |t|
      t.references :project, null: false, foreign_key: true
      t.string :name, limit: 100
      t.float  :percentage
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
