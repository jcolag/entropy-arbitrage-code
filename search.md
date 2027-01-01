---
layout: page
permalink: /search/
---

<!--
SPDX-FileCopyrightText: 2020 John Colagioia <john@colagioia.net>

SPDX-License-Identifier: AGPL-3.0-or-later
-->

<div id="search-modal" markdown="0">
  <div>
    <img class="fa-spin spinner" src="/blog/assets/jc.svg">
    <br>
    Please Wait
    <noscript>
      <hr>
      <p style="font-size: 0.6em;">
        Actually, search won't work without JavaScript enabled, nor will
        this modal box ever go away, so maybe don't wait&hellip;
      </p>
    </noscript>
  </div>
</div>
<h1 id="headline">Search</h1>
<div id="search-container" markdown="0">
  <input
    autofocus
    id="search-input"
    placeholder="🔍 Search..."
    type="search"
  >
  <ul id="results-container"></ul>
</div>

<script
  src="/blog/js/simple-jekyll-search.js"
  type="text/javascript"
>
</script>

<script type="text/javascript">
SimpleJekyllSearch({
  searchInput: document.getElementById('search-input'),
  resultsContainer: document.getElementById('results-container'),
  json: '/blog/search.json'
});
var search = document.getElementById('search-input');
var string = window.location.href.split('?');
search.value = string.length > 1 ? decodeURI(string[1]) : '';
search.focus();
window.addEventListener("load", (e) => {
  var modal = document.getElementById('search-modal');
  modal.style.display = 'none';
});
</script>
