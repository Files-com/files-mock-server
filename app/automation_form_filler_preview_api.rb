module FilesMockServer
  class AutomationFormFillerPreviewAPI < Grape::API
    format :json

    params do
      requires :mode, type: String
      requires :template_file, type: String
      optional :mapping_script, type: String
      optional :flatten_pdf, type: Boolean
      optional :shrink_pdf_text, type: Boolean
    end
    post "/api/rest/v1/automation_form_filler_previews" do
      status 201
      { "id" => 1, "workspace_id" => 1, "mode" => "example", "status" => "example", "format" => "example", "fields" => [ "example" ], "error" => { "key" => "example value" }, "preview_url" => "example", "created_at" => "2000-01-01T01:00:00Z" }
    end

    params do
      requires :id, type: Integer
    end
    get "/api/rest/v1/automation_form_filler_previews/:id" do
      status 200
      { "id" => 1, "workspace_id" => 1, "mode" => "example", "status" => "example", "format" => "example", "fields" => [ "example" ], "error" => { "key" => "example value" }, "preview_url" => "example", "created_at" => "2000-01-01T01:00:00Z" }
    end
  end
end
