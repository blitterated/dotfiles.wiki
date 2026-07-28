#! /usr/bin/ruby

# mkczsrcattrtr.rb
#
# Make (mk) chezmoi (cz) source (src) attribute (attr) table rows (tr).
#
# This script generates Markdown table rows of chezmoi source attributes.
# It was used to generate the Markdown table in the "File Permissions Table"
# section of "Switch to chezmoi.md".

SourceAttrs = [ "private_", "readonly_", "executable_", "dot_" ].freeze

LongForms = { 0 => "---", 4 => "r--", 5 => "r-x", 6 => "rw-", 7 => "rwx" }.freeze

def filter_and_sort(files)
  rgx = /\.?test(\d{2})/
  files.select { |fn| fn =~ rgx }.sort_by { |fn| fn.match(rgx)[1].to_i }
end

def make_chezmoi_source_attribute_table_rows(files)

  filter_and_sort(files).each do |fname|
    src_fname = File.read(fname) # test file's contents are its source file name.
    mode = File.stat(fname).mode.to_s(8)[-3..-1]
    perms = mode.chars.map { |n| LongForms[n.to_i] }.join

    sa_cells = SourceAttrs.map do |sa_prefix|
      if src_fname.include?(sa_prefix)
        "<td><strong>X</strong></td>" else
        "<td>&nbsp;</td>" end
    end

    ind = ' ' * 2

    tbl_cells = (sa_cells + [
      "<td><code>#{perms}</code></td>",
      "<td>#{mode}</td>",
      "<td><code>#{fname}</code></td>",
      "<td><code>#{src_fname}</code></td>"
    ]).join("\n#{ind*3}")

    puts [
      "#{ind*2}<tr>",
      "#{ind}#{tbl_cells}",
      "</tr>"
    ].join("\n#{ind*2}")
  end
end

make_chezmoi_source_attribute_table_rows Dir.glob("{*,.*}")
