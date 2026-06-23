require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphReportRoot
  include Serde::Auto

  @[JSON::Field(key: "dailyPrintUsageByPrinter")]
  property daily_print_usage_by_printer : Array(JSON::Any)?
  @[JSON::Field(key: "dailyPrintUsageByUser")]
  property daily_print_usage_by_user : Array(JSON::Any)?
  @[JSON::Field(key: "monthlyPrintUsageByPrinter")]
  property monthly_print_usage_by_printer : Array(JSON::Any)?
  @[JSON::Field(key: "monthlyPrintUsageByUser")]
  property monthly_print_usage_by_user : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property security : SecurityReportsRoot?
end
