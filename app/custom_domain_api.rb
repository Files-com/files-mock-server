module FilesMockServer
  class CustomDomainAPI < Grape::API
    format :json

    params do
      optional :cursor, type: String
      optional :per_page, type: Integer
      optional :sort_by, type: Hash
      optional :filter, type: Hash
    end
    get "/api/rest/v1/custom_domains" do
      status 200
      [ { "id" => 1, "workspace_id" => 1, "available_to_all_workspaces" => false, "outbound_ip_addresses" => [ "203.0.113.1", "203.0.113.2" ], "domain" => "files.example.com", "destination" => "site_alias", "s3_cors_allowed_origins" => [ "https://portal.example.com" ], "dns_status" => "correct", "ssl_certificate_id" => 1, "brick_managed" => true, "folder_behavior_id" => 1, "ip_addresses" => [ "203.0.113.1", "203.0.113.2" ], "created_at" => "2000-01-01T01:00:00Z", "updated_at" => "2000-01-01T01:00:00Z" } ]
    end

    params do
      optional :available_to_all_workspaces, type: Boolean
      optional :workspace_id, type: Integer
      optional :destination, type: String
      optional :s3_cors_allowed_origins, type: [ String ]
      optional :folder_behavior_id, type: Integer
      optional :ssl_certificate_id, type: Integer
      requires :domain, type: String
    end
    post "/api/rest/v1/custom_domains" do
      status 201
      { "id" => 1, "workspace_id" => 1, "available_to_all_workspaces" => false, "outbound_ip_addresses" => [ "203.0.113.1", "203.0.113.2" ], "domain" => "files.example.com", "destination" => "site_alias", "s3_cors_allowed_origins" => [ "https://portal.example.com" ], "dns_status" => "correct", "ssl_certificate_id" => 1, "brick_managed" => true, "folder_behavior_id" => 1, "ip_addresses" => [ "203.0.113.1", "203.0.113.2" ], "created_at" => "2000-01-01T01:00:00Z", "updated_at" => "2000-01-01T01:00:00Z" }
    end

    params do
      requires :id, type: Integer
    end
    get "/api/rest/v1/custom_domains/:id" do
      status 200
      { "id" => 1, "workspace_id" => 1, "available_to_all_workspaces" => false, "outbound_ip_addresses" => [ "203.0.113.1", "203.0.113.2" ], "domain" => "files.example.com", "destination" => "site_alias", "s3_cors_allowed_origins" => [ "https://portal.example.com" ], "dns_status" => "correct", "ssl_certificate_id" => 1, "brick_managed" => true, "folder_behavior_id" => 1, "ip_addresses" => [ "203.0.113.1", "203.0.113.2" ], "created_at" => "2000-01-01T01:00:00Z", "updated_at" => "2000-01-01T01:00:00Z" }
    end

    params do
      requires :id, type: Integer
      optional :available_to_all_workspaces, type: Boolean
      optional :workspace_id, type: Integer
      optional :destination, type: String
      optional :s3_cors_allowed_origins, type: [ String ]
      optional :folder_behavior_id, type: Integer
      optional :ssl_certificate_id, type: Integer
      optional :domain, type: String
    end
    patch "/api/rest/v1/custom_domains/:id" do
      status 200
      { "id" => 1, "workspace_id" => 1, "available_to_all_workspaces" => false, "outbound_ip_addresses" => [ "203.0.113.1", "203.0.113.2" ], "domain" => "files.example.com", "destination" => "site_alias", "s3_cors_allowed_origins" => [ "https://portal.example.com" ], "dns_status" => "correct", "ssl_certificate_id" => 1, "brick_managed" => true, "folder_behavior_id" => 1, "ip_addresses" => [ "203.0.113.1", "203.0.113.2" ], "created_at" => "2000-01-01T01:00:00Z", "updated_at" => "2000-01-01T01:00:00Z" }
    end

    params do
      requires :id, type: Integer
    end
    delete "/api/rest/v1/custom_domains/:id" do
      status 204
      body false
    end

    params do
      requires :id, type: Integer
      requires :count, type: Integer
    end
    post "/api/rest/v1/custom_domains/:id/allocate_ips" do
      status 200
      { "id" => 1, "workspace_id" => 1, "available_to_all_workspaces" => false, "outbound_ip_addresses" => [ "203.0.113.1", "203.0.113.2" ], "domain" => "files.example.com", "destination" => "site_alias", "s3_cors_allowed_origins" => [ "https://portal.example.com" ], "dns_status" => "correct", "ssl_certificate_id" => 1, "brick_managed" => true, "folder_behavior_id" => 1, "ip_addresses" => [ "203.0.113.1", "203.0.113.2" ], "created_at" => "2000-01-01T01:00:00Z", "updated_at" => "2000-01-01T01:00:00Z" }
    end
  end
end
