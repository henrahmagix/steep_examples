# frozen_string_literal: true

require "steep/rake_task"
Steep::RakeTask.new

require "rspec/core/rake_task"
RSpec::Core::RakeTask.new(:spec)

task default: %i[spec steep:check steep:stats]
