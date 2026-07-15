class Api::V1::EntriesController < Api::V1::ApiBaseController
  def index
    render json: User.first.entries
  end
end
