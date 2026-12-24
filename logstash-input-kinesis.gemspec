# coding: utf-8
version = File.read(File.expand_path(File.join(File.dirname(__FILE__), "VERSION"))).strip

Gem::Specification.new do |spec|
  spec.name          = "logstash-input-kinesis"
  spec.version       = version
  spec.authors       = ["Brian Palmer"]
  spec.email         = ["brian@codekitchen.net"]
  spec.summary       = "Receives events through an AWS Kinesis stream"
  spec.description   = %q{This gem is a logstash plugin required to be installed on top of the Logstash core pipeline using $LS_HOME/bin/plugin install gemname. This gem is not a stand-alone program}
  spec.homepage      = "https://github.com/logstash-plugins/logstash-input-kinesis"
  spec.licenses      = ['Apache-2.0']

  spec.files         = Dir['lib/**/*','spec/**/*','vendor/**/*','*.gemspec','*.md','CONTRIBUTORS','Gemfile','LICENSE','NOTICE.TXT','VERSION']
  spec.test_files    = spec.files.grep(%r{^(test|spec|features)/})
  spec.require_paths = ['lib', 'vendor/jar-dependencies/runtime-jars']

  # Special flag to let us know this is actually a logstash plugin
  spec.metadata      = { "logstash_plugin" => "true", "logstash_group" => "input" }

  spec.platform      = 'java'

  spec.add_runtime_dependency 'logstash-core', '>= 8.9.0'

  spec.requirements << "jar 'software.amazon.kinesis:amazon-kinesis-client', '2.7.3'"
  spec.requirements << "jar 'software.amazon.awssdk:sts', '2.33.0'"

  spec.requirements << "jar 'com.fasterxml.jackson.core:jackson-core', '2.23.1'"
  spec.requirements << "jar 'com.fasterxml.jackson.core:jackson-databind', '2.23.1'"
  spec.requirements << "jar 'com.fasterxml.jackson.core:jackson-annotations', '2.23'"
  spec.requirements << "jar 'com.fasterxml.jackson.dataformat:jackson-dataformat-cbor', '2.23.1'"
  spec.requirements << "jar 'io.github.classgraph:classgraph', '4.8.201'"
  spec.requirements << "jar 'com.github.luben:zstd-jni', '1.6.0-1'"
  spec.requirements << "jar 'com.google.guava:guava', '33.7.2-jre'"
  spec.requirements << "jar 'com.squareup.wire:wire-runtime', '7.2.2'"
  spec.requirements << "jar 'com.squareup.wire:wire-runtime-jvm', '7.2.2'"
  spec.requirements << "jar 'com.squareup.wire:wire-compiler', '7.2.2'"
  spec.requirements << "jar 'com.squareup.wire:wire-kotlin-generator', '7.2.2'"
  spec.requirements << "jar 'com.squareup.wire:wire-swift-generator', '7.2.2'"
  spec.requirements << "jar 'org.apache.kafka:kafka-clients', '4.4.0'"
  spec.requirements << "jar 'org.json:json', '20260719'"
  spec.requirements << "jar 'at.yawk.lz4:lz4-java', '1.12.1'"
  spec.requirements << "jar 'org.xerial.snappy:snappy-java', '1.1.10.13'"
  spec.requirements << "jar 'io.netty:netty-buffer', '4.1.142.Final'"
  spec.requirements << "jar 'io.netty:netty-codec', '4.1.142.Final'"
  spec.requirements << "jar 'io.netty:netty-codec-http', '4.1.142.Final'"
  spec.requirements << "jar 'io.netty:netty-codec-http2', '4.1.142.Final'"
  spec.requirements << "jar 'io.netty:netty-common', '4.1.142.Final'"
  spec.requirements << "jar 'io.netty:netty-handler', '4.1.142.Final'"
  spec.requirements << "jar 'io.netty:netty-resolver', '4.1.142.Final'"
  spec.requirements << "jar 'io.netty:netty-transport', '4.1.142.Final'"
  spec.requirements << "jar 'io.netty:netty-transport-native-unix-common', '4.1.142.Final'"

  spec.add_runtime_dependency "logstash-core-plugin-api", ">= 1.60", "<= 2.99"

  spec.add_development_dependency 'logstash-devutils'
  spec.add_development_dependency 'jar-dependencies', '~> 0.4'
  spec.add_development_dependency "logstash-codec-json"
end