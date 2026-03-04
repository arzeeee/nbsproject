require 'rails_helper'

RSpec.configure do |config|
  config.swagger_root = Rails.root.join('swagger').to_s

  config.swagger_docs = {
    'v1/swagger.json' => {
      openapi: '3.0.1',
      info: {
        title: 'NBS Dashboard API',
        version: 'v1',
        description: 'API for managing NBS (Nature-Based Solutions) projects'
      },
      paths: {},
      servers: [
        { url: '/', description: 'Current server' }
      ]
    }
  }

  config.swagger_format = :json
end
