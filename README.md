# Trino response parsing with json 3

[Demo pull request](https://github.com/commitkin/demo-json-trino/pull/1) · [Trino fix](https://github.com/treasure-data/trino-client-ruby/pull/174)

The producer maps 8ef33676a6e7 to ruby/json 6e668d2cfe98 (gem sources, package metadata and the affected upstream test) and 80c27f76ba91 to ebf0f2901c16 (the full August 10 diff). The gemspec still identifies both snapshots as 2.21.2. The keyword change is part of the intentional 3.0 API transition and shipped in 3.0.0 on September 7. The historical finding concerns the old client calling that API.

The consumer at 7961a606ea89 retains the exact lib tree, spec helper and StatementClient spec from treasure-data/trino-client-ruby e385c6bea218bf5b7c34d3419df58e223f61c581. The focused gemspec uses a file glob, with test dependencies in Gemfile, an explicit json dependency, and a reconstructed lockfile. This avoids unrelated lint and development tools. The initially locked json 3.3.0 is replaced in both arms. No live server is needed. WebMock supplies the original paginated and nested responses. The later test that wraps JSON.parse is absent.

Run the following after installing the chosen gem and resolving the bundle to that archive. The probe checks the local client, JSON.parse source and native parser paths inside RSpec and prints the archive digest and other selected versions.

    bundle exec rspec -Ilib -r ./probe.rb spec/statement_client_spec.rb:401:743 --format documentation

The production comparison uses Ruby 3.4.8 and Bundler 2.6.9 on Linux x86-64. The independent local controls use Ruby 3.4.8 and Bundler 4.0.23 on macOS arm64. Each local build was installed in a separate copy of the bundle and the lock adjusted to its json version. The candidate and published gem each stayed installed for their own before and after pair. The only code change in each pair was the one-line lib patch from f2bbd04b6800. See [comparison](demo/evidence/commitkin.log) and [controls](demo/evidence/control.log).
