class Api::V1::ApiBaseController < ApplicationController
  skip_forgery_protection

  before_action :set_json_format

  private

    def set_json_format
      request.format = :json
    end
end
