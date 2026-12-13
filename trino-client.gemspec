require File.expand_path "lib/trino/client/version", File.dirname(__FILE__)

Gem::Specification.new do |gem|
  gem.name          = "trino-client"
  gem.version       = Trino::Client::VERSION

  gem.authors       = ["Sadayuki Furuhashi"]
  gem.email         = ["sf@treasure-data.com"]
  gem.description   = "Trino client library"
  gem.summary       = "Trino client library"
  gem.homepage      = "https://github.com/treasure-data/trino-client-ruby"
  gem.license       = "Apache-2.0"

  gem.files = Dir["lib/**/*.rb"]
  gem.executables   = gem.files.grep(%r{^bin/}).map { |f| File.basename(f) }
  gem.require_paths = ["lib"]

  gem.required_ruby_version = ">= 3.2.0"

  gem.add_dependency "faraday", ">= 1", "< 3"
  gem.add_dependency "faraday-gzip", ">= 1"
  gem.add_dependency "faraday-follow_redirects", ">= 0.3"
  gem.add_dependency "msgpack", [">= 1.5.1"]

  if Gem::Version.new(RUBY_VERSION) >= Gem::Version.new("3.4")
    gem.add_dependency("base64")
  end

end
