<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>项目管理主页</title>
  <script src="https://cdnjs.cloudflare.com/ajax/libs/html2pdf.js/0.10.1/html2pdf.bundle.min.js"></script>
  <script src="https://cdnjs.cloudflare.com/ajax/libs/Sortable/1.15.0/Sortable.min.js"></script>
  <style>
    :root {
      --bg: #f3f5f9;
      --surface: #ffffff;
      --surface-soft: #f8fafc;
      --border: #d9e1ec;
      --text: #16202a;
      --muted: #66768a;
      --primary: #1664d8;
      --primary-hover: #0e4fb1;
      --success: #2bb673;
      --danger: #e5484d;
      --warning: #f59e0b;
      --shadow: 0 18px 50px rgba(22, 32, 42, 0.08);
      --radius: 18px;
      --radius-sm: 10px;
    }

    * {
      box-sizing: border-box;
    }

    body {
      margin: 0;
      font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "PingFang SC", "Microsoft YaHei", sans-serif;
      background:
        radial-gradient(circle at top left, rgba(22, 100, 216, 0.08), transparent 24%),
        radial-gradient(circle at top right, rgba(43, 182, 115, 0.08), transparent 22%),
        var(--bg);
      color: var(--text);
    }

    .app-shell {
      max-width: 1400px;
      margin: 0 auto;
      padding: 32px 20px 48px;
    }

    .hidden {
      display: none !important;
    }

    .hero {
      display: flex;
      justify-content: space-between;
      align-items: flex-start;
      gap: 20px;
      padding: 28px;
      border: 1px solid rgba(255, 255, 255, 0.6);
      border-radius: 28px;
      background: linear-gradient(135deg, rgba(255,255,255,0.96), rgba(246,249,255,0.92));
      box-shadow: var(--shadow);
      backdrop-filter: blur(10px);
    }

    .hero h1 {
      margin: 0 0 8px;
      font-size: 34px;
      line-height: 1.1;
    }

    .hero p {
      margin: 0;
      color: var(--muted);
      max-width: 720px;
      line-height: 1.7;
    }

    .hero-badge {
      display: inline-flex;
      align-items: center;
      gap: 8px;
      margin-bottom: 14px;
      padding: 8px 12px;
      border-radius: 999px;
      background: rgba(22, 100, 216, 0.1);
      color: var(--primary);
      font-weight: 700;
      font-size: 13px;
    }

    .btn {
      display: inline-flex;
      align-items: center;
      justify-content: center;
      gap: 8px;
      padding: 11px 18px;
      border: none;
      border-radius: 12px;
      font-size: 14px;
      font-weight: 700;
      cursor: pointer;
      transition: transform 0.15s ease, background 0.2s ease, color 0.2s ease, border-color 0.2s ease;
    }

    .btn:hover {
      transform: translateY(-1px);
    }

    .btn-primary {
      background: var(--primary);
      color: #ffffff;
    }

    .btn-primary:hover {
      background: var(--primary-hover);
    }

    .btn-secondary {
      background: #eaf0fb;
      color: var(--primary);
    }

    .btn-secondary:hover {
      background: #dce7fb;
    }

    .btn-danger {
      background: #fff1f1;
      color: var(--danger);
    }

    .btn-danger:hover {
      background: #ffe2e2;
    }

    .btn-ghost {
      background: transparent;
      color: var(--muted);
      border: 1px solid var(--border);
    }

    .section-title {
      display: flex;
      justify-content: space-between;
      align-items: center;
      gap: 16px;
      margin: 28px 0 16px;
    }

    .section-title h2 {
      margin: 0;
      font-size: 24px;
    }

    .section-title p {
      margin: 0;
      color: var(--muted);
      font-size: 14px;
    }

    .project-grid {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
      gap: 18px;
    }

    .project-card {
      position: relative;
      overflow: hidden;
      display: flex;
      flex-direction: column;
      gap: 16px;
      padding: 20px;
      border: 1px solid var(--border);
      border-radius: 22px;
      background: var(--surface);
      box-shadow: var(--shadow);
    }

    .project-card::after {
      content: "";
      position: absolute;
      inset: auto -10% -50% auto;
      width: 180px;
      height: 180px;
      border-radius: 50%;
      background: radial-gradient(circle, rgba(22,100,216,0.08), transparent 70%);
      pointer-events: none;
    }

    .project-card-header {
      display: flex;
      justify-content: space-between;
      align-items: flex-start;
      gap: 16px;
    }

    .project-card h3 {
      margin: 0 0 6px;
      font-size: 20px;
    }

    .project-card p {
      margin: 0;
      color: var(--muted);
      line-height: 1.6;
      font-size: 14px;
    }

    .status-pill {
      display: inline-flex;
      align-items: center;
      gap: 6px;
      padding: 7px 10px;
      border-radius: 999px;
      background: #edf7f1;
      color: #12724c;
      font-size: 12px;
      font-weight: 700;
      white-space: nowrap;
    }

    .project-meta {
      display: grid;
      grid-template-columns: repeat(2, minmax(0, 1fr));
      gap: 10px;
    }

    .meta-item {
      padding: 10px 12px;
      border-radius: 14px;
      background: var(--surface-soft);
      border: 1px solid #edf1f7;
    }

    .meta-item strong,
    .meta-item span {
      display: block;
    }

    .meta-item strong {
      margin-bottom: 4px;
      font-size: 12px;
      color: var(--muted);
    }

    .meta-item span {
      font-size: 14px;
      font-weight: 700;
    }

    .project-actions {
      display: flex;
      flex-wrap: wrap;
      gap: 10px;
      margin-top: auto;
    }

    .empty-state {
      padding: 40px 24px;
      border: 1px dashed var(--border);
      border-radius: 24px;
      background: rgba(255,255,255,0.72);
      text-align: center;
      color: var(--muted);
    }

    .page-head {
      display: flex;
      justify-content: space-between;
      align-items: center;
      gap: 16px;
      margin-bottom: 16px;
    }

    .page-head-left h2 {
      margin: 0 0 6px;
      font-size: 28px;
    }

    .page-head-left p {
      margin: 0;
      color: var(--muted);
    }

    .page-actions {
      display: flex;
      flex-wrap: wrap;
      gap: 10px;
    }

    .project-info-bar {
      display: grid;
      grid-template-columns: repeat(5, minmax(0, 1fr));
      gap: 14px;
      padding: 18px;
      margin-bottom: 18px;
      border: 1px solid var(--border);
      border-radius: 18px;
      background: var(--surface);
      box-shadow: var(--shadow);
    }

    .info-field {
      padding: 12px 14px;
      border-radius: 14px;
      background: var(--surface-soft);
      border: 1px solid #edf1f7;
    }

    .info-field label {
      display: block;
      margin-bottom: 6px;
      color: var(--muted);
      font-size: 12px;
      font-weight: 700;
    }

    .info-field div[contenteditable="true"] {
      min-height: 24px;
      outline: none;
      font-weight: 700;
    }

    .info-field div[contenteditable="true"]:focus {
      background: #eef5ff;
      border-radius: 8px;
    }

    .table-card {
      position: relative;
      padding: 18px;
      border: 1px solid var(--border);
      border-radius: 22px;
      background: var(--surface);
      box-shadow: var(--shadow);
    }

    .table-toolbar {
      display: flex;
      justify-content: space-between;
      align-items: center;
      gap: 12px;
      margin-bottom: 14px;
    }

    .table-toolbar p {
      margin: 0;
      color: var(--muted);
      font-size: 14px;
    }

    .table-wrap {
      overflow-x: auto;
    }

    table {
      width: 100%;
      min-width: 1040px;
      border-collapse: collapse;
      table-layout: fixed;
      font-size: 14px;
      line-height: 1.6;
    }

    th,
    td {
      padding: 12px 14px;
      border: 1px solid var(--border);
      vertical-align: top;
      text-align: left;
      background: #ffffff;
    }

    th {
      background: #f7f9fc;
      color: var(--muted);
      font-size: 12px;
      font-weight: 800;
      letter-spacing: 0.05em;
    }

    td[contenteditable="true"]:focus {
      outline: 2px solid var(--primary);
      outline-offset: -2px;
      background: #eef5ff;
      border-radius: 6px;
    }

    .col-drag {
      width: 42px;
      text-align: center;
      padding: 0;
    }

    .col-index {
      width: 54px;
      text-align: center;
      color: var(--muted);
      font-weight: 700;
    }

    .drag-handle {
      display: inline-flex;
      align-items: center;
      justify-content: center;
      width: 100%;
      height: 100%;
      min-height: 52px;
      cursor: grab;
      color: #96a4b6;
      font-size: 16px;
      user-select: none;
    }

    .drag-handle:active {
      cursor: grabbing;
    }

    .sortable-ghost {
      opacity: 0.4;
      background: #eef5ff !important;
    }

    .time-cell {
      position: relative;
      width: 140px;
    }

    .time-range {
      display: flex;
      flex-direction: column;
      gap: 6px;
      padding-right: 8px;
    }

    .time-tag {
      display: inline-flex;
      align-items: center;
      justify-content: space-between;
      gap: 8px;
      padding: 7px 10px;
      border: 1px solid #cfe0fb;
      border-radius: 10px;
      background: #f3f8ff;
      color: var(--primary);
      font-weight: 800;
      cursor: pointer;
      transition: background 0.2s ease, border-color 0.2s ease, transform 0.15s ease;
    }

    .time-tag:hover {
      border-color: var(--primary);
      background: #e8f1ff;
      transform: translateY(-1px);
    }

    .time-tag-label {
      font-size: 11px;
      letter-spacing: 0.06em;
      color: #7b93bd;
      white-space: nowrap;
    }

    .time-tag-value {
      font-size: 14px;
    }

    .time-tag-arrow {
      font-size: 11px;
      color: #86a1cf;
    }

    .time-separator {
      align-self: center;
      color: #afbbcb;
      font-size: 11px;
      line-height: 1;
    }

    .row-delete-anchor {
      position: absolute;
      left: -13px;
      top: 0;
      bottom: 0;
      width: 26px;
      display: flex;
      align-items: center;
      justify-content: center;
    }

    .icon-btn {
      width: 26px;
      height: 26px;
      border: none;
      border-radius: 50%;
      display: inline-flex;
      align-items: center;
      justify-content: center;
      cursor: pointer;
      transition: transform 0.15s ease, opacity 0.2s ease, background 0.2s ease;
    }

    .icon-btn:hover {
      transform: scale(1.08);
    }

    .row-delete-btn {
      opacity: 0;
      pointer-events: none;
      background: var(--danger);
      color: #ffffff;
      box-shadow: 0 6px 16px rgba(229, 72, 77, 0.26);
    }

    .time-cell:hover .row-delete-btn {
      opacity: 1;
      pointer-events: auto;
    }

    .row-copy-btn {
      width: 28px;
      height: 28px;
      border-radius: 8px;
      background: #eef5ff;
      color: var(--primary);
    }

    .action-col {
      width: 62px;
      text-align: center;
    }

    .image-box {
      position: relative;
      width: 92px;
      height: 72px;
      margin: 0 auto;
    }

    .upload-box {
      position: relative;
      width: 100%;
      height: 100%;
      display: flex;
      align-items: center;
      justify-content: center;
      overflow: hidden;
      border: 2px dashed var(--border);
      border-radius: 12px;
      background: #fafcff;
      cursor: pointer;
      transition: border-color 0.2s ease, background 0.2s ease;
    }

    .upload-box:hover,
    .upload-box.drag-over {
      border-color: var(--primary);
      background: #eef5ff;
    }

    .upload-box img {
      position: absolute;
      inset: 0;
      width: 100%;
      height: 100%;
      object-fit: cover;
    }

    .plus-sign {
      font-size: 24px;
      color: #b8c3d2;
    }

    .img-delete-btn {
      position: absolute;
      top: -8px;
      right: -8px;
      opacity: 0;
      pointer-events: none;
      background: var(--danger);
      color: #ffffff;
      box-shadow: 0 6px 16px rgba(229, 72, 77, 0.26);
    }

    .image-box.has-image:hover .img-delete-btn {
      opacity: 1;
      pointer-events: auto;
    }

    .add-row-btn {
      width: 100%;
      margin-top: 14px;
      padding: 12px 16px;
      border: 2px dashed var(--border);
      border-radius: 14px;
      background: transparent;
      color: var(--muted);
      font-size: 14px;
      font-weight: 700;
      cursor: pointer;
      transition: border-color 0.2s ease, background 0.2s ease, color 0.2s ease;
    }

    .add-row-btn:hover {
      border-color: var(--primary);
      background: #eef5ff;
      color: var(--primary);
    }

    .modal-backdrop {
      position: fixed;
      inset: 0;
      display: flex;
      align-items: center;
      justify-content: center;
      padding: 20px;
      background: rgba(15, 23, 42, 0.45);
      backdrop-filter: blur(5px);
      z-index: 1000;
    }

    .modal {
      width: min(560px, 100%);
      padding: 24px;
      border-radius: 24px;
      background: rgba(255,255,255,0.98);
      box-shadow: 0 24px 80px rgba(0, 0, 0, 0.16);
    }

    .modal h3 {
      margin: 0 0 8px;
      font-size: 24px;
    }

    .modal p {
      margin: 0 0 18px;
      color: var(--muted);
      line-height: 1.7;
    }

    .form-grid {
      display: grid;
      gap: 14px;
    }

    .form-grid.two-col {
      grid-template-columns: repeat(2, minmax(0, 1fr));
    }

    .field label {
      display: block;
      margin-bottom: 6px;
      font-size: 13px;
      font-weight: 700;
      color: var(--muted);
    }

    .field input,
    .field textarea {
      width: 100%;
      padding: 12px 14px;
      border: 1px solid var(--border);
      border-radius: 12px;
      background: #ffffff;
      color: var(--text);
      font: inherit;
      outline: none;
    }

    .field input:focus,
    .field textarea:focus {
      border-color: var(--primary);
      box-shadow: 0 0 0 4px rgba(22, 100, 216, 0.1);
    }

    .field textarea {
      min-height: 96px;
      resize: vertical;
    }

    .modal-actions {
      display: flex;
      justify-content: flex-end;
      gap: 10px;
      margin-top: 18px;
    }

    .hint {
      margin-top: 10px;
      color: var(--muted);
      font-size: 12px;
    }

    .error-text {
      min-height: 20px;
      margin-top: 10px;
      color: var(--danger);
      font-size: 13px;
      font-weight: 700;
    }

    .time-picker-modal {
      width: min(420px, 100%);
      padding: 22px;
    }

    .time-picker-header {
      margin-bottom: 14px;
      text-align: center;
    }

    .time-picker-title {
      margin: 0 0 6px;
      font-size: 22px;
      font-weight: 800;
    }

    .time-picker-current {
      display: inline-flex;
      align-items: center;
      justify-content: center;
      min-width: 120px;
      padding: 8px 16px;
      border-radius: 999px;
      background: #eef5ff;
      color: var(--primary);
      font-size: 28px;
      font-weight: 800;
      letter-spacing: 0.04em;
    }

    .time-picker-wheels {
      display: grid;
      grid-template-columns: 1fr auto 1fr;
      gap: 10px;
      align-items: start;
      margin-top: 14px;
    }

    .time-wheel-colon {
      padding-top: 78px;
      color: #9db0c7;
      font-size: 28px;
      font-weight: 800;
    }

    .time-wheel-label {
      margin-bottom: 8px;
      text-align: center;
      color: var(--muted);
      font-size: 12px;
      font-weight: 700;
      letter-spacing: 0.06em;
    }

    .time-wheel {
      height: 220px;
      overflow-y: auto;
      padding: 12px 10px;
      border: 1px solid var(--border);
      border-radius: 18px;
      background: #f8fbff;
      scroll-behavior: smooth;
    }

    .time-wheel-item {
      display: flex;
      align-items: center;
      justify-content: center;
      height: 42px;
      margin-bottom: 6px;
      border-radius: 12px;
      color: #7d8ea4;
      font-size: 18px;
      font-weight: 700;
      cursor: pointer;
      transition: background 0.15s ease, color 0.15s ease, transform 0.15s ease;
    }

    .time-wheel-item:last-child {
      margin-bottom: 0;
    }

    .time-wheel-item:hover {
      background: #eaf2ff;
      color: var(--primary);
    }

    .time-wheel-item.active {
      background: var(--primary);
      color: #ffffff;
      transform: scale(1.02);
      box-shadow: 0 10px 24px rgba(22, 100, 216, 0.22);
    }

    .toast {
      position: fixed;
      left: 50%;
      bottom: 28px;
      transform: translateX(-50%) translateY(16px);
      padding: 12px 18px;
      border-radius: 999px;
      background: rgba(20, 27, 38, 0.94);
      color: #ffffff;
      font-size: 13px;
      font-weight: 700;
      opacity: 0;
      pointer-events: none;
      transition: opacity 0.22s ease, transform 0.22s ease;
      z-index: 1200;
    }

    .toast.show {
      opacity: 1;
      transform: translateX(-50%) translateY(0);
    }

    .pdf-exporting .drag-handle,
    .pdf-exporting .col-drag,
    .pdf-exporting .col-index,
    .pdf-exporting .action-col,
    .pdf-exporting .row-delete-anchor,
    .pdf-exporting .row-copy-btn,
    .pdf-exporting .img-delete-btn,
    .pdf-exporting .add-row-btn,
    .pdf-exporting .table-toolbar,
    .pdf-exporting .page-actions .btn:not(.btn-pdf-keep),
    .pdf-exporting .plus-sign {
      display: none !important;
    }

    .pdf-exporting .upload-box {
      border: 1px solid #d9dfe8;
    }

    @media (max-width: 1100px) {
      .project-info-bar {
        grid-template-columns: repeat(2, minmax(0, 1fr));
      }
    }

    @media (max-width: 760px) {
      .app-shell {
        padding: 20px 14px 36px;
      }

      .hero,
      .page-head {
        flex-direction: column;
      }

      .project-info-bar,
      .form-grid.two-col {
        grid-template-columns: 1fr;
      }

      .hero h1 {
        font-size: 28px;
      }
    }
  </style>
</head>
<body>
  <input type="file" id="global-image-input" accept="image/*" hidden>
  <input type="file" id="project-json-input" accept=".json,application/json" hidden>
  <input type="file" id="project-csv-input" accept=".csv,text/csv" hidden>

  <div class="app-shell">
    <section id="home-view">
      <div class="hero">
        <div>
          <div class="hero-badge">项目管理主页</div>
          <h1>一个主页，集中管理所有项目</h1>
          <p>每个项目都可以独立保存自己的分镜计划、项目资料和参考图。点击查看项目时，需要先输入项目密码，适合你把不同项目放在同一个入口统一管理。</p>
        </div>
        <div>
          <button class="btn btn-primary" id="open-create-project">+ 新建项目</button>
        </div>
      </div>

      <div class="section-title">
        <div>
          <h2>项目列表</h2>
          <p>点击“查看项目”后需要输入密码才可进入。</p>
        </div>
      </div>

      <div id="project-grid" class="project-grid"></div>
      <div id="empty-projects" class="empty-state hidden">
        还没有项目，先创建一个项目开始使用。
      </div>
    </section>

    <section id="project-view" class="hidden">
      <div class="page-head">
        <div class="page-head-left">
          <h2 id="project-page-title">项目详情</h2>
          <p id="project-page-desc">已进入项目，可在这里维护分镜和项目信息。</p>
        </div>
        <div class="page-actions">
          <button class="btn btn-ghost" id="back-home-btn">← 返回主页</button>
          <button class="btn btn-ghost" id="import-csv-btn">📁 导入 CSV</button>
          <button class="btn btn-ghost" id="import-json-btn">📥 导入 JSON</button>
          <button class="btn btn-ghost" id="export-json-btn">📦 导出 JSON</button>
          <button class="btn btn-ghost" id="export-html-btn">🌐 导出 HTML</button>
          <button class="btn btn-secondary" id="save-project-btn">💾 保存项目</button>
          <button class="btn btn-primary btn-pdf-keep" id="export-pdf-btn">📄 导出 PDF</button>
        </div>
      </div>

      <div class="project-info-bar" id="project-info-bar">
        <div class="info-field">
          <label>项目名称</label>
          <div contenteditable="true" data-info-field="name"></div>
        </div>
        <div class="info-field">
          <label>拍摄日期</label>
          <div contenteditable="true" data-info-field="date"></div>
        </div>
        <div class="info-field">
          <label>导演</label>
          <div contenteditable="true" data-info-field="director"></div>
        </div>
        <div class="info-field">
          <label>拍摄地点</label>
          <div contenteditable="true" data-info-field="location"></div>
        </div>
        <div class="info-field">
          <label>总时长</label>
          <div contenteditable="true" data-info-field="duration"></div>
        </div>
      </div>

      <div class="table-card" id="project-export-area">
        <div class="table-toolbar">
          <p>当前项目共有 <strong id="row-count">0</strong> 个镜头。</p>
        </div>
        <div class="table-wrap">
          <table id="plan-table">
            <thead>
              <tr>
                <th class="col-drag"></th>
                <th class="col-index">#</th>
                <th>时间</th>
                <th>阶段 / 部门</th>
                <th>参考图</th>
                <th>拍摄内容</th>
                <th>镜头焦段</th>
                <th>运镜</th>
                <th class="action-col">复制</th>
              </tr>
            </thead>
            <tbody id="table-body"></tbody>
          </table>
        </div>
        <button class="add-row-btn" id="add-row-btn">＋ 添加新镜头</button>
      </div>
    </section>
  </div>

  <div id="project-modal-backdrop" class="modal-backdrop hidden">
    <div class="modal">
      <h3 id="project-modal-title">新建项目</h3>
      <p>创建一个新的项目卡片，设置基本信息和访问密码。</p>
      <div class="form-grid two-col">
        <div class="field">
          <label for="project-name-input">项目名称</label>
          <input id="project-name-input" type="text" placeholder="例如：品牌宣传片 A 版">
        </div>
        <div class="field">
          <label for="project-password-input">查看密码</label>
          <input id="project-password-input" type="password" placeholder="输入查看该项目的密码">
        </div>
        <div class="field">
          <label for="project-date-input">拍摄日期</label>
          <input id="project-date-input" type="text" placeholder="例如：2026-05-18">
        </div>
        <div class="field">
          <label for="project-director-input">导演 / 负责人</label>
          <input id="project-director-input" type="text" placeholder="例如：张导演">
        </div>
      </div>
      <div class="form-grid" style="margin-top: 14px;">
        <div class="field">
          <label for="project-location-input">拍摄地点</label>
          <input id="project-location-input" type="text" placeholder="例如：上海 / 杭州">
        </div>
        <div class="field">
          <label for="project-duration-input">总时长</label>
          <input id="project-duration-input" type="text" placeholder="例如：约 3 分钟">
        </div>
        <div class="field">
          <label for="project-desc-input">项目简介</label>
          <textarea id="project-desc-input" placeholder="简单描述这个项目的用途、目标或当前进度。"></textarea>
        </div>
      </div>
      <div class="error-text" id="project-modal-error"></div>
      <div class="modal-actions">
        <button class="btn btn-ghost" id="cancel-project-modal">取消</button>
        <button class="btn btn-primary" id="confirm-project-modal">保存项目</button>
      </div>
    </div>
  </div>

  <div id="password-modal-backdrop" class="modal-backdrop hidden">
    <div class="modal">
      <h3>输入项目密码</h3>
      <p id="password-modal-desc">请输入密码后查看项目内容。</p>
      <div class="field">
        <label for="password-entry-input">项目密码</label>
        <input id="password-entry-input" type="password" placeholder="请输入密码">
      </div>
      <div class="hint">只有输入正确密码，才会进入该项目详情页。</div>
      <div class="error-text" id="password-error"></div>
      <div class="modal-actions">
        <button class="btn btn-ghost" id="cancel-password-modal">取消</button>
        <button class="btn btn-primary" id="confirm-password-modal">进入项目</button>
      </div>
    </div>
  </div>

  <div id="time-picker-backdrop" class="modal-backdrop hidden">
    <div class="modal time-picker-modal">
      <div class="time-picker-header">
        <h3 class="time-picker-title" id="time-picker-title">设置时间</h3>
        <div class="time-picker-current" id="time-picker-current">0:00</div>
      </div>
      <div class="time-picker-wheels">
        <div>
          <div class="time-wheel-label">分钟</div>
          <div class="time-wheel" id="minute-wheel"></div>
        </div>
        <div class="time-wheel-colon">:</div>
        <div>
          <div class="time-wheel-label">秒钟</div>
          <div class="time-wheel" id="second-wheel"></div>
        </div>
      </div>
      <div class="modal-actions">
        <button class="btn btn-ghost" id="cancel-time-picker">取消</button>
        <button class="btn btn-primary" id="confirm-time-picker">确认</button>
      </div>
    </div>
  </div>

  <div id="toast" class="toast"></div>

  <script>
    const STORAGE_KEY = "project_dashboard_v1";

    const defaultRows = [
      {
        time: "0:00 - 0:15",
        dept: "灵感迸发\n(选题策划部)",
        img: "",
        content: "会议桌前讨论选题方向，白板快速记录关键词，建立拍摄主题。",
        lens: "28mm 广角，中景切特写",
        movement: "轻手持推进，最后快速推向白板重点。"
      },
      {
        time: "0:15 - 0:30",
        dept: "采访编辑部",
        img: "",
        content: "采访提纲敲定，录音笔启动，团队同步问题逻辑。",
        lens: "50mm 特写",
        movement: "小范围横移，镜头跟随提问动作。"
      },
      {
        time: "0:30 - 0:45",
        dept: "视觉设计部",
        img: "",
        content: "设计师在屏幕前调整版式和动效节奏，形成画面基调。",
        lens: "75mm 近景",
        movement: "平稳滑轨，突出屏幕和眼神细节。"
      }
    ];

    const defaultProjects = [
      {
        id: createId(),
        password: "123456",
        title: "品牌宣传片总版",
        description: "用于统一管理品牌主宣传片的分镜与拍摄信息。",
        info: {
          name: "品牌宣传片总版",
          date: "待定",
          director: "待定",
          location: "待定",
          duration: "约 3 分钟"
        },
        rows: structuredCloneRows(defaultRows)
      },
      {
        id: createId(),
        password: "abc888",
        title: "客户案例项目",
        description: "展示客户成果的案例型视频项目，可单独维护。",
        info: {
          name: "客户案例项目",
          date: "待定",
          director: "待定",
          location: "待定",
          duration: "约 90 秒"
        },
        rows: [
          {
            time: "0:00 - 0:10",
            dept: "案例开场",
            img: "",
            content: "客户品牌 Logo 出现，快速建立品牌识别。",
            lens: "35mm",
            movement: "稳定器推进。"
          },
          {
            time: "0:10 - 0:22",
            dept: "客户访谈",
            img: "",
            content: "客户受访，讲述合作成果和核心数据。",
            lens: "50mm",
            movement: "固定中景，轻微滑轨。"
          }
        ]
      }
    ];

    const state = {
      projects: [],
      currentProjectId: null,
      pendingProjectId: null,
      editingProjectId: null,
      currentUploadBox: null,
      toastTimer: null,
      sortable: null,
      timePicker: {
        activeTag: null,
        minute: 0,
        second: 0
      }
    };

    const homeView = document.getElementById("home-view");
    const projectView = document.getElementById("project-view");
    const projectGrid = document.getElementById("project-grid");
    const emptyProjects = document.getElementById("empty-projects");
    const tableBody = document.getElementById("table-body");
    const rowCount = document.getElementById("row-count");
    const projectPageTitle = document.getElementById("project-page-title");
    const projectPageDesc = document.getElementById("project-page-desc");
    const imageInput = document.getElementById("global-image-input");
    const toastEl = document.getElementById("toast");
    const timePickerBackdrop = document.getElementById("time-picker-backdrop");
    const minuteWheel = document.getElementById("minute-wheel");
    const secondWheel = document.getElementById("second-wheel");

    const projectModalBackdrop = document.getElementById("project-modal-backdrop");
    const passwordModalBackdrop = document.getElementById("password-modal-backdrop");

    document.addEventListener("DOMContentLoaded", init);

    function init() {
      loadProjects();
      renderProjectCards();
      bindGlobalEvents();
      initSortable();
    }

    function bindGlobalEvents() {
      document.getElementById("open-create-project").addEventListener("click", () => openProjectModal());
      document.getElementById("cancel-project-modal").addEventListener("click", closeProjectModal);
      document.getElementById("confirm-project-modal").addEventListener("click", submitProjectModal);
      document.getElementById("cancel-password-modal").addEventListener("click", closePasswordModal);
      document.getElementById("confirm-password-modal").addEventListener("click", checkProjectPassword);
      document.getElementById("back-home-btn").addEventListener("click", backToHome);
      document.getElementById("import-csv-btn").addEventListener("click", () => {
        document.getElementById("project-csv-input").click();
      });
      document.getElementById("import-json-btn").addEventListener("click", () => {
        document.getElementById("project-json-input").click();
      });
      document.getElementById("export-json-btn").addEventListener("click", exportCurrentProjectJSON);
      document.getElementById("export-html-btn").addEventListener("click", exportCurrentProjectHTML);
      document.getElementById("save-project-btn").addEventListener("click", saveCurrentProject);
      document.getElementById("export-pdf-btn").addEventListener("click", exportCurrentProjectPDF);
      document.getElementById("add-row-btn").addEventListener("click", () => {
        tableBody.appendChild(createRowElement());
        updateRowNumbers();
      });

      imageInput.addEventListener("change", handleImageInputChange);
      document.getElementById("project-json-input").addEventListener("change", handleProjectJSONImport);
      document.getElementById("project-csv-input").addEventListener("change", handleProjectCSVImport);
      tableBody.addEventListener("click", handleTableClick);
      tableBody.addEventListener("dragover", handleTableDragOver);
      tableBody.addEventListener("dragleave", handleTableDragLeave);
      tableBody.addEventListener("drop", handleTableDrop);

      document.getElementById("project-info-bar").addEventListener("input", debounce(saveCurrentProjectSilently, 500));
      tableBody.addEventListener("input", debounce(saveCurrentProjectSilently, 600));
      document.getElementById("cancel-time-picker").addEventListener("click", closeTimePicker);
      document.getElementById("confirm-time-picker").addEventListener("click", confirmTimePicker);

      timePickerBackdrop.addEventListener("click", (event) => {
        if (event.target === timePickerBackdrop) {
          closeTimePicker();
        }
      });

      projectModalBackdrop.addEventListener("click", (event) => {
        if (event.target === projectModalBackdrop) {
          closeProjectModal();
        }
      });

      passwordModalBackdrop.addEventListener("click", (event) => {
        if (event.target === passwordModalBackdrop) {
          closePasswordModal();
        }
      });

      document.addEventListener("keydown", (event) => {
        if (timePickerBackdrop.classList.contains("hidden")) {
          return;
        }
        if (event.key === "Escape") {
          closeTimePicker();
        }
        if (event.key === "Enter") {
          confirmTimePicker();
        }
      });

      buildTimeWheels();
    }

    function initSortable() {
      state.sortable = new Sortable(tableBody, {
        handle: ".drag-handle",
        animation: 160,
        ghostClass: "sortable-ghost",
        onEnd: () => {
          updateRowNumbers();
          saveCurrentProjectSilently();
        }
      });
    }

    function createId() {
      return "p_" + Math.random().toString(36).slice(2, 10);
    }

    function structuredCloneRows(rows) {
      return rows.map((row) => ({ ...row }));
    }

    function loadProjects() {
      try {
        const raw = localStorage.getItem(STORAGE_KEY);
        if (raw) {
          const parsed = JSON.parse(raw);
          if (Array.isArray(parsed) && parsed.length) {
            state.projects = parsed;
            return;
          }
        }
      } catch (error) {
        console.error("读取项目失败:", error);
      }
      state.projects = defaultProjects;
      persistProjects();
    }

    function persistProjects() {
      localStorage.setItem(STORAGE_KEY, JSON.stringify(state.projects));
    }

    function renderProjectCards() {
      projectGrid.innerHTML = "";
      emptyProjects.classList.toggle("hidden", state.projects.length > 0);

      state.projects.forEach((project) => {
        const card = document.createElement("article");
        card.className = "project-card";
        card.innerHTML = `
          <div class="project-card-header">
            <div>
              <h3>${escapeHTML(project.title || "未命名项目")}</h3>
              <p>${escapeHTML(project.description || "暂无项目简介")}</p>
            </div>
            <span class="status-pill">🔒 需密码访问</span>
          </div>
          <div class="project-meta">
            <div class="meta-item">
              <strong>拍摄日期</strong>
              <span>${escapeHTML(project.info?.date || "待定")}</span>
            </div>
            <div class="meta-item">
              <strong>导演</strong>
              <span>${escapeHTML(project.info?.director || "待定")}</span>
            </div>
            <div class="meta-item">
              <strong>地点</strong>
              <span>${escapeHTML(project.info?.location || "待定")}</span>
            </div>
            <div class="meta-item">
              <strong>镜头数</strong>
              <span>${Array.isArray(project.rows) ? project.rows.length : 0} 个</span>
            </div>
          </div>
          <div class="project-actions">
            <button class="btn btn-primary" data-action="open-project" data-id="${project.id}">查看项目</button>
            <button class="btn btn-secondary" data-action="edit-project" data-id="${project.id}">编辑信息</button>
            <button class="btn btn-danger" data-action="delete-project" data-id="${project.id}">删除项目</button>
          </div>
        `;
        projectGrid.appendChild(card);
      });

      projectGrid.querySelectorAll("[data-action]").forEach((button) => {
        button.addEventListener("click", handleProjectCardAction);
      });
    }

    function handleProjectCardAction(event) {
      const { action, id } = event.currentTarget.dataset;
      if (action === "open-project") {
        openPasswordModal(id);
      } else if (action === "edit-project") {
        openProjectModal(id);
      } else if (action === "delete-project") {
        deleteProject(id);
      }
    }

    function openProjectModal(projectId = null) {
      state.editingProjectId = projectId;
      clearProjectModalError();
      document.getElementById("project-modal-title").textContent = projectId ? "编辑项目" : "新建项目";

      const fields = getProjectModalFields();
      if (projectId) {
        const project = findProjectById(projectId);
        fields.name.value = project.title || "";
        fields.password.value = project.password || "";
        fields.date.value = project.info?.date || "";
        fields.director.value = project.info?.director || "";
        fields.location.value = project.info?.location || "";
        fields.duration.value = project.info?.duration || "";
        fields.desc.value = project.description || "";
      } else {
        Object.values(fields).forEach((field) => {
          field.value = "";
        });
      }

      projectModalBackdrop.classList.remove("hidden");
      fields.name.focus();
    }

    function closeProjectModal() {
      projectModalBackdrop.classList.add("hidden");
      state.editingProjectId = null;
    }

    function getProjectModalFields() {
      return {
        name: document.getElementById("project-name-input"),
        password: document.getElementById("project-password-input"),
        date: document.getElementById("project-date-input"),
        director: document.getElementById("project-director-input"),
        location: document.getElementById("project-location-input"),
        duration: document.getElementById("project-duration-input"),
        desc: document.getElementById("project-desc-input")
      };
    }

    function clearProjectModalError() {
      document.getElementById("project-modal-error").textContent = "";
    }

    function submitProjectModal() {
      const fields = getProjectModalFields();
      const title = fields.name.value.trim();
      const password = fields.password.value.trim();

      clearProjectModalError();

      if (!title) {
        document.getElementById("project-modal-error").textContent = "请输入项目名称。";
        return;
      }

      if (!password) {
        document.getElementById("project-modal-error").textContent = "请输入项目密码。";
        return;
      }

      if (state.editingProjectId) {
        const project = findProjectById(state.editingProjectId);
        project.title = title;
        project.password = password;
        project.description = fields.desc.value.trim();
        project.info = {
          name: title,
          date: fields.date.value.trim() || "待定",
          director: fields.director.value.trim() || "待定",
          location: fields.location.value.trim() || "待定",
          duration: fields.duration.value.trim() || "待定"
        };
        if (state.currentProjectId === project.id) {
          loadProjectIntoEditor(project.id);
        }
        showToast("项目信息已更新");
      } else {
        state.projects.unshift({
          id: createId(),
          password,
          title,
          description: fields.desc.value.trim(),
          info: {
            name: title,
            date: fields.date.value.trim() || "待定",
            director: fields.director.value.trim() || "待定",
            location: fields.location.value.trim() || "待定",
            duration: fields.duration.value.trim() || "待定"
          },
          rows: structuredCloneRows(defaultRows)
        });
        showToast("新项目已创建");
      }

      persistProjects();
      renderProjectCards();
      closeProjectModal();
    }

    function deleteProject(projectId) {
      const project = findProjectById(projectId);
      if (!project) {
        return;
      }

      const shouldDelete = confirm(`确定删除项目“${project.title}”吗？此操作不可撤销。`);
      if (!shouldDelete) {
        return;
      }

      state.projects = state.projects.filter((item) => item.id !== projectId);
      if (state.currentProjectId === projectId) {
        backToHome();
      }
      persistProjects();
      renderProjectCards();
      showToast("项目已删除");
    }

    function openPasswordModal(projectId) {
      state.pendingProjectId = projectId;
      document.getElementById("password-entry-input").value = "";
      document.getElementById("password-error").textContent = "";
      const project = findProjectById(projectId);
      document.getElementById("password-modal-desc").textContent = `请输入“${project.title}”的密码后查看项目内容。`;
      passwordModalBackdrop.classList.remove("hidden");
      document.getElementById("password-entry-input").focus();
    }

    function closePasswordModal() {
      passwordModalBackdrop.classList.add("hidden");
      state.pendingProjectId = null;
    }

    function checkProjectPassword() {
      const project = findProjectById(state.pendingProjectId);
      const inputPassword = document.getElementById("password-entry-input").value;
      const errorEl = document.getElementById("password-error");

      if (!project) {
        errorEl.textContent = "项目不存在。";
        return;
      }

      if (inputPassword !== project.password) {
        errorEl.textContent = "密码错误，请重新输入。";
        return;
      }

      closePasswordModal();
      openProject(project.id);
    }

    function openProject(projectId) {
      state.currentProjectId = projectId;
      loadProjectIntoEditor(projectId);
      homeView.classList.add("hidden");
      projectView.classList.remove("hidden");
    }

    function backToHome() {
      saveCurrentProjectSilently();
      state.currentProjectId = null;
      projectView.classList.add("hidden");
      homeView.classList.remove("hidden");
      renderProjectCards();
    }

    function loadProjectIntoEditor(projectId) {
      const project = findProjectById(projectId);
      if (!project) {
        return;
      }

      projectPageTitle.textContent = project.title || "未命名项目";
      projectPageDesc.textContent = project.description || "已进入项目，可在这里维护分镜和项目信息。";
      applyProjectInfo(project.info || {});
      renderProjectRows(project.rows || []);
    }

    function applyProjectInfo(info) {
      document.querySelectorAll("[data-info-field]").forEach((el) => {
        const key = el.dataset.infoField;
        el.textContent = info[key] || "";
      });
    }

    function renderProjectRows(rows) {
      tableBody.innerHTML = "";
      const sourceRows = Array.isArray(rows) && rows.length ? rows : defaultRows;
      sourceRows.forEach((row) => {
        tableBody.appendChild(createRowElement(row));
      });
      updateRowNumbers();
    }

    function createRowElement(row = {}) {
      const { start, end } = parseTimeRange(row.time || "0:00 - 0:00");
      const tr = document.createElement("tr");
      tr.innerHTML = `
        <td class="col-drag"><span class="drag-handle" title="拖动排序">☰</span></td>
        <td class="col-index"></td>
        <td class="time-cell">
          <div class="row-delete-anchor">
            <button class="icon-btn row-delete-btn" type="button" title="删除此行">✕</button>
          </div>
          <div class="time-range">
            <button class="time-tag" type="button" data-role="start" title="设置开始时间">
              <span class="time-tag-label">开始</span>
              <span class="time-tag-value">${escapeHTML(start)}</span>
              <span class="time-tag-arrow">▾</span>
            </button>
            <div class="time-separator">至</div>
            <button class="time-tag" type="button" data-role="end" title="设置结束时间">
              <span class="time-tag-label">结束</span>
              <span class="time-tag-value">${escapeHTML(end)}</span>
              <span class="time-tag-arrow">▾</span>
            </button>
          </div>
        </td>
        <td contenteditable="true">${escapeHTMLWithBreak(row.dept || "点击输入部门")}</td>
        <td>
          <div class="image-box ${row.img ? "has-image" : ""}">
            <button class="icon-btn img-delete-btn" type="button" title="删除图片">✕</button>
            <div class="upload-box" title="点击或拖拽上传图片">
              <span class="plus-sign">+</span>
              ${row.img ? `<img src="${row.img}" alt="参考图">` : ""}
            </div>
          </div>
        </td>
        <td contenteditable="true">${escapeHTML(row.content || "点击输入拍摄内容")}</td>
        <td contenteditable="true">${escapeHTML(row.lens || "点击输入焦段")}</td>
        <td contenteditable="true">${escapeHTML(row.movement || "点击输入运镜")}</td>
        <td class="action-col">
          <button class="icon-btn row-copy-btn" type="button" title="复制此行">⎘</button>
        </td>
      `;
      return tr;
    }

    function handleTableClick(event) {
      const deleteBtn = event.target.closest(".row-delete-btn");
      if (deleteBtn) {
        deleteBtn.closest("tr").remove();
        updateRowNumbers();
        saveCurrentProjectSilently();
        return;
      }

      const copyBtn = event.target.closest(".row-copy-btn");
      if (copyBtn) {
        const tr = copyBtn.closest("tr");
        const rowData = collectRowDataFromTr(tr);
        tr.after(createRowElement(rowData));
        updateRowNumbers();
        saveCurrentProjectSilently();
        showToast("已复制当前镜头");
        return;
      }

      const imgDeleteBtn = event.target.closest(".img-delete-btn");
      if (imgDeleteBtn) {
        const imageBox = imgDeleteBtn.closest(".image-box");
        clearImageBox(imageBox);
        saveCurrentProjectSilently();
        return;
      }

      const timeTag = event.target.closest(".time-tag");
      if (timeTag) {
        openTimePicker(timeTag);
        return;
      }

      const uploadBox = event.target.closest(".upload-box");
      if (uploadBox) {
        state.currentUploadBox = uploadBox;
        imageInput.click();
      }
    }

    function handleTableDragOver(event) {
      const uploadBox = event.target.closest(".upload-box");
      if (!uploadBox) {
        return;
      }
      event.preventDefault();
      uploadBox.classList.add("drag-over");
    }

    function handleTableDragLeave(event) {
      const uploadBox = event.target.closest(".upload-box");
      if (uploadBox) {
        uploadBox.classList.remove("drag-over");
      }
    }

    function handleTableDrop(event) {
      const uploadBox = event.target.closest(".upload-box");
      if (!uploadBox) {
        return;
      }
      event.preventDefault();
      uploadBox.classList.remove("drag-over");
      const file = event.dataTransfer.files[0];
      if (file && file.type.startsWith("image/")) {
        displayImageInBox(file, uploadBox);
      }
    }

    function handleImageInputChange(event) {
      const file = event.target.files[0];
      if (file && state.currentUploadBox) {
        displayImageInBox(file, state.currentUploadBox);
      }
      event.target.value = "";
      state.currentUploadBox = null;
    }

    function displayImageInBox(file, uploadBox) {
      const reader = new FileReader();
      reader.onload = (loadEvent) => {
        let img = uploadBox.querySelector("img");
        if (!img) {
          img = document.createElement("img");
          uploadBox.appendChild(img);
        }
        img.src = loadEvent.target.result;
        const plus = uploadBox.querySelector(".plus-sign");
        if (plus) {
          plus.style.display = "none";
        }
        uploadBox.closest(".image-box").classList.add("has-image");
        saveCurrentProjectSilently();
      };
      reader.readAsDataURL(file);
    }

    function clearImageBox(imageBox) {
      const uploadBox = imageBox.querySelector(".upload-box");
      const img = uploadBox.querySelector("img");
      const plus = uploadBox.querySelector(".plus-sign");
      if (img) {
        img.remove();
      }
      if (plus) {
        plus.style.display = "";
      }
      imageBox.classList.remove("has-image");
    }

    function collectProjectInfoFromEditor() {
      const info = {};
      document.querySelectorAll("[data-info-field]").forEach((el) => {
        info[el.dataset.infoField] = el.textContent.trim();
      });
      return info;
    }

    function collectRowData() {
      return Array.from(tableBody.querySelectorAll("tr")).map((tr) => collectRowDataFromTr(tr));
    }

    function collectRowDataFromTr(tr) {
      const cells = tr.querySelectorAll("td");
      const img = tr.querySelector(".upload-box img");
      const timeValues = tr.querySelectorAll(".time-tag-value");
      const start = timeValues[0]?.textContent.trim() || "0:00";
      const end = timeValues[1]?.textContent.trim() || "0:00";
      return {
        time: `${start} - ${end}`,
        dept: htmlToPlainText(cells[3]?.innerHTML || ""),
        img: img?.src || "",
        content: cells[5]?.innerText.trim() || "",
        lens: cells[6]?.innerText.trim() || "",
        movement: cells[7]?.innerText.trim() || ""
      };
    }

    function htmlToPlainText(html) {
      return html.replace(/<br\s*\/?>/gi, "\n").replace(/&nbsp;/g, " ").replace(/<[^>]+>/g, "").trim();
    }

    function updateRowNumbers() {
      Array.from(tableBody.querySelectorAll("tr")).forEach((tr, index) => {
        const indexCell = tr.querySelector(".col-index");
        if (indexCell) {
          indexCell.textContent = index + 1;
        }
      });
      rowCount.textContent = tableBody.querySelectorAll("tr").length;
    }

    function saveCurrentProject() {
      if (!state.currentProjectId) {
        return;
      }
      updateCurrentProjectFromEditor();
      persistProjects();
      renderProjectCards();
      showToast("项目已保存");
    }

    function saveCurrentProjectSilently() {
      if (!state.currentProjectId) {
        return;
      }
      updateCurrentProjectFromEditor();
      persistProjects();
      renderProjectCards();
    }

    function updateCurrentProjectFromEditor() {
      const project = findProjectById(state.currentProjectId);
      if (!project) {
        return;
      }
      const info = collectProjectInfoFromEditor();
      project.info = {
        ...project.info,
        ...info
      };
      project.title = info.name || project.title;
      project.rows = collectRowData();
      projectPageTitle.textContent = project.title;
    }

    async function exportCurrentProjectPDF() {
      if (!state.currentProjectId) {
        return;
      }

      saveCurrentProjectSilently();

      const exportArea = document.getElementById("project-export-area");
      const projectName = findProjectById(state.currentProjectId)?.title || "项目分镜";

      exportArea.classList.add("pdf-exporting");
      try {
        await html2pdf().set({
          margin: [0.35, 0.35, 0.35, 0.35],
          filename: `${projectName}.pdf`,
          image: { type: "jpeg", quality: 0.98 },
          html2canvas: { scale: 2, useCORS: true },
          jsPDF: { unit: "in", format: "a4", orientation: "landscape" }
        }).from(exportArea).save();
      } catch (error) {
        console.error("导出 PDF 失败:", error);
        showToast("导出 PDF 失败，请稍后重试");
      } finally {
        exportArea.classList.remove("pdf-exporting");
      }
    }

    function buildTimeWheels() {
      minuteWheel.innerHTML = "";
      secondWheel.innerHTML = "";

      for (let minute = 0; minute <= 299; minute += 1) {
        const item = document.createElement("div");
        item.className = "time-wheel-item";
        item.dataset.type = "minute";
        item.dataset.value = String(minute);
        item.textContent = String(minute);
        item.addEventListener("click", () => {
          state.timePicker.minute = minute;
          syncTimePickerUI();
          item.scrollIntoView({ block: "center", behavior: "smooth" });
        });
        minuteWheel.appendChild(item);
      }

      for (let second = 0; second <= 59; second += 1) {
        const item = document.createElement("div");
        item.className = "time-wheel-item";
        item.dataset.type = "second";
        item.dataset.value = String(second);
        item.textContent = String(second).padStart(2, "0");
        item.addEventListener("click", () => {
          state.timePicker.second = second;
          syncTimePickerUI();
          item.scrollIntoView({ block: "center", behavior: "smooth" });
        });
        secondWheel.appendChild(item);
      }
    }

    function openTimePicker(tag) {
      state.timePicker.activeTag = tag;
      const label = tag.dataset.role === "start" ? "设置开始时间" : "设置结束时间";
      document.getElementById("time-picker-title").textContent = label;

      const current = parseSingleTime(tag.querySelector(".time-tag-value")?.textContent.trim() || "0:00");
      state.timePicker.minute = current.minute;
      state.timePicker.second = current.second;

      syncTimePickerUI();
      timePickerBackdrop.classList.remove("hidden");
    }

    function closeTimePicker() {
      timePickerBackdrop.classList.add("hidden");
      state.timePicker.activeTag = null;
    }

    function confirmTimePicker() {
      if (!state.timePicker.activeTag) {
        closeTimePicker();
        return;
      }

      const currentTag = state.timePicker.activeTag;
      const currentCell = currentTag.closest(".time-cell");
      const startTag = currentCell.querySelector('.time-tag[data-role="start"] .time-tag-value');
      const endTag = currentCell.querySelector('.time-tag[data-role="end"] .time-tag-value');
      const newValue = formatTime(state.timePicker.minute, state.timePicker.second);

      currentTag.querySelector(".time-tag-value").textContent = newValue;

      const startTime = parseSingleTime(startTag.textContent.trim());
      const endTime = parseSingleTime(endTag.textContent.trim());
      const startTotal = startTime.minute * 60 + startTime.second;
      const endTotal = endTime.minute * 60 + endTime.second;

      if (startTotal > endTotal) {
        if (currentTag.dataset.role === "start") {
          endTag.textContent = startTag.textContent.trim();
        } else {
          startTag.textContent = endTag.textContent.trim();
        }
      }

      closeTimePicker();
      saveCurrentProjectSilently();
    }

    function syncTimePickerUI() {
      document.getElementById("time-picker-current").textContent = formatTime(state.timePicker.minute, state.timePicker.second);
      minuteWheel.querySelectorAll(".time-wheel-item").forEach((item) => {
        item.classList.toggle("active", Number(item.dataset.value) === state.timePicker.minute);
      });
      secondWheel.querySelectorAll(".time-wheel-item").forEach((item) => {
        item.classList.toggle("active", Number(item.dataset.value) === state.timePicker.second);
      });

      minuteWheel.querySelector(`.time-wheel-item[data-value="${state.timePicker.minute}"]`)?.scrollIntoView({
        block: "center",
        behavior: "smooth"
      });
      secondWheel.querySelector(`.time-wheel-item[data-value="${state.timePicker.second}"]`)?.scrollIntoView({
        block: "center",
        behavior: "smooth"
      });
    }

    function parseTimeRange(value) {
      const parts = String(value || "0:00 - 0:00").split(/\s*[-–]\s*/);
      return {
        start: normalizeTimeString(parts[0] || "0:00"),
        end: normalizeTimeString(parts[1] || parts[0] || "0:00")
      };
    }

    function normalizeTimeString(value) {
      const parsed = parseSingleTime(value);
      return formatTime(parsed.minute, parsed.second);
    }

    function parseSingleTime(value) {
      const clean = String(value || "0:00").trim().replace(/\./g, ":");
      const parts = clean.split(":");
      if (parts.length === 1) {
        return {
          minute: Math.max(0, parseInt(parts[0], 10) || 0),
          second: 0
        };
      }
      return {
        minute: Math.max(0, parseInt(parts[0], 10) || 0),
        second: Math.min(59, Math.max(0, parseInt(parts[1], 10) || 0))
      };
    }

    function formatTime(minute, second) {
      return `${Math.max(0, minute)}:${String(Math.max(0, Math.min(59, second))).padStart(2, "0")}`;
    }

    function exportCurrentProjectJSON() {
      if (!state.currentProjectId) {
        return;
      }

      saveCurrentProjectSilently();
      const project = findProjectById(state.currentProjectId);
      if (!project) {
        return;
      }

      const exportPayload = {
        version: 1,
        exportedAt: new Date().toISOString(),
        project: {
          title: project.title,
          description: project.description || "",
          info: project.info || {},
          rows: Array.isArray(project.rows) ? project.rows : []
        }
      };

      const blob = new Blob([JSON.stringify(exportPayload, null, 2)], {
        type: "application/json;charset=utf-8"
      });
      const url = URL.createObjectURL(blob);
      const link = document.createElement("a");
      link.href = url;
      link.download = `${sanitizeFileName(project.title || "项目分镜表")}.json`;
      document.body.appendChild(link);
      link.click();
      link.remove();
      URL.revokeObjectURL(url);
      showToast("项目分镜表 JSON 已导出");
    }

    function exportCurrentProjectHTML() {
      if (!state.currentProjectId) {
        return;
      }

      saveCurrentProjectSilently();
      const project = findProjectById(state.currentProjectId);
      if (!project) {
        return;
      }

      const info = project.info || {};
      const rows = Array.isArray(project.rows) ? project.rows : [];
      const rowsHTML = rows.map((row, index) => `
        <tr>
          <td>${index + 1}</td>
          <td>${escapeHTML(row.time || "")}</td>
          <td>${escapeHTMLWithBreak(row.dept || "")}</td>
          <td>${row.img ? `<img src="${row.img}" alt="参考图">` : "无"}</td>
          <td>${escapeHTML(row.content || "")}</td>
          <td>${escapeHTML(row.lens || "")}</td>
          <td>${escapeHTML(row.movement || "")}</td>
        </tr>
      `).join("");

      const html = `<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>${escapeHTML(project.title || "项目页面")}</title>
  <style>
    body{margin:0;padding:32px;font-family:-apple-system,BlinkMacSystemFont,"Segoe UI",Roboto,"PingFang SC","Microsoft YaHei",sans-serif;background:#f3f5f9;color:#16202a}
    .wrap{max-width:1280px;margin:0 auto}
    .hero,.info,.table-card{background:#fff;border:1px solid #d9e1ec;border-radius:20px;box-shadow:0 18px 50px rgba(22,32,42,.08)}
    .hero{padding:28px;margin-bottom:18px}
    .hero h1{margin:0 0 8px;font-size:32px}
    .hero p{margin:0;color:#66768a;line-height:1.7}
    .info{display:grid;grid-template-columns:repeat(5,minmax(0,1fr));gap:14px;padding:18px;margin-bottom:18px}
    .field{padding:12px 14px;border-radius:14px;background:#f8fafc;border:1px solid #edf1f7}
    .field strong{display:block;margin-bottom:6px;font-size:12px;color:#66768a}
    .table-card{padding:18px}
    table{width:100%;border-collapse:collapse;font-size:14px;line-height:1.6}
    th,td{padding:12px 14px;border:1px solid #d9e1ec;vertical-align:top;text-align:left}
    th{background:#f7f9fc;color:#66768a;font-size:12px;font-weight:800}
    img{width:92px;height:72px;object-fit:cover;border-radius:10px;border:1px solid #d9e1ec}
    @media (max-width:900px){body{padding:18px}.info{grid-template-columns:1fr 1fr;overflow:auto}}
  </style>
</head>
<body>
  <div class="wrap">
    <section class="hero">
      <h1>${escapeHTML(project.title || "未命名项目")}</h1>
      <p>${escapeHTML(project.description || "项目页面导出文件")}</p>
    </section>
    <section class="info">
      <div class="field"><strong>项目名称</strong><span>${escapeHTML(info.name || "")}</span></div>
      <div class="field"><strong>拍摄日期</strong><span>${escapeHTML(info.date || "")}</span></div>
      <div class="field"><strong>导演</strong><span>${escapeHTML(info.director || "")}</span></div>
      <div class="field"><strong>拍摄地点</strong><span>${escapeHTML(info.location || "")}</span></div>
      <div class="field"><strong>总时长</strong><span>${escapeHTML(info.duration || "")}</span></div>
    </section>
    <section class="table-card">
      <table>
        <thead>
          <tr>
            <th>#</th>
            <th>时间</th>
            <th>阶段 / 部门</th>
            <th>参考图</th>
            <th>拍摄内容</th>
            <th>镜头焦段</th>
            <th>运镜</th>
          </tr>
        </thead>
        <tbody>${rowsHTML}</tbody>
      </table>
    </section>
  </div>
</body>
</html>`;

      const blob = new Blob([html], { type: "text/html;charset=utf-8" });
      const url = URL.createObjectURL(blob);
      const link = document.createElement("a");
      link.href = url;
      link.download = `${sanitizeFileName(project.title || "项目页面")}.html`;
      document.body.appendChild(link);
      link.click();
      link.remove();
      URL.revokeObjectURL(url);
      showToast("当前项目页面 HTML 已导出");
    }

    function handleProjectJSONImport(event) {
      const file = event.target.files[0];
      if (!file || !state.currentProjectId) {
        event.target.value = "";
        return;
      }

      const reader = new FileReader();
      reader.onload = (loadEvent) => {
        try {
          const parsed = JSON.parse(loadEvent.target.result);
          importProjectFromJSON(parsed);
        } catch (error) {
          console.error("JSON 导入失败:", error);
          showToast("JSON 文件格式不正确");
        } finally {
          event.target.value = "";
        }
      };
      reader.readAsText(file, "utf-8");
    }

    function handleProjectCSVImport(event) {
      const file = event.target.files[0];
      if (!file || !state.currentProjectId) {
        event.target.value = "";
        return;
      }

      const reader = new FileReader();
      reader.onload = (loadEvent) => {
        try {
          const csvText = loadEvent.target.result;
          const rows = parseCSV(csvText);
          importProjectFromCSVRows(rows);
        } catch (error) {
          console.error("CSV 导入失败:", error);
          showToast("CSV 文件读取失败");
        } finally {
          event.target.value = "";
        }
      };
      reader.readAsText(file, "utf-8");
    }

    function importProjectFromCSVRows(csvRows) {
      if (!Array.isArray(csvRows) || csvRows.length === 0) {
        showToast("CSV 文件里没有可导入的数据");
        return;
      }

      const normalizedRows = csvRows
        .map((row) => row.map((cell) => String(cell ?? "").trim()))
        .filter((row) => row.some((cell) => cell !== ""));

      if (!normalizedRows.length) {
        showToast("CSV 文件里没有可导入的数据");
        return;
      }

      const headerIndexMap = buildCSVHeaderIndexMap(normalizedRows[0]);
      const hasHeader = Object.keys(headerIndexMap).length > 0;
      const dataRows = hasHeader ? normalizedRows.slice(1) : normalizedRows;

      const mappedRows = dataRows
        .map((row) => mapCSVRowToStoryboard(row, headerIndexMap, hasHeader))
        .filter((row) => Object.values(row).some((value) => String(value).trim() !== ""));

      if (!mappedRows.length) {
        showToast("没有识别到可匹配的分镜字段");
        return;
      }

      const project = findProjectById(state.currentProjectId);
      if (!project) {
        return;
      }

      project.rows = mappedRows;
      persistProjects();
      loadProjectIntoEditor(project.id);
      renderProjectCards();
      showToast(`CSV 已导入 ${mappedRows.length} 条分镜`);
    }

    function buildCSVHeaderIndexMap(headerRow) {
      const aliasMap = {
        time: ["时间", "时段", "时间段", "time", "timeline", "start-end"],
        dept: ["阶段", "部门", "阶段/部门", "阶段 / 部门", "dept", "department", "section"],
        content: ["拍摄内容", "内容", "脚本", "文案", "content", "scene", "description"],
        lens: ["镜头焦段", "焦段", "镜头", "lens", "focal", "shot"],
        movement: ["运镜", "机位", "镜头运动", "movement", "camera movement", "motion"],
        img: ["参考图", "图片", "镜号参考图", "image", "img", "photo"],
        title: ["镜号", "编号", "title", "shot no", "shot_no"]
      };

      const indexMap = {};
      headerRow.forEach((cell, index) => {
        const normalizedCell = normalizeCSVHeader(cell);
        Object.entries(aliasMap).forEach(([field, aliases]) => {
          if (indexMap[field] !== undefined) {
            return;
          }
          const matched = aliases.some((alias) => normalizedCell === normalizeCSVHeader(alias));
          if (matched) {
            indexMap[field] = index;
          }
        });
      });

      return indexMap;
    }

    function normalizeCSVHeader(value) {
      return String(value || "")
        .toLowerCase()
        .replace(/\s+/g, "")
        .replace(/[()（）/_-]/g, "");
    }

    function mapCSVRowToStoryboard(row, headerIndexMap, hasHeader) {
      if (hasHeader) {
        return {
          time: getCSVCell(row, headerIndexMap.time) || "0:00 - 0:00",
          dept: getCSVCell(row, headerIndexMap.dept) || getCSVCell(row, headerIndexMap.title) || "",
          img: getCSVCell(row, headerIndexMap.img) || "",
          content: getCSVCell(row, headerIndexMap.content) || "",
          lens: getCSVCell(row, headerIndexMap.lens) || "",
          movement: getCSVCell(row, headerIndexMap.movement) || ""
        };
      }

      return {
        time: row[0] || "0:00 - 0:00",
        dept: row[1] || "",
        img: row[2] || "",
        content: row[3] || "",
        lens: row[4] || "",
        movement: row[5] || ""
      };
    }

    function getCSVCell(row, index) {
      if (index === undefined || index === null) {
        return "";
      }
      return String(row[index] ?? "").trim();
    }

    function parseCSV(text) {
      const result = [];
      let row = [];
      let value = "";
      let inQuotes = false;

      for (let i = 0; i < text.length; i += 1) {
        const char = text[i];
        const nextChar = text[i + 1];

        if (char === '"' && inQuotes && nextChar === '"') {
          value += '"';
          i += 1;
        } else if (char === '"') {
          inQuotes = !inQuotes;
        } else if (char === "," && !inQuotes) {
          row.push(value);
          value = "";
        } else if ((char === "\n" || char === "\r") && !inQuotes) {
          if (char === "\r" && nextChar === "\n") {
            i += 1;
          }
          row.push(value);
          result.push(row);
          row = [];
          value = "";
        } else {
          value += char;
        }
      }

      if (value !== "" || row.length > 0) {
        row.push(value);
        result.push(row);
      }

      return result;
    }

    function importProjectFromJSON(data) {
      const payload = data?.project || data;
      if (!payload || !Array.isArray(payload.rows)) {
        showToast("未找到可导入的分镜表数据");
        return;
      }

      const project = findProjectById(state.currentProjectId);
      if (!project) {
        return;
      }

      project.title = String(payload.title || project.title || "未命名项目").trim();
      project.description = String(payload.description || project.description || "").trim();

      const incomingInfo = payload.info && typeof payload.info === "object" ? payload.info : {};
      project.info = {
        name: String(incomingInfo.name || project.title || "").trim(),
        date: String(incomingInfo.date || "待定").trim(),
        director: String(incomingInfo.director || "待定").trim(),
        location: String(incomingInfo.location || "待定").trim(),
        duration: String(incomingInfo.duration || "待定").trim()
      };

      project.rows = payload.rows.map((row) => ({
        time: String(row.time || "0:00 - 0:00").trim(),
        dept: String(row.dept || "").trim(),
        img: String(row.img || "").trim(),
        content: String(row.content || "").trim(),
        lens: String(row.lens || "").trim(),
        movement: String(row.movement || "").trim()
      }));

      persistProjects();
      loadProjectIntoEditor(project.id);
      renderProjectCards();
      showToast("JSON 已导入当前项目");
    }

    function findProjectById(projectId) {
      return state.projects.find((project) => project.id === projectId);
    }

    function showToast(message) {
      toastEl.textContent = message;
      toastEl.classList.add("show");
      clearTimeout(state.toastTimer);
      state.toastTimer = setTimeout(() => {
        toastEl.classList.remove("show");
      }, 2200);
    }

    function sanitizeFileName(name) {
      return String(name).replace(/[\\/:*?"<>|]+/g, "_").trim() || "项目分镜表";
    }

    function escapeHTML(value) {
      return String(value ?? "")
        .replace(/&/g, "&amp;")
        .replace(/</g, "&lt;")
        .replace(/>/g, "&gt;")
        .replace(/"/g, "&quot;")
        .replace(/'/g, "&#39;");
    }

    function escapeHTMLWithBreak(value) {
      return escapeHTML(value).replace(/\n/g, "<br>");
    }

    function debounce(fn, delay) {
      let timer = null;
      return (...args) => {
        clearTimeout(timer);
        timer = setTimeout(() => fn(...args), delay);
      };
    }
  </script>
</body>
</html>
