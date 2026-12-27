# SPDX-FileCopyrightText: 2020 John Colagioia <john@colagioia.net>
#
# SPDX-License-Identifier: AGPL-3.0-or-later

# frozen_string_literal: true

# Code for the citation inline tag
class ChartInlineTag < Liquid::Tag
  def initialize(tag_name, text, parse_context)
    super
    params = text.split '|'
    @chart_name = params[0]
    @alt_text = params[1]
    @chart_x = 740
    @chart_y = params[2]
    @chart_config = params[3]
  end

  def render(_context)
    cid = @chart_name
    cid.gsub!('-', '')

    return <<HERE
<div markdown="0" width="#{@chart_x}" height="#{@chart_y}">
  <canvas id="#{@chart_name}" border="2px" width="#{@chart_x}" height="#{@chart_y}">
    #{@alt_text}
  </canvas>
</div>

<script>
  const ctx_#{cid} = document.getElementById('#{@chart_name}');
  new Chart(ctx_#{cid}, #{@chart_config});
</script>
HERE
  end
end
Liquid::Template.register_tag('chart', ChartInlineTag)
