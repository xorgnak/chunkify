# frozen_string_literal: true

require_relative "chunkify/version"

module Chunkify
  class Error < StandardError; end

  @@SIZE = 1024

  def self.size! input
    @@SIZE = 2 ** input.split(" ").length
  end
  
  def self.size= s
    @@SIZE = s
  end

  def self.size
    @@SIZE
  end
  
  def self.split text, &b
    if !block_given?
      b = lambda { |e| e }
    end
    chunk = []
    paragraphs = text.split(/\n\n+/)
    current_chunk = ""
    paragraphs.each do |para|
      if current_chunk.length + para.length > Chunkify.size && !current_chunk.empty?
        chunk << b.call(current_chunk)
        current_chunk = para
      else
        current_chunk += (current_chunk.empty? ? "" : "\n\n") + para
      end
    end
    chunk << b.call(current_chunk) unless current_chunk.empty?
  end
end
