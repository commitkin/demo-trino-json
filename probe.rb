require "json"
require "trino-client"
require "digest"
spec = Gem.loaded_specs.fetch("json")
puts RUBY_DESCRIPTION
puts JSON.method(:parse).source_location.inspect
puts JSON.method(:parse).parameters.inspect
puts Trino::Client::StatementClient.instance_method(:initialize).source_location.inspect
abort unless Trino::Client::StatementClient.instance_method(:initialize).source_location.first.start_with?(File.expand_path("lib/"))
abort unless JSON.method(:parse).source_location.first.start_with?(spec.full_gem_path + "/")
parser = $LOADED_FEATURES.find { |f| f.match?(%r{/json/ext/parser\.(so|bundle)$}) }
puts parser
abort unless [spec.full_gem_path, spec.extension_dir].any? { |dir| parser.start_with?(dir + "/") }
puts "archive #{Digest::SHA256.file(File.join(File.dirname(spec.full_gem_path, 2), "cache", spec.file_name))}"
puts Bundler.load.specs.reject { |s| s.name == "json" }.map(&:full_name).sort.join(" ")
