

  module Authenticatable

    extend ActiveSupport::Concern

    included do
      before_action :authenticate_user!
    end

    def authenticate_user!
      header = request.headers["Authorization"]
      token = header.split(' ').last if header
      chave_base64 = ENV['JWT_SECRET_KEY']

      decoded_token = JWT.decode(token, chave_base64).first

      @current_user = User.find decoded_token['user_id']
    rescue ActiveRecord::RecordNotFound, JWT::DecodeError
      render json: { erros: "Invalid Credential", status: :unautorized}
    end
  end
