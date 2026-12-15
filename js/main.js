/*! Portal Data Agregat Kota Jambi (2023-2025) — Vanilla JS */
'use strict';

(function () {
  var HEADER_OFFSET = 72;
  var PALETTE = [
    '#00d4aa', '#4ea8ff', '#f5b942', '#a78bfa', '#ff7b7b',
    '#34d399', '#38bdf8', '#fb923c', '#f472b6', '#94a3b8'
  ];

  function fmtNum(val) {
    return new Intl.NumberFormat('id-ID').format(Math.round(Number(val) || 0));
  }

  function fmtPct(val, withSign) {
    var num = Number(val) || 0;
    var formatted = new Intl.NumberFormat('id-ID', {
      minimumFractionDigits: 2,
      maximumFractionDigits: 2
    }).format(num);
    if (withSign && num > 0) return '+' + formatted + '%';
    return formatted + '%';
  }

  function escHtml(str) {
    return String(str)
      .replace(/&/g, '&amp;')
      .replace(/</g, '&lt;')
      .replace(/>/g, '&gt;')
      .replace(/"/g, '&quot;');
  }

  function initNavToggle() {
    var toggle = document.getElementById('nav-toggle');
    var nav = document.getElementById('nav');
    if (!toggle || !nav) return;

    toggle.addEventListener('click', function () {
      var open = nav.classList.toggle('open');
      toggle.classList.toggle('open', open);
      toggle.setAttribute('aria-expanded', open ? 'true' : 'false');
    });

    nav.addEventListener('click', function (e) {
      if (e.target.closest('a')) {
        nav.classList.remove('open');
        toggle.classList.remove('open');
        toggle.setAttribute('aria-expanded', 'false');
      }
    });
  }

  function initSmoothScroll() {
    document.querySelectorAll('a[href^="#"]').forEach(function (link) {
      link.addEventListener('click', function (e) {
        var href = link.getAttribute('href');
        if (!href || href === '#') return;
        var target = document.querySelector(href);
        if (!target) return;
        e.preventDefault();
        var top = target.getBoundingClientRect().top + window.pageYOffset - HEADER_OFFSET + 8;
        window.scrollTo({ top: top, behavior: 'smooth' });
        history.pushState(null, '', href);
      });
    });
  }

  function initScrollSpy() {
    var links = Array.prototype.slice.call(document.querySelectorAll('.site-nav a[href^="#"]'));
    if (!links.length) return;
    var sections = links.map(function (a) {
      return document.querySelector(a.getAttribute('href'));
    }).filter(Boolean);
    if (!sections.length || !('IntersectionObserver' in window)) return;

    function setActive(id) {
      links.forEach(function (a) {
        a.classList.toggle('active', a.getAttribute('href') === '#' + id);
      });
    }

    var observer = new IntersectionObserver(function (entries) {
      entries.forEach(function (entry) {
        if (entry.isIntersecting) {
          setActive(entry.target.id);
        }
      });
    }, { rootMargin: '-' + (HEADER_OFFSET + 8) + 'px 0px -55% 0px', threshold: 0 });

    sections.forEach(function (s) { observer.observe(s); });
  }

  function initReveal() {
    var items = document.querySelectorAll('.reveal');
    if (!items.length) return;
    if (!('IntersectionObserver' in window)) {
      items.forEach(function (el) { el.classList.add('visible'); });
      return;
    }
    var observer = new IntersectionObserver(function (entries) {
      entries.forEach(function (entry) {
        if (entry.isIntersecting) {
          entry.target.classList.add('visible');
          observer.unobserve(entry.target);
        }
      });
    }, { threshold: 0.08 });
    items.forEach(function (el) { observer.observe(el); });
  }

  function initHeaderShadow() {
    var header = document.querySelector('.site-header');
    if (!header) return;
    window.addEventListener('scroll', function () {
      header.classList.toggle('scrolled', window.pageYOffset > 8);
    }, { passive: true });
  }

  function initContactForm() {
    var form = document.getElementById('contact-form');
    if (!form) return;
    var statusEl = document.getElementById('form-status');
    var submitBtn = document.getElementById('contact-submit');

    function setStatus(msg, ok) {
      if (!statusEl) return;
      statusEl.textContent = msg;
      statusEl.className = 'form-status' + (ok === null ? ' is-sending' : ok ? ' is-success' : ' is-error');
    }

    form.addEventListener('submit', function (e) {
      e.preventDefault();
      if (!form.reportValidity()) {
        setStatus('Mohon lengkapi field yang wajib diisi.', false);
        return;
      }
      var payload = Object.fromEntries(new FormData(form).entries());
      submitBtn.disabled = true;
      submitBtn.textContent = 'Mengirim…';
      setStatus('Sedang mengirim pesan…', null);

      fetch('api/contact.php', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(payload)
      })
        .then(function (r) { return r.json().catch(function () { return null; }); })
        .then(function (r) {
          if (r && r.success) {
            setStatus(r.message || 'Pesan berhasil dikirim!', true);
            form.reset();
          } else {
            setStatus((r && r.message) || 'Gagal mengirim pesan. Silakan coba lagi.', false);
          }
        })
        .catch(function () {
          setStatus('Terjadi kesalahan jaringan. Silakan coba lagi.', false);
        })
        .finally(function () {
          submitBtn.disabled = false;
          submitBtn.textContent = 'Kirim Pesan';
        });
    });
  }

  /* ================================================================
   * Canvas Chart Helpers (Zero-Dependency, HiDPI + Hover Tooltips)
   * ================================================================ */
  function setupCanvas(canvas, heightCss) {
    var dpr = Math.min(window.devicePixelRatio || 1, 2);
    var parent = canvas.parentElement;
    var widthCss = Math.max(280, parent ? parent.clientWidth : 600);
    canvas.style.width = widthCss + 'px';
    canvas.style.height = heightCss + 'px';
    canvas.width = Math.round(widthCss * dpr);
    canvas.height = Math.round(heightCss * dpr);
    var ctx = canvas.getContext('2d');
    ctx.setTransform(dpr, 0, 0, dpr, 0, 0);
    ctx.clearRect(0, 0, widthCss, heightCss);
    return { ctx: ctx, width: widthCss, height: heightCss };
  }

  function bindTooltip(canvas, tooltipEl, getHitboxes) {
    if (canvas._tooltipBound) return;
    canvas._tooltipBound = true;

    canvas.addEventListener('mousemove', function (e) {
      var rect = canvas.getBoundingClientRect();
      var mx = e.clientX - rect.left;
      var my = e.clientY - rect.top;
      var boxes = getHitboxes() || [];
      var hit = null;

      for (var i = 0; i < boxes.length; i++) {
        var b = boxes[i];
        if (b.type === 'circle') {
          var dx = mx - b.cx;
          var dy = my - b.cy;
          var dist = Math.sqrt(dx * dx + dy * dy);
          if (dist <= b.rOuter && dist >= b.rInner) {
            var ang = Math.atan2(dy, dx);
            if (ang < -Math.PI / 2) ang += Math.PI * 2;
            if (ang >= b.startAngle && ang <= b.endAngle) {
              hit = b;
              break;
            }
          }
        } else if (mx >= b.x && mx <= b.x + b.w && my >= b.y && my <= b.y + b.h) {
          hit = b;
          break;
        }
      }

      if (!hit) {
        tooltipEl.hidden = true;
        canvas.style.cursor = 'default';
        return;
      }

      canvas.style.cursor = 'pointer';
      tooltipEl.innerHTML = '<strong>' + escHtml(hit.title) + '</strong>' +
        hit.lines.map(function (ln) { return '<div>' + escHtml(ln) + '</div>'; }).join('');
      tooltipEl.hidden = false;

      var left = mx + 14;
      var top = my - 10;
      if (left + tooltipEl.offsetWidth > rect.width - 8) {
        left = Math.max(8, mx - tooltipEl.offsetWidth - 14);
      }
      if (top + tooltipEl.offsetHeight > rect.height - 8) {
        top = Math.max(8, rect.height - tooltipEl.offsetHeight - 8);
      }
      tooltipEl.style.left = left + 'px';
      tooltipEl.style.top = Math.max(8, top) + 'px';
    });

    canvas.addEventListener('mouseleave', function () {
      tooltipEl.hidden = true;
      canvas.style.cursor = 'default';
    });
  }

  function shortLabel(str, maxLen) {
    if (!str) return '';
    return str.length > maxLen ? str.slice(0, maxLen - 1) + '…' : str;
  }

  function fmtCompact(val, isPercent) {
    if (isPercent) return val.toFixed(1) + '%';
    if (val >= 1000000) return (val / 1000000).toFixed(1) + ' jt';
    if (val >= 1000) return (val / 1000).toFixed(0) + ' rb';
    return String(Math.round(val));
  }

  /* ================================================================
   * Dashboard Controller
   * ================================================================ */
  function initAgregatDashboard() {
    var controls = document.getElementById('agregat-controls');
    if (!controls || !window.__INITIAL_AGREGAT__) return;

    var state = {
      category: 'jenis_kelamin',
      wilayah: '1571',
      compare: '',
      year: 2025,
      barMode: 'value',
      districtMetric: 'year',
      topN: 12,
      searchMetric: '',
      tableFilter: '',
      sortCol: null,
      sortDir: 'desc',
      data: window.__INITIAL_AGREGAT__,
      abortCtrl: null,
      hitboxes: {
        comparison: [],
        donut: [],
        trend: [],
        districts: []
      }
    };

    var elWilayah = document.getElementById('select-wilayah');
    var elCompare = document.getElementById('select-compare');
    var elSearchMetric = document.getElementById('input-search-metric');
    var elTopN = document.getElementById('select-top-n');
    var elPekerjaanBox = document.getElementById('pekerjaan-filter-box');
    var elTableFilter = document.getElementById('table-filter');
    var elLoading = document.getElementById('loading-indicator');
    var elContextSummary = document.getElementById('context-summary');

    var canvasComp = document.getElementById('chart-comparison');
    var canvasDonut = document.getElementById('chart-donut');
    var canvasTrend = document.getElementById('chart-trend');
    var canvasDist = document.getElementById('chart-districts');

    bindTooltip(canvasComp, document.getElementById('tooltip-comparison'), function () { return state.hitboxes.comparison; });
    bindTooltip(canvasDonut, document.getElementById('tooltip-donut'), function () { return state.hitboxes.donut; });
    bindTooltip(canvasTrend, document.getElementById('tooltip-trend'), function () { return state.hitboxes.trend; });
    bindTooltip(canvasDist, document.getElementById('tooltip-districts'), function () { return state.hitboxes.districts; });

    function getChartItems() {
      var items = (state.data && state.data.items) ? state.data.items.slice() : [];
      if (state.category === 'pekerjaan') {
        if (state.searchMetric) {
          var q = state.searchMetric.toLowerCase();
          items = items.filter(function (it) { return it.label.toLowerCase().indexOf(q) !== -1; });
        }
        return items.slice(0, Math.min(state.topN, 20));
      }
      return items;
    }

    function renderContextAndAnalyses() {
      var d = state.data;
      var reg = d.region;
      var cmp = d.compare_region;
      var ctxHtml = 'Menampilkan <strong>' + escHtml(d.category.label) + '</strong> · Wilayah: <strong>' +
        escHtml(reg.wilayah) + '</strong> (' + fmtNum(reg.totals[2023]) + ' → ' + fmtNum(reg.totals[2024]) + ' → ' +
        fmtNum(reg.totals[2025]) + ', <strong>' + fmtPct(reg.growth_23_25, true) + '</strong>)';
      if (cmp) {
        ctxHtml += ' vs <strong>' + escHtml(cmp.wilayah) + '</strong> (' + fmtNum(cmp.totals[state.year]) + ' pada ' + state.year + ')';
      }
      elContextSummary.innerHTML = ctxHtml;

      elPekerjaanBox.hidden = state.category !== 'pekerjaan';

      var analysisGrid = document.getElementById('analysis-grid');
      analysisGrid.innerHTML = (d.analyses || []).map(function (a) {
        return '<article class="analysis-card tone-' + escHtml(a.tone) + '">' +
          '<div class="analysis-head"><h3>' + escHtml(a.title) + '</h3>' +
          '<span class="analysis-badge">' + escHtml(a.badge) + '</span></div>' +
          '<p>' + escHtml(a.text) + '</p></article>';
      }).join('');
    }

    function renderComparisonBarChart() {
      var items = getChartItems();
      var d = state.data;
      var cmp = d.compare_region;
      var isPct = state.barMode === 'percent';
      var titleEl = document.getElementById('bar-chart-title');
      var subEl = document.getElementById('bar-chart-subtitle');
      var legendEl = document.getElementById('legend-comparison');

      var series;
      if (cmp) {
        titleEl.textContent = 'Perbandingan Wilayah: ' + d.region.wilayah + ' vs ' + cmp.wilayah + ' (' + state.year + ')';
        subEl.textContent = isPct
          ? 'Membandingkan persentase komposisi antar dua wilayah pada tahun ' + state.year + '.'
          : 'Membandingkan jumlah penduduk antar dua wilayah pada tahun ' + state.year + '.';
        series = [
          { name: d.region.wilayah + ' (' + state.year + ')', color: '#00d4aa', key: 'A' },
          { name: cmp.wilayah + ' (' + state.year + ')', color: '#4ea8ff', key: 'B' }
        ];
      } else {
        titleEl.textContent = 'Perbandingan Tahun 2023 vs 2024 vs 2025 — ' + d.region.wilayah;
        subEl.textContent = isPct
          ? 'Komposisi persentase (%) tiap sub-kategori pada 2023, 2024, dan 2025.'
          : 'Jumlah penduduk tiap sub-kategori pada 2023, 2024, dan 2025.';
        series = [
          { name: '2023', color: '#4ea8ff', year: 2023 },
          { name: '2024', color: '#f5b942', year: 2024 },
          { name: '2025', color: '#00d4aa', year: 2025 }
        ];
      }

      legendEl.innerHTML = series.map(function (s) {
        return '<span class="legend-item"><span class="legend-swatch" style="background:' + s.color + '"></span>' + escHtml(s.name) + '</span>';
      }).join('');

      var view = setupCanvas(canvasComp, 320);
      var ctx = view.ctx;
      var w = view.width;
      var h = view.height;
      state.hitboxes.comparison = [];

      if (!items.length) {
        ctx.fillStyle = '#93a1b5';
        ctx.font = '14px system-ui, sans-serif';
        ctx.textAlign = 'center';
        ctx.fillText('Tidak ada data untuk filter ini.', w / 2, h / 2);
        return;
      }

      var pad = { top: 18, right: 16, bottom: 58, left: 60 };
      var plotW = w - pad.left - pad.right;
      var plotH = h - pad.top - pad.bottom;

      var maxVal = 0;
      items.forEach(function (it) {
        series.forEach(function (s) {
          var val = 0;
          if (cmp) {
            var ref = s.key === 'A' ? it : (cmp.items[it.key] || {});
            val = isPct ? (ref['pct_' + state.year] || 0) : (ref['v' + state.year] || 0);
          } else {
            val = isPct ? (it['pct_' + s.year] || 0) : (it['v' + s.year] || 0);
          }
          if (val > maxVal) maxVal = val;
        });
      });
      maxVal = maxVal > 0 ? maxVal * 1.12 : 10;

      // Grid Y
      ctx.font = '11px system-ui, sans-serif';
      ctx.textAlign = 'right';
      ctx.textBaseline = 'middle';
      for (var g = 0; g <= 4; g++) {
        var gy = pad.top + plotH - (plotH * g) / 4;
        var gv = (maxVal * g) / 4;
        ctx.strokeStyle = 'rgba(147, 161, 181, 0.16)';
        ctx.beginPath();
        ctx.moveTo(pad.left, gy);
        ctx.lineTo(pad.left + plotW, gy);
        ctx.stroke();
        ctx.fillStyle = '#93a1b5';
        ctx.fillText(fmtCompact(gv, isPct), pad.left - 8, gy);
      }

      var groupW = plotW / items.length;
      var barW = Math.min(26, Math.max(6, (groupW * 0.72) / series.length));
      var totalBarsW = barW * series.length + (series.length - 1) * 3;

      items.forEach(function (it, idx) {
        var gx = pad.left + idx * groupW + (groupW - totalBarsW) / 2;
        series.forEach(function (s, sIdx) {
          var rawVal, pctVal;
          if (cmp) {
            var ref = s.key === 'A' ? it : (cmp.items[it.key] || {});
            rawVal = ref['v' + state.year] || 0;
            pctVal = ref['pct_' + state.year] || 0;
          } else {
            rawVal = it['v' + s.year] || 0;
            pctVal = it['pct_' + s.year] || 0;
          }
          var displayVal = isPct ? pctVal : rawVal;
          var bh = (displayVal / maxVal) * plotH;
          var bx = gx + sIdx * (barW + 3);
          var by = pad.top + plotH - bh;

          ctx.fillStyle = s.color;
          ctx.beginPath();
          ctx.roundRect ? ctx.roundRect(bx, by, barW, Math.max(bh, 2), [4, 4, 0, 0]) : ctx.rect(bx, by, barW, Math.max(bh, 2));
          ctx.fill();

          state.hitboxes.comparison.push({
            x: bx, y: pad.top, w: barW, h: plotH,
            title: it.label + ' — ' + s.name,
            lines: [
              'Jumlah: ' + fmtNum(rawVal) + ' jiwa',
              'Persentase: ' + fmtPct(pctVal, false)
            ]
          });
        });

        // X label
        ctx.fillStyle = '#cbd5e1';
        ctx.font = '11px system-ui, sans-serif';
        ctx.textAlign = 'center';
        ctx.textBaseline = 'top';
        var lx = pad.left + idx * groupW + groupW / 2;
        var maxChars = items.length > 7 ? 10 : 16;
        ctx.fillText(shortLabel(it.label, maxChars), lx, pad.top + plotH + 10);
      });
    }

    function renderDonutChart() {
      var d = state.data;
      var yr = state.year;
      document.getElementById('donut-chart-title').textContent = 'Komposisi Persentase (' + yr + ')';
      document.getElementById('donut-chart-subtitle').textContent = 'Proporsi sub-kategori di ' + d.region.wilayah + '.';

      var rawItems = (d.items || []).slice().sort(function (a, b) {
        return (b['v' + yr] || 0) - (a['v' + yr] || 0);
      });

      var slices = [];
      var maxSlices = 7;
      var otherVal = 0;
      var total = d.region.totals[yr] || 0;

      rawItems.forEach(function (it, idx) {
        var val = it['v' + yr] || 0;
        if (val <= 0) return;
        if (idx < maxSlices) {
          slices.push({
            label: it.label,
            value: val,
            pct: it['pct_' + yr] || 0,
            color: PALETTE[idx % PALETTE.length]
          });
        } else {
          otherVal += val;
        }
      });

      if (otherVal > 0) {
        slices.push({
          label: 'Kategori Lainnya',
          value: otherVal,
          pct: total > 0 ? (otherVal / total) * 100 : 0,
          color: '#64748b'
        });
      }

      var view = setupCanvas(canvasDonut, 220);
      var ctx = view.ctx;
      var cx = view.width / 2;
      var cy = view.height / 2;
      var rOuter = Math.min(cx, cy) - 10;
      var rInner = rOuter * 0.6;
      state.hitboxes.donut = [];

      var startAngle = -Math.PI / 2;
      slices.forEach(function (sl) {
        var sliceAngle = total > 0 ? (sl.value / total) * Math.PI * 2 : 0;
        var endAngle = startAngle + sliceAngle;
        ctx.beginPath();
        ctx.arc(cx, cy, rOuter, startAngle, endAngle);
        ctx.arc(cx, cy, rInner, endAngle, startAngle, true);
        ctx.closePath();
        ctx.fillStyle = sl.color;
        ctx.fill();

        state.hitboxes.donut.push({
          type: 'circle',
          cx: cx, cy: cy, rInner: rInner, rOuter: rOuter,
          startAngle: startAngle, endAngle: endAngle,
          title: sl.label,
          lines: [
            'Tahun ' + yr + ': ' + fmtNum(sl.value) + ' jiwa',
            'Komposisi: ' + fmtPct(sl.pct, false)
          ]
        });
        startAngle = endAngle;
      });

      ctx.fillStyle = '#eef3f8';
      ctx.font = 'bold 14px system-ui, sans-serif';
      ctx.textAlign = 'center';
      ctx.textBaseline = 'middle';
      ctx.fillText(fmtNum(total), cx, cy - 8);
      ctx.fillStyle = '#93a1b5';
      ctx.font = '11px system-ui, sans-serif';
      ctx.fillText('Total ' + yr, cx, cy + 10);

      var legendEl = document.getElementById('legend-donut');
      legendEl.innerHTML = slices.map(function (sl) {
        return '<li>' +
          '<span class="donut-legend-left">' +
          '<span class="legend-swatch" style="background:' + sl.color + '"></span>' +
          '<span class="donut-legend-name" title="' + escHtml(sl.label) + '">' + escHtml(sl.label) + '</span>' +
          '</span>' +
          '<span class="donut-legend-val">' + fmtPct(sl.pct, false) + '</span>' +
          '</li>';
      }).join('');
    }

    function renderTrendChart() {
      var d = state.data;
      var reg = d.region;
      var cmp = d.compare_region;
      var years = [2023, 2024, 2025];

      var lines = [
        {
          name: reg.wilayah,
          color: '#00d4aa',
          values: years.map(function (y) { return reg.totals[y] || 0; })
        }
      ];
      if (cmp) {
        lines.push({
          name: cmp.wilayah,
          color: '#4ea8ff',
          values: years.map(function (y) { return cmp.totals[y] || 0; })
        });
      }

      document.getElementById('legend-trend').innerHTML = lines.map(function (ln) {
        return '<span class="legend-item"><span class="legend-swatch" style="background:' + ln.color + '"></span>' + escHtml(ln.name) + '</span>';
      }).join('');

      var view = setupCanvas(canvasTrend, 220);
      var ctx = view.ctx;
      var w = view.width;
      var h = view.height;
      state.hitboxes.trend = [];

      var pad = { top: 24, right: 28, bottom: 34, left: 60 };
      var plotW = w - pad.left - pad.right;
      var plotH = h - pad.top - pad.bottom;

      var allVals = [];
      lines.forEach(function (ln) { allVals = allVals.concat(ln.values); });
      var minV = Math.min.apply(null, allVals);
      var maxV = Math.max.apply(null, allVals);
      var span = maxV - minV;
      var yMin = span > 0 ? Math.max(0, minV - span * 0.25) : Math.max(0, minV * 0.9);
      var yMax = span > 0 ? maxV + span * 0.2 : maxV * 1.1 + 10;

      ctx.font = '11px system-ui, sans-serif';
      ctx.textAlign = 'right';
      ctx.textBaseline = 'middle';
      for (var g = 0; g <= 3; g++) {
        var gy = pad.top + plotH - (plotH * g) / 3;
        var gv = yMin + ((yMax - yMin) * g) / 3;
        ctx.strokeStyle = 'rgba(147, 161, 181, 0.16)';
        ctx.beginPath();
        ctx.moveTo(pad.left, gy);
        ctx.lineTo(pad.left + plotW, gy);
        ctx.stroke();
        ctx.fillStyle = '#93a1b5';
        ctx.fillText(fmtCompact(gv, false), pad.left - 8, gy);
      }

      years.forEach(function (yr, idx) {
        var px = pad.left + (plotW * idx) / 2;
        ctx.fillStyle = '#cbd5e1';
        ctx.textAlign = 'center';
        ctx.textBaseline = 'top';
        ctx.fillText(String(yr), px, pad.top + plotH + 10);
      });

      lines.forEach(function (ln) {
        var pts = ln.values.map(function (v, idx) {
          var px = pad.left + (plotW * idx) / 2;
          var py = pad.top + plotH - ((v - yMin) / (yMax - yMin || 1)) * plotH;
          return { x: px, y: py, val: v, year: years[idx] };
        });

        ctx.strokeStyle = ln.color;
        ctx.lineWidth = 2.5;
        ctx.beginPath();
        pts.forEach(function (pt, idx) {
          if (idx === 0) ctx.moveTo(pt.x, pt.y);
          else ctx.lineTo(pt.x, pt.y);
        });
        ctx.stroke();

        pts.forEach(function (pt, idx) {
          ctx.fillStyle = ln.color;
          ctx.beginPath();
          ctx.arc(pt.x, pt.y, 5, 0, Math.PI * 2);
          ctx.fill();
          ctx.strokeStyle = '#0b0f14';
          ctx.lineWidth = 2;
          ctx.stroke();

          var prev = idx > 0 ? pts[idx - 1].val : null;
          var yoy = (prev && prev > 0) ? ((pt.val - prev) / prev) * 100 : null;
          var infoLines = ['Total ' + pt.year + ': ' + fmtNum(pt.val) + ' jiwa'];
          if (yoy !== null) infoLines.push('YoY vs ' + years[idx - 1] + ': ' + fmtPct(yoy, true));

          state.hitboxes.trend.push({
            x: pt.x - 14, y: pt.y - 14, w: 28, h: 28,
            title: ln.name + ' (' + pt.year + ')',
            lines: infoLines
          });
        });
      });
    }

    function renderDetailTable() {
      var d = state.data;
      var cmp = d.compare_region;
      var yr = state.year;
      var thead = document.getElementById('detail-thead');
      var tbody = document.getElementById('detail-tbody');
      var tfoot = document.getElementById('detail-tfoot');

      document.getElementById('table-title').textContent = 'Rincian Persentase & Perubahan (2023–2025) — ' + d.region.wilayah;

      var headers = [
        { key: 'label', label: 'Sub-Kategori', cls: 'sortable' },
        { key: 'v2023', label: '2023 (%)', cls: 'num sortable' },
        { key: 'v2024', label: '2024 (%)', cls: 'num sortable' },
        { key: 'v2025', label: '2025 (%)', cls: 'num sortable' },
        { key: 'growth_23_25', label: 'Tren 23→25', cls: 'num sortable' }
      ];
      if (cmp) {
        headers.push({ key: null, label: cmp.wilayah + ' (' + yr + ')', cls: 'num' });
        headers.push({ key: null, label: 'Selisih A−B', cls: 'num' });
      }

      thead.innerHTML = '<tr>' + headers.map(function (h) {
        var arrow = (h.key && state.sortCol === h.key) ? (state.sortDir === 'asc' ? ' ▲' : ' ▼') : '';
        return '<th class="' + h.cls + '"' + (h.key ? ' data-sort="' + h.key + '"' : '') + '>' +
          escHtml(h.label) + arrow + '</th>';
      }).join('') + '</tr>';

      var rows = (d.items || []).slice();
      if (state.tableFilter) {
        var q = state.tableFilter.toLowerCase();
        rows = rows.filter(function (it) { return it.label.toLowerCase().indexOf(q) !== -1; });
      }
      if (state.sortCol) {
        var col = state.sortCol;
        var dir = state.sortDir === 'asc' ? 1 : -1;
        rows.sort(function (a, b) {
          if (col === 'label') return a.label.localeCompare(b.label) * dir;
          return ((a[col] || 0) - (b[col] || 0)) * dir;
        });
      }

      if (!rows.length) {
        tbody.innerHTML = '<tr><td colspan="' + headers.length + '" style="text-align:center;color:var(--muted);">Tidak ada baris yang cocok dengan pencarian.</td></tr>';
      } else {
        tbody.innerHTML = rows.map(function (it) {
          var deltaCls = it.diff_23_25 > 0 ? 'delta-up' : it.diff_23_25 < 0 ? 'delta-down' : 'delta-flat';
          var sign = it.diff_23_25 > 0 ? '+' : '';
          var html = '<tr>' +
            '<td><strong>' + escHtml(it.label) + '</strong></td>' +
            '<td class="num">' + fmtNum(it.v2023) + '<span class="pct-pill">' + fmtPct(it.pct_2023, false) + '</span></td>' +
            '<td class="num">' + fmtNum(it.v2024) + '<span class="pct-pill">' + fmtPct(it.pct_2024, false) + '</span></td>' +
            '<td class="num">' + fmtNum(it.v2025) + '<span class="pct-pill">' + fmtPct(it.pct_2025, false) + '</span></td>' +
            '<td class="num ' + deltaCls + '">' + sign + fmtNum(it.diff_23_25) + ' (' + fmtPct(it.growth_23_25, true) + ')</td>';
          if (cmp) {
            var bItem = cmp.items[it.key] || {};
            var bVal = bItem['v' + yr] || 0;
            var bPct = bItem['pct_' + yr] || 0;
            var abDiff = (it['v' + yr] || 0) - bVal;
            var abCls = abDiff > 0 ? 'delta-up' : abDiff < 0 ? 'delta-down' : 'delta-flat';
            html += '<td class="num">' + fmtNum(bVal) + '<span class="pct-pill">' + fmtPct(bPct, false) + '</span></td>' +
              '<td class="num ' + abCls + '">' + (abDiff > 0 ? '+' : '') + fmtNum(abDiff) + '</td>';
          }
          return html + '</tr>';
        }).join('');
      }

      var tot = d.region.totals;
      var totDiff = tot[2025] - tot[2023];
      var totCls = totDiff > 0 ? 'delta-up' : totDiff < 0 ? 'delta-down' : 'delta-flat';
      var footHtml = '<tr>' +
        '<td>Total ' + escHtml(d.region.wilayah) + '</td>' +
        '<td class="num">' + fmtNum(tot[2023]) + '<span class="pct-pill">100%</span></td>' +
        '<td class="num">' + fmtNum(tot[2024]) + '<span class="pct-pill">100%</span></td>' +
        '<td class="num">' + fmtNum(tot[2025]) + '<span class="pct-pill">100%</span></td>' +
        '<td class="num ' + totCls + '">' + (totDiff > 0 ? '+' : '') + fmtNum(totDiff) + ' (' + fmtPct(d.region.growth_23_25, true) + ')</td>';
      if (cmp) {
        var abTot = tot[yr] - cmp.totals[yr];
        footHtml += '<td class="num">' + fmtNum(cmp.totals[yr]) + '<span class="pct-pill">100%</span></td>' +
          '<td class="num">' + (abTot > 0 ? '+' : '') + fmtNum(abTot) + '</td>';
      }
      tfoot.innerHTML = footHtml + '</tr>';
    }

    function renderDistrictsSection() {
      var d = state.data;
      var yr = state.year;
      var metric = state.districtMetric;
      var districts = (d.districts || []).slice();

      document.getElementById('district-chart-title').textContent = 'Sebaran 11 Kecamatan (' + yr + ')';
      document.getElementById('district-chart-subtitle').textContent =
        'Kategori aktif: ' + d.category.label + ' · Klik tombol pada tabel untuk menganalisis kecamatan tersebut.';

      var sorted = districts.slice().sort(function (a, b) {
        if (metric === 'share') return b['share_' + yr] - a['share_' + yr];
        if (metric === 'growth') return b.growth_23_25 - a.growth_23_25;
        return b['v' + yr] - a['v' + yr];
      });

      var view = setupCanvas(canvasDist, 340);
      var ctx = view.ctx;
      var w = view.width;
      var h = view.height;
      state.hitboxes.districts = [];

      var pad = { top: 12, right: 78, bottom: 20, left: 118 };
      var plotW = w - pad.left - pad.right;
      var plotH = h - pad.top - pad.bottom;

      var maxVal = 0;
      sorted.forEach(function (dist) {
        var v = metric === 'share' ? dist['share_' + yr] : metric === 'growth' ? Math.max(0, dist.growth_23_25) : dist['v' + yr];
        if (v > maxVal) maxVal = v;
      });
      maxVal = maxVal > 0 ? maxVal * 1.08 : 10;

      var rowH = plotH / Math.max(1, sorted.length);
      var barH = Math.min(20, rowH * 0.68);

      sorted.forEach(function (dist, idx) {
        var rawV = metric === 'share' ? dist['share_' + yr] : metric === 'growth' ? dist.growth_23_25 : dist['v' + yr];
        var drawV = Math.max(0, rawV);
        var bw = (drawV / maxVal) * plotW;
        var by = pad.top + idx * rowH + (rowH - barH) / 2;
        var isSelected = dist.kode === state.wilayah || dist.kode === state.compare;

        ctx.fillStyle = isSelected ? '#f5b942' : (metric === 'growth' ? '#4ea8ff' : '#00d4aa');
        ctx.beginPath();
        ctx.roundRect ? ctx.roundRect(pad.left, by, Math.max(bw, 3), barH, [0, 5, 5, 0]) : ctx.rect(pad.left, by, Math.max(bw, 3), barH);
        ctx.fill();

        ctx.fillStyle = isSelected ? '#f5b942' : '#cbd5e1';
        ctx.font = (isSelected ? 'bold ' : '') + '12px system-ui, sans-serif';
        ctx.textAlign = 'right';
        ctx.textBaseline = 'middle';
        ctx.fillText(dist.wilayah, pad.left - 10, by + barH / 2);

        ctx.fillStyle = '#93a1b5';
        ctx.textAlign = 'left';
        var valTxt = metric === 'year' ? fmtNum(rawV) : fmtPct(rawV, metric === 'growth');
        ctx.fillText(valTxt, pad.left + Math.max(bw, 3) + 8, by + barH / 2);

        state.hitboxes.districts.push({
          x: pad.left, y: by, w: plotW + pad.right, h: barH,
          title: 'Kec. ' + dist.wilayah,
          lines: [
            '2023: ' + fmtNum(dist.v2023) + ' (' + fmtPct(dist.share_2023, false) + ')',
            '2024: ' + fmtNum(dist.v2024) + ' (' + fmtPct(dist.share_2024, false) + ')',
            '2025: ' + fmtNum(dist.v2025) + ' (' + fmtPct(dist.share_2025, false) + ')',
            'Pertumbuhan 23→25: ' + fmtPct(dist.growth_23_25, true)
          ]
        });
      });

      var tbody = document.getElementById('districts-tbody');
      tbody.innerHTML = sorted.map(function (dist) {
        var gCls = dist.growth_23_25 > 0 ? 'delta-up' : dist.growth_23_25 < 0 ? 'delta-down' : 'delta-flat';
        var selectedCls = dist.kode === state.wilayah ? ' class="is-selected-row"' : '';
        return '<tr' + selectedCls + '>' +
          '<td>' + dist.no + '</td>' +
          '<td><strong>' + escHtml(dist.wilayah) + '</strong></td>' +
          '<td class="num">' + fmtNum(dist.v2023) + '</td>' +
          '<td class="num">' + fmtNum(dist.v2024) + '</td>' +
          '<td class="num">' + fmtNum(dist.v2025) + '</td>' +
          '<td class="num">' + fmtPct(dist['share_' + yr], false) + '</td>' +
          '<td class="num ' + gCls + '">' + fmtPct(dist.growth_23_25, true) + '</td>' +
          '<td>' + escHtml(dist.dominant_label) + ' <span class="pct-pill">' + fmtPct(dist.dominant_pct, false) + '</span></td>' +
          '<td><button type="button" class="btn-table" data-pick-wilayah="' + escHtml(dist.kode) + '">Pilih</button></td>' +
          '</tr>';
      }).join('');
    }

    function renderAll() {
      renderContextAndAnalyses();
      renderComparisonBarChart();
      renderDonutChart();
      renderTrendChart();
      renderDetailTable();
      renderDistrictsSection();
    }

    function safePct(part, whole) {
      if (!whole) return 0;
      return Math.round((part / whole) * 10000) / 100;
    }

    function formatStaticLabel(snapshot, category, col) {
      var catMeta = (snapshot.categories && snapshot.categories[category]) || {};
      if (catMeta.labels && catMeta.labels[col]) return catMeta.labels[col];
      return String(col).replace(/_/g, ' ').replace(/\s*\/\s*/g, ' / ').trim();
    }

    function buildStaticAnalyses(category, wilayahName, items, totals, activeYear, compareRegion) {
      var insights = [];
      var totalDiff = totals[2025] - totals[2023];
      var totalGrowth = safePct(totalDiff, totals[2023]);
      var g23_24 = safePct(totals[2024] - totals[2023], totals[2023]);
      var g24_25 = safePct(totals[2025] - totals[2024], totals[2024]);

      insights.push({
        title: 'Tren Total (2023–2025)',
        badge: (totalGrowth >= 0 ? '+' : '') + totalGrowth + '%',
        tone: totalDiff >= 0 ? 'positive' : 'negative',
        text: 'Di ' + wilayahName + ', total data tercatat ' + (totalDiff >= 0 ? 'meningkat' : 'menurun') +
          ' dari ' + fmtNum(totals[2023]) + ' (2023) menjadi ' + fmtNum(totals[2025]) + ' (2025), atau ' +
          (totalDiff >= 0 ? 'bertambah ' : 'berkurang ') + fmtNum(Math.abs(totalDiff)) + ' jiwa (YoY 2023→2024: ' +
          (g23_24 >= 0 ? '+' : '') + g23_24 + '%; 2024→2025: ' + (g24_25 >= 0 ? '+' : '') + g24_25 + '%).'
      });

      if (items.length) {
        var dom = items.slice().sort(function (a, b) { return b['v' + activeYear] - a['v' + activeYear]; })[0];
        insights.push({
          title: 'Komposisi Terbesar (' + activeYear + ')',
          badge: dom['pct_' + activeYear] + '%',
          tone: 'accent',
          text: 'Sub-kategori "' + dom.label + '" mendominasi di ' + wilayahName + ' pada ' + activeYear +
            ' dengan ' + fmtNum(dom['v' + activeYear]) + ' jiwa (' + dom['pct_' + activeYear] + '% dari total ' + fmtNum(totals[activeYear]) + ').'
        });

        var sig = items.filter(function (it) { return it.v2023 >= 50 || it.v2025 >= 50; });
        if (!sig.length) sig = items.slice();
        sig.sort(function (a, b) { return b.diff_23_25 - a.diff_23_25; });
        var topGain = sig[0];
        var topDrop = sig[sig.length - 1];
        insights.push({
          title: 'Perubahan Tertinggi (23→25)',
          badge: (topGain.growth_23_25 >= 0 ? '+' : '') + topGain.growth_23_25 + '%',
          tone: topGain.diff_23_25 >= 0 ? 'positive' : 'neutral',
          text: 'Kenaikan absolut tertinggi terjadi pada "' + topGain.label + '" (+' + fmtNum(Math.max(0, topGain.diff_23_25)) +
            ' jiwa atau +' + topGain.growth_23_25 + '%). ' +
            (topDrop.diff_23_25 < 0
              ? 'Sebaliknya, "' + topDrop.label + '" mengalami penurunan sebesar ' + fmtNum(Math.abs(topDrop.diff_23_25)) + ' jiwa (' + topDrop.growth_23_25 + '%).'
              : 'Seluruh sub-kategori utama menunjukkan tren stabil hingga bertumbuh.')
        });
      }

      var map = {};
      items.forEach(function (it) { map[it.key] = it; });

      if (category === 'jenis_kelamin' && map.laki_laki && map.perempuan) {
        var lk = map.laki_laki['v' + activeYear];
        var pr = map.perempuan['v' + activeYear];
        var sr = pr > 0 ? Math.round((lk / pr) * 10000) / 100 : 0;
        insights.push({
          title: 'Rasio Jenis Kelamin (' + activeYear + ')',
          badge: sr + ' : 100',
          tone: 'neutral',
          text: 'Terdapat ' + sr + ' penduduk laki-laki per 100 perempuan (' + fmtNum(lk) + ' laki-laki vs ' +
            fmtNum(pr) + ' perempuan), dengan selisih ' + fmtNum(Math.abs(lk - pr)) + ' jiwa.'
        });
      } else if (category === 'usia') {
        var sumKeys = function (keys, y) {
          return keys.reduce(function (acc, k) { return acc + (map[k] ? (map[k]['v' + y] || 0) : 0); }, 0);
        };
        var muda = sumKeys(['0-10', '11-20'], activeYear);
        var prod = sumKeys(['21-30', '31-40', '41-50', '51-60'], activeYear);
        var lansia = sumKeys(['61-70', '71-80', '81-90', '90+'], activeYear);
        var prodPct = safePct(prod, totals[activeYear]);
        insights.push({
          title: 'Struktur Usia Produktif (' + activeYear + ')',
          badge: prodPct + '% Produktif',
          tone: 'accent',
          text: 'Usia 21–60 tahun mencapai ' + fmtNum(prod) + ' jiwa (' + prodPct + '%), usia 0–20 tahun ' +
            fmtNum(muda) + ' jiwa (' + safePct(muda, totals[activeYear]) + '%), dan usia 61+ tahun ' +
            fmtNum(lansia) + ' jiwa (' + safePct(lansia, totals[activeYear]) + '%).'
        });
      } else if (category === 'pendidikan') {
        var eduKeys = ['diploma1/2', 'akademi/diploma3/S_Muda', 'diploma4/strata1', 'strata2', 'strata3'];
        var sumEdu = function (y) {
          return eduKeys.reduce(function (acc, k) { return acc + (map[k] ? (map[k]['v' + y] || 0) : 0); }, 0);
        };
        var tAct = sumEdu(activeYear);
        var t23 = sumEdu(2023);
        var t25 = sumEdu(2025);
        var tPct = safePct(tAct, totals[activeYear]);
        var tGr = safePct(t25 - t23, t23);
        insights.push({
          title: 'Lulusan Pendidikan Tinggi',
          badge: tPct + '% (' + activeYear + ')',
          tone: 'positive',
          text: 'Penduduk berpendidikan Diploma–S3 berjumlah ' + fmtNum(tAct) + ' jiwa (' + tPct + '%) pada ' +
            activeYear + ', tumbuh ' + (tGr >= 0 ? '+' : '') + tGr + '% dari 2023 ke 2025.'
        });
      }

      if (compareRegion) {
        var diffAB = totals[activeYear] - compareRegion.totals[activeYear];
        insights.push({
          title: 'Komparasi Wilayah (' + activeYear + ')',
          badge: compareRegion.wilayah,
          tone: 'neutral',
          text: wilayahName + ' (' + fmtNum(totals[activeYear]) + ' jiwa) ' + (diffAB >= 0 ? 'lebih besar ' : 'lebih kecil ') +
            fmtNum(Math.abs(diffAB)) + ' jiwa dibandingkan ' + compareRegion.wilayah + ' (' +
            fmtNum(compareRegion.totals[activeYear]) + ' jiwa) pada tahun ' + activeYear + '.'
        });
      }

      return insights;
    }

    function computeStaticComparison(snapshot, category, kodeA, kodeB, activeYear) {
      var catMeta = snapshot.categories[category] || snapshot.categories.jenis_kelamin;
      var catId = catMeta.id;
      var allYears = snapshot.tables[catId];
      var kotaKode = snapshot.kota_kode || '1571';
      if (!allYears[2025][kodeA]) kodeA = kotaKode;

      var totalsA = {
        2023: allYears[2023][kodeA].total,
        2024: allYears[2024][kodeA].total,
        2025: allYears[2025][kodeA].total
      };
      var wilayahNameA = allYears[2025][kodeA].wilayah;

      var items = Object.keys(allYears[2025][kodeA].metrics).map(function (key) {
        var v23 = allYears[2023][kodeA].metrics[key] || 0;
        var v24 = allYears[2024][kodeA].metrics[key] || 0;
        var v25 = allYears[2025][kodeA].metrics[key] || 0;
        return {
          key: key,
          label: formatStaticLabel(snapshot, catId, key),
          v2023: v23, v2024: v24, v2025: v25,
          pct_2023: safePct(v23, totalsA[2023]),
          pct_2024: safePct(v24, totalsA[2024]),
          pct_2025: safePct(v25, totalsA[2025]),
          diff_23_24: v24 - v23,
          diff_24_25: v25 - v24,
          diff_23_25: v25 - v23,
          growth_23_24: safePct(v24 - v23, v23),
          growth_24_25: safePct(v25 - v24, v24),
          growth_23_25: safePct(v25 - v23, v23)
        };
      });

      if (catId === 'pekerjaan') {
        items.sort(function (a, b) { return b['v' + activeYear] - a['v' + activeYear]; });
      }

      var compareRegion = null;
      if (kodeB && kodeB !== kodeA && allYears[2025][kodeB]) {
        var totalsB = {
          2023: allYears[2023][kodeB].total,
          2024: allYears[2024][kodeB].total,
          2025: allYears[2025][kodeB].total
        };
        var itemsB = {};
        items.forEach(function (it) {
          var k = it.key;
          var b23 = allYears[2023][kodeB].metrics[k] || 0;
          var b24 = allYears[2024][kodeB].metrics[k] || 0;
          var b25 = allYears[2025][kodeB].metrics[k] || 0;
          itemsB[k] = {
            v2023: b23, v2024: b24, v2025: b25,
            pct_2023: safePct(b23, totalsB[2023]),
            pct_2024: safePct(b24, totalsB[2024]),
            pct_2025: safePct(b25, totalsB[2025]),
            diff_23_25: b25 - b23,
            growth_23_25: safePct(b25 - b23, b23)
          };
        });
        compareRegion = {
          kode: kodeB,
          wilayah: allYears[2025][kodeB].wilayah,
          totals: totalsB,
          items: itemsB
        };
      }

      var kotaTotals = {
        2023: allYears[2023][kotaKode].total,
        2024: allYears[2024][kotaKode].total,
        2025: allYears[2025][kotaKode].total
      };

      var districts = Object.keys(allYears[2025]).filter(function (k) {
        return !allYears[2025][k].is_kota;
      }).map(function (k) {
        var r23 = allYears[2023][k];
        var r24 = allYears[2024][k];
        var r25 = allYears[2025][k];
        var rAct = allYears[activeYear][k];
        var topSubKey = '';
        var topSubVal = -1;
        Object.keys(rAct.metrics).forEach(function (mk) {
          if (rAct.metrics[mk] > topSubVal) {
            topSubVal = rAct.metrics[mk];
            topSubKey = mk;
          }
        });
        return {
          kode: String(k),
          no: r25.no,
          wilayah: r25.wilayah,
          v2023: r23.total, v2024: r24.total, v2025: r25.total,
          share_2023: safePct(r23.total, kotaTotals[2023]),
          share_2024: safePct(r24.total, kotaTotals[2024]),
          share_2025: safePct(r25.total, kotaTotals[2025]),
          diff_23_25: r25.total - r23.total,
          growth_23_24: safePct(r24.total - r23.total, r23.total),
          growth_24_25: safePct(r25.total - r24.total, r24.total),
          growth_23_25: safePct(r25.total - r23.total, r23.total),
          dominant_label: formatStaticLabel(snapshot, catId, topSubKey),
          dominant_val: topSubVal,
          dominant_pct: safePct(topSubVal, rAct.total)
        };
      }).sort(function (a, b) { return a.no - b.no; });

      return {
        category: { id: catId, label: catMeta.label, description: catMeta.description },
        active_year: activeYear,
        region: {
          kode: kodeA,
          wilayah: wilayahNameA,
          is_kota: kodeA === kotaKode,
          totals: totalsA,
          growth_23_24: safePct(totalsA[2024] - totalsA[2023], totalsA[2023]),
          growth_24_25: safePct(totalsA[2025] - totalsA[2024], totalsA[2024]),
          growth_23_25: safePct(totalsA[2025] - totalsA[2023], totalsA[2023])
        },
        compare_region: compareRegion,
        items: items,
        districts: districts,
        analyses: buildStaticAnalyses(catId, wilayahNameA, items, totalsA, activeYear, compareRegion)
      };
    }

    function fetchData() {
      var isStatic = document.body.getAttribute('data-static') === '1';
      if (isStatic) {
        elLoading.hidden = false;
        var ready = state.snapshot
          ? Promise.resolve(state.snapshot)
          : fetch('data/agregat_snapshot.json')
              .then(function (r) { return r.json(); })
              .then(function (snap) { return (state.snapshot = snap); });

        ready
          .then(function (snap) {
            state.data = computeStaticComparison(snap, state.category, state.wilayah, state.compare, state.year);
            state.sortCol = null;
            renderAll();
          })
          .finally(function () {
            elLoading.hidden = true;
          });
        return;
      }

      if (state.abortCtrl) state.abortCtrl.abort();
      state.abortCtrl = typeof AbortController !== 'undefined' ? new AbortController() : null;
      elLoading.hidden = false;

      var qs = new URLSearchParams({
        category: state.category,
        wilayah: state.wilayah,
        compare: state.compare,
        year: String(state.year)
      });

      fetch('api/agregat.php?' + qs.toString(), {
        signal: state.abortCtrl ? state.abortCtrl.signal : undefined
      })
        .then(function (r) { return r.json(); })
        .then(function (res) {
          if (res && res.success && res.data) {
            state.data = res.data;
            state.sortCol = null;
            renderAll();
          }
        })
        .catch(function (err) {
          if (err && err.name === 'AbortError') return;
        })
        .finally(function () {
          elLoading.hidden = true;
        });
    }

    // Event bindings
    controls.querySelectorAll('.cat-tab').forEach(function (btn) {
      btn.addEventListener('click', function () {
        var cat = btn.getAttribute('data-category');
        if (!cat || cat === state.category) return;
        controls.querySelectorAll('.cat-tab').forEach(function (b) {
          var active = b === btn;
          b.classList.toggle('active', active);
          b.setAttribute('aria-selected', active ? 'true' : 'false');
        });
        state.category = cat;
        state.searchMetric = '';
        if (elSearchMetric) elSearchMetric.value = '';
        fetchData();
      });
    });

    elWilayah.addEventListener('change', function () {
      state.wilayah = elWilayah.value;
      if (state.compare === state.wilayah) {
        state.compare = '';
        elCompare.value = '';
      }
      fetchData();
    });

    elCompare.addEventListener('change', function () {
      state.compare = elCompare.value;
      fetchData();
    });

    document.getElementById('year-pills').addEventListener('click', function (e) {
      var btn = e.target.closest('.year-pill');
      if (!btn) return;
      var yr = Number(btn.getAttribute('data-year'));
      if (!yr || yr === state.year) return;
      document.querySelectorAll('.year-pill').forEach(function (b) {
        b.classList.toggle('active', b === btn);
      });
      state.year = yr;
      fetchData();
    });

    document.getElementById('bar-mode-toggle').addEventListener('click', function (e) {
      var btn = e.target.closest('.mini-btn');
      if (!btn) return;
      var mode = btn.getAttribute('data-mode');
      if (!mode || mode === state.barMode) return;
      document.querySelectorAll('#bar-mode-toggle .mini-btn').forEach(function (b) {
        b.classList.toggle('active', b === btn);
      });
      state.barMode = mode;
      renderComparisonBarChart();
    });

    document.getElementById('district-metric-toggle').addEventListener('click', function (e) {
      var btn = e.target.closest('.mini-btn');
      if (!btn) return;
      var dm = btn.getAttribute('data-dmetric');
      if (!dm || dm === state.districtMetric) return;
      document.querySelectorAll('#district-metric-toggle .mini-btn').forEach(function (b) {
        b.classList.toggle('active', b === btn);
      });
      state.districtMetric = dm;
      renderDistrictsSection();
    });

    if (elSearchMetric) {
      elSearchMetric.addEventListener('input', function () {
        state.searchMetric = elSearchMetric.value.trim();
        renderComparisonBarChart();
      });
    }

    if (elTopN) {
      elTopN.addEventListener('change', function () {
        state.topN = Number(elTopN.value) || 12;
        renderComparisonBarChart();
      });
    }

    if (elTableFilter) {
      elTableFilter.addEventListener('input', function () {
        state.tableFilter = elTableFilter.value.trim();
        renderDetailTable();
      });
    }

    document.getElementById('detail-thead').addEventListener('click', function (e) {
      var th = e.target.closest('th[data-sort]');
      if (!th) return;
      var key = th.getAttribute('data-sort');
      if (state.sortCol === key) {
        state.sortDir = state.sortDir === 'desc' ? 'asc' : 'desc';
      } else {
        state.sortCol = key;
        state.sortDir = key === 'label' ? 'asc' : 'desc';
      }
      renderDetailTable();
    });

    document.getElementById('districts-tbody').addEventListener('click', function (e) {
      var btn = e.target.closest('[data-pick-wilayah]');
      if (!btn) return;
      var kode = btn.getAttribute('data-pick-wilayah');
      if (!kode) return;
      state.wilayah = kode;
      elWilayah.value = kode;
      if (state.compare === kode) {
        state.compare = '';
        elCompare.value = '';
      }
      fetchData();
      var target = document.getElementById('perbandingan');
      if (target) {
        window.scrollTo({ top: target.getBoundingClientRect().top + window.pageYOffset - HEADER_OFFSET + 8, behavior: 'smooth' });
      }
    });

    var resizeTimer = null;
    window.addEventListener('resize', function () {
      clearTimeout(resizeTimer);
      resizeTimer = setTimeout(function () {
        renderComparisonBarChart();
        renderDonutChart();
        renderTrendChart();
        renderDistrictsSection();
      }, 120);
    });

    renderAll();
  }

  document.addEventListener('DOMContentLoaded', function () {
    initNavToggle();
    initSmoothScroll();
    initScrollSpy();
    initReveal();
    initHeaderShadow();
    initContactForm();
    initAgregatDashboard();
  });
})();
