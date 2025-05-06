module Api
  module V1

    class ProjectSerializer < ActiveModel::Serializer
      attributes :id, :name, :description, :start_date, :end_date, :status
    end

  end
end
