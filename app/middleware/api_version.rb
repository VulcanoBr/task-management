class ApiVersion
  def initialize(app)
    @app = app
  end

  def call(env)
    request = ActionDispatch::Request.new(env)

    # Verificar cabeçalho Accept
    if request.path.start_with?('/api/') && !request.path.match(/\/api\/v\d+\//)
      version = request.headers['Accept']&.match(/application\/vnd\.taskmanagement\.v(\d+)\+json/)&.captures&.first || '1'
      env["PATH_INFO"] = env["PATH_INFO"].gsub(/^\/api\//, "/api/v#{version}/")
    end

    @app.call(env)
  end
end
