# A saved BlipKit screen: the JSON a program's Viewport writes with
# toJson / save ({ "format": "blipkit-viewport", "version": 1, ... }).
class Viewport < ApplicationRecord
  include Owned

  self.table_name = "viewport"

  FORMAT = "blipkit-viewport".freeze
  # Still accepted: viewports saved before the rename to blipkit.
  LEGACY_FORMATS = ["fastblip-viewport"].freeze

  # One screen or composite per name in each user's space, and in the shared one.
  validates :name, presence: true, uniqueness: { scope: :owner_id }
  validate :content_must_be_a_saved_viewport

  private

  def content_must_be_a_saved_viewport
    unless content.is_a?(Hash)
      errors.add(:content, "must be a JSON object")
      return
    end
    errors.add(:content, %(must have "format": "#{FORMAT}")) unless content["format"] == FORMAT || LEGACY_FORMATS.include?(content["format"])
  end
end
