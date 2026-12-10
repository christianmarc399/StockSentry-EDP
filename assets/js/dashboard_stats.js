(() => {
  const status = document.querySelector('[data-dashboard-live-status]');
  const updated = document.querySelector('[data-dashboard-updated]');
  const statElements = document.querySelectorAll('[data-api-stat]');
  const chartElements = document.querySelectorAll('[data-dashboard-chart]');
  if (!statElements.length && !chartElements.length) return;

  const endpoint = '../api/dashboard_stats.php';
  const palette = ['#D96A35', '#2F8F83', '#D8A441', '#6686A8', '#A56C9A', '#7B8794'];
  let requestRunning = false;
  let latestCharts = {};

  function drawLegend(key, labels, values) {
    const legend = document.querySelector(`[data-chart-legend="${key}"]`);
    if (!legend) return;
    legend.replaceChildren();
    labels.forEach((label, index) => {
      const item = document.createElement('span');
      item.className = 'dashboard-chart-legend-item';
      const swatch = document.createElement('span');
      swatch.className = 'dashboard-chart-legend-swatch';
      swatch.style.backgroundColor = palette[index % palette.length];
      const text = document.createElement('span');
      text.textContent = `${label}: ${Number(values[index] || 0).toLocaleString()}`;
      item.append(swatch, text);
      legend.append(item);
    });
  }

  function drawChart(canvas, chart) {
    const labels = Array.isArray(chart.labels) ? chart.labels : [];
    const values = Array.isArray(chart.values) ? chart.values.map(value => Math.max(0, Number(value) || 0)) : [];
    const context = canvas.getContext('2d');
    const visual = canvas.parentElement;
    const bounds = visual ? visual.getBoundingClientRect() : canvas.getBoundingClientRect();
    const width = Math.max(1, Math.round(bounds.width || canvas.clientWidth || 320));
    const height = Math.max(180, Math.round(bounds.height || canvas.clientHeight || 230));
    const ratio = Math.max(1, window.devicePixelRatio || 1);
    canvas.width = Math.round(width * ratio);
    canvas.height = Math.round(height * ratio);
    context.setTransform(ratio, 0, 0, ratio, 0, 0);
    context.clearRect(0, 0, width, height);

    if (!labels.length || !values.length || values.every(value => value === 0)) {
      context.fillStyle = '#77818A';
      context.font = '12px Arial, sans-serif';
      context.textAlign = 'center';
      context.fillText('No chart data available yet', width / 2, height / 2);
      drawLegend(canvas.dataset.dashboardChart, labels, values);
      return;
    }

    if (canvas.dataset.chartType === 'bar') {
      const left = 38;
      const right = 12;
      const top = 14;
      const bottom = 42;
      const plotWidth = Math.max(1, width - left - right);
      const plotHeight = Math.max(1, height - top - bottom);
      const maxValue = Math.max(1, ...values);
      const step = maxValue <= 4 ? 1 : Math.ceil(maxValue / 4);
      const axisMax = Math.max(step, Math.ceil(maxValue / step) * step);
      context.font = '10px Arial, sans-serif';
      context.textAlign = 'right';
      context.textBaseline = 'middle';
      context.fillStyle = '#77818A';
      for (let tick = 0; tick <= axisMax; tick += step) {
        const y = top + plotHeight - (tick / axisMax) * plotHeight;
        context.strokeStyle = '#E7E9EB';
        context.lineWidth = 1;
        context.beginPath();
        context.moveTo(left, y);
        context.lineTo(width - right, y);
        context.stroke();
        context.fillText(String(tick), left - 8, y);
      }
      const slot = plotWidth / labels.length;
      const barWidth = Math.min(46, slot * 0.58);
      values.forEach((value, index) => {
        const barHeight = (value / axisMax) * plotHeight;
        const x = left + slot * index + (slot - barWidth) / 2;
        const y = top + plotHeight - barHeight;
        context.fillStyle = palette[index % palette.length];
        context.beginPath();
        context.roundRect(x, y, barWidth, Math.max(0, barHeight), 5);
        context.fill();
        context.fillStyle = '#59636D';
        context.textAlign = 'center';
        context.textBaseline = 'top';
        const label = labels[index].length > 11 ? `${labels[index].slice(0, 10)}…` : labels[index];
        context.fillText(label, x + barWidth / 2, top + plotHeight + 9, slot);
      });
    } else {
      const total = values.reduce((sum, value) => sum + value, 0);
      const radius = Math.min(width * 0.31, height * 0.39, 88);
      const centerX = width / 2;
      const centerY = height / 2;
      let angle = -Math.PI / 2;
      values.forEach((value, index) => {
        const slice = (value / total) * Math.PI * 2;
        context.beginPath();
        context.moveTo(centerX, centerY);
        context.arc(centerX, centerY, radius, angle, angle + slice);
        context.closePath();
        context.fillStyle = palette[index % palette.length];
        context.fill();
        angle += slice;
      });
      context.beginPath();
      context.arc(centerX, centerY, radius * 0.58, 0, Math.PI * 2);
      context.fillStyle = getComputedStyle(canvas).backgroundColor || '#FFFFFF';
      context.fill();
      context.fillStyle = '#26313A';
      context.font = '600 22px Arial, sans-serif';
      context.textAlign = 'center';
      context.textBaseline = 'middle';
      context.fillText(total.toLocaleString(), centerX, centerY);
    }
    drawLegend(canvas.dataset.dashboardChart, labels, values);
  }

  function renderCharts(charts) {
    latestCharts = charts || {};
    chartElements.forEach(canvas => {
      const chart = latestCharts[canvas.dataset.dashboardChart];
      try {
        if (chart) {
          drawChart(canvas, chart);
        } else {
          drawChart(canvas, { labels: [], values: [] });
        }
      } catch (error) {
        const visual = canvas.parentElement;
        if (visual) {
          visual.textContent = 'Chart could not be displayed';
          visual.classList.add('dashboard-chart-fallback');
        }
      }
    });
  }

  async function refreshDashboardStats() {
    if (requestRunning) return;
    requestRunning = true;

    try {
      const response = await fetch(`${endpoint}?_=${Date.now()}`, {
        method: 'GET',
        credentials: 'same-origin',
        cache: 'no-store',
        headers: { 'Accept': 'application/json' }
      });
      const payload = await response.json();
      if (!response.ok || !payload.success || !payload.stats) {
        throw new Error('Dashboard data unavailable');
      }

      statElements.forEach(element => {
        const key = element.dataset.apiStat;
        if (Object.prototype.hasOwnProperty.call(payload.stats, key)) {
          element.textContent = Number(payload.stats[key]).toLocaleString();
        }
      });

      renderCharts(payload.charts || {});

      if (status) {
        status.dataset.state = 'online';
        status.textContent = 'Live data connected';
      }
      if (updated) {
        const date = new Date(payload.updated_at || Date.now());
        updated.textContent = `Updated ${date.toLocaleTimeString([], { hour: 'numeric', minute: '2-digit', second: '2-digit' })}`;
      }
    } catch (error) {
      if (status) {
        status.dataset.state = 'offline';
        status.textContent = 'Live refresh unavailable';
      }
    } finally {
      requestRunning = false;
    }
  }

  window.requestAnimationFrame(() => renderCharts({}));
  refreshDashboardStats();
  window.setInterval(refreshDashboardStats, 30000);
  window.addEventListener('resize', () => {
    if (Object.keys(latestCharts).length) renderCharts(latestCharts);
  });
})();
