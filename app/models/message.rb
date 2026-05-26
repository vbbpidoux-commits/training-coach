class Message < ApplicationRecord
  self.table_name = "messages"
  acts_as_message

  belongs_to :page, foreign_key: "page_id"
end
