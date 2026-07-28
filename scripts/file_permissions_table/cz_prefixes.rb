#! /usr/bin/ruby

# cz_prefixes.rb
#
# This script was intended to automate testing of chezmoi's source
# attribute filename prefixes because the order in which they appear
# in the filename matters. I'm not sure why.
#
# Most of the work was done in pry, and the understanding of the
# correct ordering was gleaned before this script was finished.
# I haven't found a reason to complete it yet, but it's good for
# refreshing the memory.

# These are in the correct order
SourceAttrs = [ "private", "readonly", "executable", "dot" ]

HomeFileFilter   = /\.?test(\d{2})/
SourceFileFilter = /.*?test(\d{2})/

def filter_and_sort(filter, path)
  Dir.glob("{*,.*}", base: path)
     .select  { |fn| fn =~ filter }
     .sort_by { |fn| fn.match(filter)[1].to_i }
end

def remove_test_files(filter, path)
  files = filter_and_sort(filter, path)
          .map { |fn| "#{path}/#{fn}" }

  files.each do |fn|
    puts "  Delete `#{fn}`"
    # TODO: Delete the files
  end
end

def remove_test_files_from_home
  home_path = Dir.home
  puts "home_path: #{home_path}"
  remove_test_files(HomeFileFilter, home_path)
end

def remove_test_files_from_source_path(source_path)
  puts "source_path: #{source_path}"
  remove_test_files(SourceFileFilter, source_path)
end

def log_combinations(combinations)
  puts "All combinations"
  combinations.each.with_index do |combo, idx|
    puts "  #{"%2i" % idx}: [ #{combo.join(", ")} ]"
  end
end

def log_permutations(combination, permutations)
  puts "Combination: [ #{combination.join(", ")} ]"
  permutations.each.with_index do |permu, idx|
  end
end

def run_permutations(permutations, source_path)
  permutations.each.with_index do |satts, idx|
    # This handles the case with zero source attribute prefixes.
    src_attr_prefix = satts.length > 0 ? "#{satts.join("_")}_" : ""
    test_fname = "#{src_attr_prefix}test#{"%02i" % idx}"
    test_fpath = "#{source_path}/#{test_fname}"

    puts "  Permutation \##{"%2i" % (idx+1)}: [ #{satts.join(", ")} ] => `#{test_fname}`"

#    File.open(test_fpath, "w") { |tf| tf.write(test_fpath) }
  end
end

def run_combinations(source_path)
  combinations = (0..4).sum([]) { |n| SourceAttrs.combination(n).to_a }
  log_combinations(combinations)

  combinations.each.with_index do |combo, idx|
    permutations = combo.permutation(combo.length).to_a
    log_permutations combo, permutations
    run_permutations permutations, source_path
  end
end

def go!
  source_path = `chezmoi source-path`.chomp

  remove_test_files_from_home
  remove_test_files_from_source_path source_path

  run_combinations source_path
end

go!
