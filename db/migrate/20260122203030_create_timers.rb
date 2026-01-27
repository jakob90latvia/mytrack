class CreateTimers < ActiveRecord::Migration[8.1]
  def change
    create_table :timers do |t|
      t.datetime :start_time
      t.datetime :end_time
      t.integer :duration_seconds
      t.references :category, null: false, foreign_key: true

      t.timestamps
    end
  end
end
