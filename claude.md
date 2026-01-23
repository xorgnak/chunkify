# Chunkify

Short description
-----------------
Chunkify is a small Ruby gem that deterministically splits large texts into predictable chunk sizes. It's useful for preparing long documents for processing by NLP models, batching work, or chunk-based indexing.

Key features
------------
- Split text into fixed-size chunks or a best-effort chunking policy
- Simple, dependency-free API
- Support for iterating over chunks or returning an array
- Configurable default chunk size and calibration helper

Installation
------------
Install the gem:

    gem install chunkify

or add to your Gemfile:

    gem "chunkify"

Usage
-----
Basic usage — get an array of chunks:

    require 'chunkify'

    chunks = Chunkify.split("... a very large text ...")

Iterate over chunks with a block:

    Chunkify.split("... a very large text ...") do |chunk|
      puts "CHUNK: \\#{chunk}"
    end

Configure chunk size (bytes/characters depending on input expectations):

    Chunkify.size = 1024

Calibrate chunk size from a representative string (uses 2 ** token length heuristic):

    Chunkify.size!("A size calibration string.")

Examples
--------
- Prepare a document for embedding/semantic search by splitting into 1k-character chunks.
- Batch long texts for streaming processing where you need predictable piece sizes.

API
---
- Chunkify.split(text) -> Array[String]
  - If given a block, yields each chunk instead of returning the array.
- Chunkify.size -> Integer
  - Configurable default chunk size.
- Chunkify.size!(example_string) -> Integer
  - Calibrates size using a heuristic based on example_string, returning the computed size.

Notes
-----
- The gem aims to be predictable and simple rather than language-aware; for better semantic-aware splitting consider combining with sentence/tokenizers before chunking.
- The exact chunking semantics are intentionally straightforward: deterministic splitting by size with optional calibration.

Contributing
------------
PRs and issues are welcome. Please follow repository guidelines and include tests for new behavior.

License
-------
This project is licensed under the MIT License. See LICENSE.txt in the repository for details.

Maintainer
----------
Repository: https://github.com/xorgnak/chunkify
