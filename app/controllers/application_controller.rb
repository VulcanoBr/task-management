class ApplicationController < ActionController::API
  # Métodos para gerenciar compatibilidade entre versões
  def api_version
    @api_version ||= request.path.match(/\/api\/v(\d+)\//)&.captures&.first&.to_i || 1
  end

  def compatible_with?(min_version)
    api_version >= min_version
  end
end
