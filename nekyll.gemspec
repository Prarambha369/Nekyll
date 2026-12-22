# coding: utf-8
# frozen_string_literal: true

Gem::Specification.new do |spec|
  spec.name = "nekyll"
  spec.version = "0.1.0"
  spec.authors = ["Prarambha369"]

  spec.summary = "A minimal Jekyll theme inspired by the colors of Nepal."
  spec.homepage = "https://github.com/Prarambha369/Nekyll"
  spec.license = "MIT"

  spec.files = `git ls-files -z`.split("\x0").select { |f| f.match(%r!^(assets|_layouts|_includes|_sass|LICENSE|README|_config\.yml|404\.md)!i) }

  spec.add_runtime_dependency "jekyll", ">= 3.9.0"

  spec.add_development_dependency "bundler"
end
