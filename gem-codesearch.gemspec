Gem::Specification.new do |s|
  s.name = 'gem-codesearch'
  s.version = '0.3'
  s.date = '2016-07-29'
  s.author = 'Tanaka Akira'
  s.email = 'akr@fsij.org'
  s.required_ruby_version = '>= 2.2.0'
  s.add_runtime_dependency 'rubygems-mirror', '~> 1.0', '>= 1.0.1'
  s.add_runtime_dependency 'rake', '~> 10.4', '>= 10.4.2'
  s.add_development_dependency 'builder', '~> 3.2', '>= 3.2.2'
  s.add_development_dependency 'test-unit', '~> 3.0', '>= 3.0.8'
  s.add_development_dependency 'mcp', '~> 1.9'
  s.add_development_dependency 'rack', '~> 3.0'
  s.executables << 'gem-codesearch-setup'
  s.executables << 'gem-codesearch'
  s.files = %w[
    .gitignore
    LICENSE
    README.md
    Rakefile
    bin/gem-codesearch
    bin/gem-codesearch-setup
    config.ru
    gem-codesearch.gemspec
    lib/gem_codesearch/mcp_app.rb
    skills/gem-codesearch/SKILL.md
  ]
  s.test_files = %w[
    test/test_all.rb
    test/test_bin.rb
    test/test_clean_vendored.rb
    test/test_mcp_app.rb
    test/test_search.rb
  ]
  s.homepage = 'https://github.com/akr/gem-codesearch'
  s.license = 'MIT'
  s.summary = 'Set up a full text code search engine for rubygems mirror'
  s.description = <<'End'
gem-codesearch sets up a full text code search engine for rubygems mirror.
It use rubygems-mirror to mirror rubygems and
"Code Search" (https://github.com/google/codesearch) for search engine.
End
end
