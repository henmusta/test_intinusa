<div class="clearfix">
  <h3 class="pull-left">Barang</h3>
  <a href="<?= site_url('barang/create') ?>" class="btn btn-primary pull-right">Tambah Barang</a>
</div>
<hr>

<div class="panel panel-default">
  <div class="panel-body">
    <table id="tblProducts" class="table table-striped table-bordered">
      <thead>
        <!-- 'id', 'nama', 'customers', 'kategori_barang', 'harga', 'tanggal' -->
        <tr>
          <th>id</th>
          <th>nama</th>
          <th>kategori_barang</th>
          <th class="text-right">harga</th>
          <th class="text-right">tanggal</th>
          <th width="120">Action</th>
        </tr>
      </thead>
    </table>
  </div>
</div>
<?php ob_start(); ?>
<script>
let table;
$(function () {
    table = $('#tblProducts').DataTable({
        processing: true,
        serverSide: true,
        ajax: "<?= site_url('barang/datatables') ?>",
        columns: [
            { data: 'id' },
            { data: 'nama' },
            { data: 'kategori_nama' },
            {
            data: "harga",
            className: 'text-right',
              render: function(data, type, row) {
                  if (data == null || data == 0) return 'Rp 0';
                  
                  return new Intl.NumberFormat('id-ID', {
                      style: 'currency',
                      currency: 'IDR',
                      minimumFractionDigits: 0
                  }).format(data);
              }
            },
            {
                data: 'tanggal',
                className: 'text-right'
            },
            {
                data: null,
                orderable: false,
                searchable: false,
                render: function (data, type, row) {
                    const editUrl = "<?= site_url('barang/edit/') ?>" + row.id;
                    return `
                        <div class="btn-group">
                            <a href="${editUrl}" class="btn btn-sm btn-warning">
                                <i class="fa fa-edit"></i> Edit
                            </a>
                            <button type="button"
                                class="btn btn-sm btn-danger"
                                onclick="deleteBarang(${row.id})">
                                <i class="fa fa-trash"></i> Hapus
                            </button>
                        </div>
                    `;
                }
            }
        ]
    });

    window.deleteBarang = function (id) {
        if (!confirm('Apakah Anda yakin ingin menghapus data ini?')) {
            return;
        }

        $.ajax({
            url: "<?= site_url('barang/delete') ?>/" + id,
            type: "POST",
            dataType: "json",
            success: function (res) {
                if (res.status === "success") {
                    alert(res.message);
                    table.ajax.reload(null, false);
                } else {
                    alert(res.message || 'Gagal menghapus data.');
                }
            },
            error: function () {
                alert('Terjadi kesalahan server.');
            }
        });
    };

});
</script>

<?php $script = ob_get_clean(); ?>
<?php $this->load->vars(['footer_script' => $script]); ?>
