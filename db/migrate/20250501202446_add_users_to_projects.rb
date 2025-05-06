class AddUsersToProjects < ActiveRecord::Migration[7.2]
  def change
    add_reference :projects, :user, null: true, foreign_key: true
  end
end
