module FilesMockServer
  class AutomationAPI < Grape::API
    format :json

    params do
      optional :cursor, type: String
      optional :per_page, type: Integer
      optional :sort_by, type: Hash
      optional :filter, type: Hash
      optional :filter_gt, type: Hash
      optional :filter_gteq, type: Hash
      optional :filter_lt, type: Hash
      optional :filter_lteq, type: Hash
    end
    get "/api/rest/v1/automations" do
      status 200
      [ { "id" => 1, "workspace_id" => 1, "always_serialize_jobs" => true, "always_overwrite_size_matching_files" => true, "automation" => "create_folder", "converted_automation_id" => 1, "deleted" => true, "description" => "example", "definition" => { "schema_version" => 1, "nodes" => [ { "id" => "trigger", "type" => "trigger_manual" }, { "id" => "create_reports", "type" => "create_folder", "config" => { "destinations" => [ "reports/" ] } } ], "edges" => [ { "from" => "trigger", "to" => "create_reports" } ] }, "application_actions" => "example", "destination_replace_from" => "example", "destination_replace_to" => "example", "destinations" => [ "destination" ], "disabled" => true, "exclude_pattern" => "path/to/exclude/*", "import_urls" => [ { "name" => "users.json", "url" => "https://example.com/users", "method" => "post", "headers" => { "Content-Type" => "application/json" }, "content" => { "group" => "support" } } ], "inbound_email_address" => "example-automation-abc123@inbox.files.com", "flatten_destination_structure" => true, "group_ids" => [ 1, 2 ], "ignore_locked_folders" => true, "interval" => "week", "last_modified_at" => "2000-01-01T01:00:00Z", "legacy_folder_matching" => false, "name" => "example", "original_automation_id" => 1, "overwrite_files" => true, "path" => "example", "path_time_zone" => "Eastern Time (US & Canada)", "version" => 1, "recurring_day" => 25, "recurring_days" => [ 1, 15 ], "schedule_id" => 1, "retry_on_failure_interval_in_minutes" => 60, "retry_on_failure_number_of_attempts" => 10, "schedule" => { "days_of_week" => [ 0, 2, 4 ], "times_of_day" => [ "06:30", "14:30" ], "time_zone" => "Eastern Time (US & Canada)" }, "human_readable_schedule" => "Triggered every Monday, Wednesday at 6:30 AM,\n  2:30 PM Eastern Time (US & Canada) TZ", "schedule_days_of_week" => [ 0, 2, 4 ], "schedule_interval_minutes" => 15, "schedule_times_of_day" => [ "06:30", "14:30" ], "schedule_time_zone" => "Eastern Time (US & Canada)", "source" => "example", "shared_trigger_user_ids" => [ 1 ], "shared_trigger_group_ids" => [ 1 ], "shared_trigger_partner_ids" => [ 1 ], "sync_ids" => [ 1, 2 ], "trigger_actions" => [ "create" ], "trigger" => "daily", "user_id" => 1, "user_ids" => [ 1, 2 ], "value" => { "limit" => "1" }, "webhook_url" => "https://app.files.com/api/webhooks/abc123", "holiday_region" => "us_dc" } ]
    end

    params do
      optional :source, type: String
      optional :destinations, type: [ String ]
      optional :destination_replace_from, type: String
      optional :destination_replace_to, type: String
      optional :interval, type: String
      optional :path, type: String
      optional :sync_ids, type: String
      optional :user_ids, type: String
      optional :group_ids, type: String
      optional :schedule_id, type: Integer
      optional :shared_trigger_user_ids, type: [ Integer ]
      optional :shared_trigger_group_ids, type: [ Integer ]
      optional :shared_trigger_partner_ids, type: [ Integer ]
      optional :schedule_days_of_week, type: [ Integer ]
      optional :schedule_interval_minutes, type: Integer
      optional :schedule_times_of_day, type: [ String ]
      optional :schedule_time_zone, type: String
      optional :holiday_region, type: String
      optional :always_overwrite_size_matching_files, type: Boolean
      optional :always_serialize_jobs, type: Boolean
      optional :description, type: String
      optional :definition, type: Hash
      optional :disabled, type: Boolean
      optional :exclude_pattern, type: String
      optional :import_urls, type: [ Hash ]
      optional :flatten_destination_structure, type: Boolean
      optional :ignore_locked_folders, type: Boolean
      optional :legacy_folder_matching, type: Boolean
      optional :name, type: String
      optional :overwrite_files, type: Boolean
      optional :path_time_zone, type: String
      optional :retry_on_failure_interval_in_minutes, type: Integer
      optional :retry_on_failure_number_of_attempts, type: Integer
      optional :trigger, type: String
      optional :trigger_actions, type: [ String ]
      optional :value, type: Hash
      optional :recurring_day, type: Integer
      optional :recurring_days, type: [ Integer ]
      requires :automation, type: String
      optional :workspace_id, type: Integer
    end
    post "/api/rest/v1/automations" do
      status 201
      { "id" => 1, "workspace_id" => 1, "always_serialize_jobs" => true, "always_overwrite_size_matching_files" => true, "automation" => "create_folder", "converted_automation_id" => 1, "deleted" => true, "description" => "example", "definition" => { "schema_version" => 1, "nodes" => [ { "id" => "trigger", "type" => "trigger_manual" }, { "id" => "create_reports", "type" => "create_folder", "config" => { "destinations" => [ "reports/" ] } } ], "edges" => [ { "from" => "trigger", "to" => "create_reports" } ] }, "application_actions" => "example", "destination_replace_from" => "example", "destination_replace_to" => "example", "destinations" => [ "destination" ], "disabled" => true, "exclude_pattern" => "path/to/exclude/*", "import_urls" => [ { "name" => "users.json", "url" => "https://example.com/users", "method" => "post", "headers" => { "Content-Type" => "application/json" }, "content" => { "group" => "support" } } ], "inbound_email_address" => "example-automation-abc123@inbox.files.com", "flatten_destination_structure" => true, "group_ids" => [ 1, 2 ], "ignore_locked_folders" => true, "interval" => "week", "last_modified_at" => "2000-01-01T01:00:00Z", "legacy_folder_matching" => false, "name" => "example", "original_automation_id" => 1, "overwrite_files" => true, "path" => "example", "path_time_zone" => "Eastern Time (US & Canada)", "version" => 1, "recurring_day" => 25, "recurring_days" => [ 1, 15 ], "schedule_id" => 1, "retry_on_failure_interval_in_minutes" => 60, "retry_on_failure_number_of_attempts" => 10, "schedule" => { "days_of_week" => [ 0, 2, 4 ], "times_of_day" => [ "06:30", "14:30" ], "time_zone" => "Eastern Time (US & Canada)" }, "human_readable_schedule" => "Triggered every Monday, Wednesday at 6:30 AM,\n  2:30 PM Eastern Time (US & Canada) TZ", "schedule_days_of_week" => [ 0, 2, 4 ], "schedule_interval_minutes" => 15, "schedule_times_of_day" => [ "06:30", "14:30" ], "schedule_time_zone" => "Eastern Time (US & Canada)", "source" => "example", "shared_trigger_user_ids" => [ 1 ], "shared_trigger_group_ids" => [ 1 ], "shared_trigger_partner_ids" => [ 1 ], "sync_ids" => [ 1, 2 ], "trigger_actions" => [ "create" ], "trigger" => "daily", "user_id" => 1, "user_ids" => [ 1, 2 ], "value" => { "limit" => "1" }, "webhook_url" => "https://app.files.com/api/webhooks/abc123", "holiday_region" => "us_dc" }
    end

    params do
      optional :cursor, type: String
      optional :per_page, type: Integer
      requires :application_key, type: String
    end
    get "/api/rest/v1/automations/application_actions" do
      status 200
      [ { "application" => { "key" => "example", "name" => "example", "brand" => "example", "logo_url" => "example" }, "key" => "example", "name" => "example", "description" => "example", "fingerprint" => "example", "fields" => [ "example" ], "output" => "example", "origins" => [ "example" ], "authentication" => [ "example" ] } ]
    end

    params do
      optional :cursor, type: String
      optional :per_page, type: Integer
    end
    get "/api/rest/v1/automations/applications" do
      status 200
      [ { "key" => "example", "name" => "example", "brand" => "example", "logo_url" => "example" } ]
    end

    get "/api/rest/v1/automations/authoring_schema" do
      status 200
      { "definition_schema" => "example", "error_families" => [ "example" ], "nodes" => [ "example" ], "schema_url" => "example" }
    end

    params do
      requires :id, type: Integer
    end
    get "/api/rest/v1/automations/:id" do
      status 200
      { "id" => 1, "workspace_id" => 1, "always_serialize_jobs" => true, "always_overwrite_size_matching_files" => true, "automation" => "create_folder", "converted_automation_id" => 1, "deleted" => true, "description" => "example", "definition" => { "schema_version" => 1, "nodes" => [ { "id" => "trigger", "type" => "trigger_manual" }, { "id" => "create_reports", "type" => "create_folder", "config" => { "destinations" => [ "reports/" ] } } ], "edges" => [ { "from" => "trigger", "to" => "create_reports" } ] }, "application_actions" => "example", "destination_replace_from" => "example", "destination_replace_to" => "example", "destinations" => [ "destination" ], "disabled" => true, "exclude_pattern" => "path/to/exclude/*", "import_urls" => [ { "name" => "users.json", "url" => "https://example.com/users", "method" => "post", "headers" => { "Content-Type" => "application/json" }, "content" => { "group" => "support" } } ], "inbound_email_address" => "example-automation-abc123@inbox.files.com", "flatten_destination_structure" => true, "group_ids" => [ 1, 2 ], "ignore_locked_folders" => true, "interval" => "week", "last_modified_at" => "2000-01-01T01:00:00Z", "legacy_folder_matching" => false, "name" => "example", "original_automation_id" => 1, "overwrite_files" => true, "path" => "example", "path_time_zone" => "Eastern Time (US & Canada)", "version" => 1, "recurring_day" => 25, "recurring_days" => [ 1, 15 ], "schedule_id" => 1, "retry_on_failure_interval_in_minutes" => 60, "retry_on_failure_number_of_attempts" => 10, "schedule" => { "days_of_week" => [ 0, 2, 4 ], "times_of_day" => [ "06:30", "14:30" ], "time_zone" => "Eastern Time (US & Canada)" }, "human_readable_schedule" => "Triggered every Monday, Wednesday at 6:30 AM,\n  2:30 PM Eastern Time (US & Canada) TZ", "schedule_days_of_week" => [ 0, 2, 4 ], "schedule_interval_minutes" => 15, "schedule_times_of_day" => [ "06:30", "14:30" ], "schedule_time_zone" => "Eastern Time (US & Canada)", "source" => "example", "shared_trigger_user_ids" => [ 1 ], "shared_trigger_group_ids" => [ 1 ], "shared_trigger_partner_ids" => [ 1 ], "sync_ids" => [ 1, 2 ], "trigger_actions" => [ "create" ], "trigger" => "daily", "user_id" => 1, "user_ids" => [ 1, 2 ], "value" => { "limit" => "1" }, "webhook_url" => "https://app.files.com/api/webhooks/abc123", "holiday_region" => "us_dc" }
    end

    params do
      requires :id, type: Integer
      optional :source, type: String
      optional :destinations, type: [ String ]
      optional :destination_replace_from, type: String
      optional :destination_replace_to, type: String
      optional :interval, type: String
      optional :path, type: String
      optional :sync_ids, type: String
      optional :user_ids, type: String
      optional :group_ids, type: String
      optional :schedule_id, type: Integer
      optional :shared_trigger_user_ids, type: [ Integer ]
      optional :shared_trigger_group_ids, type: [ Integer ]
      optional :shared_trigger_partner_ids, type: [ Integer ]
      optional :schedule_days_of_week, type: [ Integer ]
      optional :schedule_interval_minutes, type: Integer
      optional :schedule_times_of_day, type: [ String ]
      optional :schedule_time_zone, type: String
      optional :holiday_region, type: String
      optional :always_overwrite_size_matching_files, type: Boolean
      optional :always_serialize_jobs, type: Boolean
      optional :description, type: String
      optional :definition, type: Hash
      optional :disabled, type: Boolean
      optional :exclude_pattern, type: String
      optional :import_urls, type: [ Hash ]
      optional :flatten_destination_structure, type: Boolean
      optional :ignore_locked_folders, type: Boolean
      optional :legacy_folder_matching, type: Boolean
      optional :name, type: String
      optional :overwrite_files, type: Boolean
      optional :path_time_zone, type: String
      optional :retry_on_failure_interval_in_minutes, type: Integer
      optional :retry_on_failure_number_of_attempts, type: Integer
      optional :trigger, type: String
      optional :trigger_actions, type: [ String ]
      optional :value, type: Hash
      optional :recurring_day, type: Integer
      optional :recurring_days, type: [ Integer ]
      optional :automation, type: String
    end
    patch "/api/rest/v1/automations/:id" do
      status 200
      { "id" => 1, "workspace_id" => 1, "always_serialize_jobs" => true, "always_overwrite_size_matching_files" => true, "automation" => "create_folder", "converted_automation_id" => 1, "deleted" => true, "description" => "example", "definition" => { "schema_version" => 1, "nodes" => [ { "id" => "trigger", "type" => "trigger_manual" }, { "id" => "create_reports", "type" => "create_folder", "config" => { "destinations" => [ "reports/" ] } } ], "edges" => [ { "from" => "trigger", "to" => "create_reports" } ] }, "application_actions" => "example", "destination_replace_from" => "example", "destination_replace_to" => "example", "destinations" => [ "destination" ], "disabled" => true, "exclude_pattern" => "path/to/exclude/*", "import_urls" => [ { "name" => "users.json", "url" => "https://example.com/users", "method" => "post", "headers" => { "Content-Type" => "application/json" }, "content" => { "group" => "support" } } ], "inbound_email_address" => "example-automation-abc123@inbox.files.com", "flatten_destination_structure" => true, "group_ids" => [ 1, 2 ], "ignore_locked_folders" => true, "interval" => "week", "last_modified_at" => "2000-01-01T01:00:00Z", "legacy_folder_matching" => false, "name" => "example", "original_automation_id" => 1, "overwrite_files" => true, "path" => "example", "path_time_zone" => "Eastern Time (US & Canada)", "version" => 1, "recurring_day" => 25, "recurring_days" => [ 1, 15 ], "schedule_id" => 1, "retry_on_failure_interval_in_minutes" => 60, "retry_on_failure_number_of_attempts" => 10, "schedule" => { "days_of_week" => [ 0, 2, 4 ], "times_of_day" => [ "06:30", "14:30" ], "time_zone" => "Eastern Time (US & Canada)" }, "human_readable_schedule" => "Triggered every Monday, Wednesday at 6:30 AM,\n  2:30 PM Eastern Time (US & Canada) TZ", "schedule_days_of_week" => [ 0, 2, 4 ], "schedule_interval_minutes" => 15, "schedule_times_of_day" => [ "06:30", "14:30" ], "schedule_time_zone" => "Eastern Time (US & Canada)", "source" => "example", "shared_trigger_user_ids" => [ 1 ], "shared_trigger_group_ids" => [ 1 ], "shared_trigger_partner_ids" => [ 1 ], "sync_ids" => [ 1, 2 ], "trigger_actions" => [ "create" ], "trigger" => "daily", "user_id" => 1, "user_ids" => [ 1, 2 ], "value" => { "limit" => "1" }, "webhook_url" => "https://app.files.com/api/webhooks/abc123", "holiday_region" => "us_dc" }
    end

    params do
      requires :id, type: Integer
    end
    delete "/api/rest/v1/automations/:id" do
      status 204
      body false
    end

    params do
      requires :id, type: Integer
    end
    post "/api/rest/v1/automations/:id/upgrade" do
      status 200
      { "id" => 1, "workspace_id" => 1, "always_serialize_jobs" => true, "always_overwrite_size_matching_files" => true, "automation" => "create_folder", "converted_automation_id" => 1, "deleted" => true, "description" => "example", "definition" => { "schema_version" => 1, "nodes" => [ { "id" => "trigger", "type" => "trigger_manual" }, { "id" => "create_reports", "type" => "create_folder", "config" => { "destinations" => [ "reports/" ] } } ], "edges" => [ { "from" => "trigger", "to" => "create_reports" } ] }, "application_actions" => "example", "destination_replace_from" => "example", "destination_replace_to" => "example", "destinations" => [ "destination" ], "disabled" => true, "exclude_pattern" => "path/to/exclude/*", "import_urls" => [ { "name" => "users.json", "url" => "https://example.com/users", "method" => "post", "headers" => { "Content-Type" => "application/json" }, "content" => { "group" => "support" } } ], "inbound_email_address" => "example-automation-abc123@inbox.files.com", "flatten_destination_structure" => true, "group_ids" => [ 1, 2 ], "ignore_locked_folders" => true, "interval" => "week", "last_modified_at" => "2000-01-01T01:00:00Z", "legacy_folder_matching" => false, "name" => "example", "original_automation_id" => 1, "overwrite_files" => true, "path" => "example", "path_time_zone" => "Eastern Time (US & Canada)", "version" => 1, "recurring_day" => 25, "recurring_days" => [ 1, 15 ], "schedule_id" => 1, "retry_on_failure_interval_in_minutes" => 60, "retry_on_failure_number_of_attempts" => 10, "schedule" => { "days_of_week" => [ 0, 2, 4 ], "times_of_day" => [ "06:30", "14:30" ], "time_zone" => "Eastern Time (US & Canada)" }, "human_readable_schedule" => "Triggered every Monday, Wednesday at 6:30 AM,\n  2:30 PM Eastern Time (US & Canada) TZ", "schedule_days_of_week" => [ 0, 2, 4 ], "schedule_interval_minutes" => 15, "schedule_times_of_day" => [ "06:30", "14:30" ], "schedule_time_zone" => "Eastern Time (US & Canada)", "source" => "example", "shared_trigger_user_ids" => [ 1 ], "shared_trigger_group_ids" => [ 1 ], "shared_trigger_partner_ids" => [ 1 ], "sync_ids" => [ 1, 2 ], "trigger_actions" => [ "create" ], "trigger" => "daily", "user_id" => 1, "user_ids" => [ 1, 2 ], "value" => { "limit" => "1" }, "webhook_url" => "https://app.files.com/api/webhooks/abc123", "holiday_region" => "us_dc" }
    end

    params do
      requires :id, type: Integer
      optional :items, type: [ Hash ]
    end
    post "/api/rest/v1/automations/:id/manual_run" do
      status 204
      body false
    end
  end
end
