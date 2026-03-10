<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <title><?= isset($title) ? html_escape($title).' - ' : '' ?><?= html_escape($app_name ?? 'CI3 Test') ?></title>
  <!-- Bootstrap 3.4.1 -->
  <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/css/bootstrap.min.css">

  <!-- DataTables Bootstrap 3 -->
  <link rel="stylesheet" href="https://cdn.datatables.net/1.13.8/css/dataTables.bootstrap.min.css">
  <link href="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/css/select2.min.css" rel="stylesheet" />
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap-datepicker/1.9.0/css/bootstrap-datepicker.min.css">


  <style>
    body { background:#f5f5f5; padding-top:50px; }
    .sidebar {
      width:220px; position:fixed; top:50px; bottom:0;
      background:#fff; border-right:1px solid #ddd; padding:15px; overflow-y:auto;
    }
    .content { margin-left:230px; padding:20px; }
    @media (max-width:768px){
      .sidebar{ position:static; width:100%; }
      .content{ margin-left:0; }
    }
    /* Utility kecil pengganti gap/me-2/ms-auto */
    .mr-10 { margin-right:10px; }
    .mb-10 { margin-bottom:10px; }
  </style>
</head>
<body>
<nav class="navbar navbar-default navbar-fixed-top">
  <div class="container-fluid">
    <div class="navbar-header">
      <a class="navbar-brand" href="<?= site_url('dashboard') ?>">
        <?= html_escape($app_name ?? 'Utomo Test') ?>
      </a>
    </div>
  </div>
</nav>
