# SPDX-FileCopyrightText: 2020 John Colagioia <john@colagioia.net>
#
# SPDX-License-Identifier: AGPL-3.0-or-later

# frozen_string_literal: true

module Jekyll
  class Mermaid < Liquid::Block
    def initialize(tag_name, markup, tokens)
      super
    end

    def render(context)
      @config = context.registers[:site].config['mermaid']
      "<script src=\"#{@config['src']}\"></script>"\
      "<div class=\"mermaid\" markdown=\"0\">#{super}</div>"
    end
  end
end

Liquid::Template.register_tag('mermaid', Jekyll::Mermaid)
