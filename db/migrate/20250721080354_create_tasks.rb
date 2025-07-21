class CreateTasks < ActiveRecord::Migration[8.0]
  def change
    create_table :tasks do |t|
      t.references :workspace, null: false, foreign_key: true
      t.string :content
      t.boolean :done
      t.datetime :due_at

      t.timestamps
    end
  end
end
