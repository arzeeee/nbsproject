require 'swagger_helper'

RSpec.describe 'Api::V1::Projects', type: :request do
  path '/api/v1/projects' do
    get 'List projects' do
      tags 'Projects'
      produces 'application/json'
      parameter name: :page,     in: :query, type: :integer, required: false, description: 'Page number'
      parameter name: :per_page, in: :query, type: :integer, required: false, description: 'Items per page'
      parameter name: :search,   in: :query, type: :string,  required: false, description: 'Search by name'
      parameter name: :country,  in: :query, type: :string,  required: false, description: 'Filter by country'
      parameter name: :status,   in: :query, type: :string,  required: false, description: 'Filter by status'

      response '200', 'projects listed' do
        run_test!
      end
    end

    post 'Create project' do
      tags 'Projects'
      consumes 'application/json'
      produces 'application/json'
      parameter name: :body, in: :body, schema: {
        type: :object,
        properties: {
          project: {
            type: :object,
            required: ['name', 'country', 'organization', 'status', 'description', 'lat', 'lon'],
            properties: {
              name:                { type: :string },
              country:             { type: :string },
              organization:        { type: :string },
              status:              { type: :string },
              description:         { type: :string },
              methodology:         { type: :string },
              area_of_interest:    { type: :string },
              area_size:           { type: :number },
              project_type:        { type: :string },
              project_lead:        { type: :string },
              stage:               { type: :string },
              partners:            { type: :string },
              climate_impact:      { type: :string },
              community_impact:    { type: :string },
              biodiversity_impact: { type: :string },
              lat:                 { type: :number, description: 'Latitude' },
              lon:                 { type: :number, description: 'Longitude' }
            }
          }
        }
      }

      response '201', 'project created' do
        run_test!
      end
      response '422', 'validation failed' do
        run_test!
      end
    end
  end

  path '/api/v1/projects/{id}' do
    parameter name: :id, in: :path, type: :integer, description: 'Project ID'

    get 'Get project' do
      tags 'Projects'
      produces 'application/json'
      response '200', 'project found'  do run_test! end
      response '404', 'project not found' do run_test! end
    end

    patch 'Update project' do
      tags 'Projects'
      consumes 'application/json'
      produces 'application/json'
      parameter name: :body, in: :body, schema: {
        type: :object,
        properties: {
          project: {
            type: :object,
            properties: {
              name:    { type: :string },
              country: { type: :string },
              status:  { type: :string },
              lat:     { type: :number },
              lon:     { type: :number }
            }
          }
        }
      }
      response '200', 'project updated'   do run_test! end
      response '422', 'validation failed' do run_test! end
    end

    delete 'Delete project' do
      tags 'Projects'
      response '204', 'project deleted'   do run_test! end
      response '404', 'project not found' do run_test! end
    end
  end
end
