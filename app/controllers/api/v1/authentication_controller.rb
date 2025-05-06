module Api
  module V1
    class AuthenticationController < Api::BaseController

      def login
        @user = User.find_by(email: params[:email])

        if @user&.authenticate(params[:password])
          token =  encode_token(user_id: @user.id)
          render json: { token: token }, status: :ok
          #render :login, status: :ok   # para jbuilder
        else
          render json: { errors: "Invalid Credentials" }, status: :unauthorized
        end
      end

      def sign_up

        @user = User.new user_params

        if @user.save
          render json: @user.as_json(except: :password_digest), status: :created
          # render :sign_up, status: :created  # usando jbuilder
        else
          render json: { errors: @user.errors }, status: :unprocessable_entity
        end
      end

      private

      def user_params
        params.permit(:email, :password)
      end

      def encode_token(payload)
        chave_base64 = ENV['JWT_SECRET_KEY']
        payload[:exp] = 1.hour.from_now.to_i
        JWT.encode(payload, chave_base64)
      end

    end
  end
end
