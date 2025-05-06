module Api
  module V1

    class TaskSerializer < ActiveModel::Serializer
      attributes :id, :name, :percentage, :status, :user

      def name
        object.name.upcase
      end

      def status

        if object.percentage == 0.0
          'pending'
        elsif object.percentage < 100.0
              'in_progress'
        else
          'done'
        end
      end

      def percentage
        object.percentage.to_f
      end

      def user
        return unless object.user

        { id: object.user.id, email: object.user.email }
      end

    end

  end
end
