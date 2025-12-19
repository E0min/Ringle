class ApplicationController < ActionController::API
  def current_user
    @current_user ||= User.find_by(id: request.headers['X-User-Id'])
  end

  def authenticate_user!
    if current_user.nil?
      render json: { error: 'Unauthorized', message: 'Authentication required' }, status: :unauthorized
    end
  end
end
