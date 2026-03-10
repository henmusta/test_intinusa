<div class="clearfix">
  <div class="pull-left">
    <h3 style="margin-top:0; margin-bottom:5px;">
      <?= html_escape($title ?? 'Barang Form') ?>
    </h3>
  </div>

  <a class="btn btn-default pull-right" href="<?= site_url('barang') ?>">Back</a>
</div>
<hr>

<div class="panel panel-default">
  <div class="panel-body">
    <form method="post" action="<?= site_url($url) ?>" id="form">
      <?= form_hidden(
        $this->security->get_csrf_token_name(),
        $this->security->get_csrf_hash()
      ); ?>

      <div class="row">
        <div class="col-sm-3">
          <div class="form-group">
            <label>Nama</label>
            <input
              name="nama"
              class="form-control"
              value="<?= html_escape($barang->nama ?? '') ?>"
              placeholder="test">
          </div>
        </div>

        <div class="col-sm-3">
          <div class="form-group">
            <label>Kategori</label>
            <select name="kategori_id" id="kategori_barang" class="form-control">
              <?php 
                $selected_id = $barang->kategori_id ?? '';
                $selected_text = $barang->kategori_nama ?? $barang->nama_kategori ?? '';
                
                if (!empty($selected_id) && !empty($selected_text)): 
              ?>
                <option value="<?= $selected_id ?>" selected><?= html_escape($selected_text) ?></option>
              <?php else: ?>
                <option value=""></option>
              <?php endif; ?>
            </select>
          </div>
        </div>

   
        <div class="col-sm-3">
          <div class="form-group">
            <label>Harga</label>
            <input
              name="harga"
              class="form-control"
              value="<?= html_escape($barang->harga ?? '') ?>"
              placeholder="10000">
          </div>
        </div>

        <div class="col-sm-3">
          <div class="form-group">
            <label>Tanggal Pembelian</label>
            <input
              id="datapicker"
              name="tanggal"
              class="form-control"
              value="<?= html_escape($barang->tanggal ?? '') ?>"
              placeholder="Pilih Tanggal">
          </div>
        </div>
    
        <div class="col-sm-12">
          <button class="btn btn-primary" type="submit">Save</button>
        </div>

      
      </div>
    </form>
  </div>
</div>
<?php ob_start(); ?>
<script>
$(function () {
    $('#datapicker').datepicker({
        format: 'yyyy-mm-dd',
        autoclose: true,
        todayHighlight: true
    });

    // Inisialisasi Select2
    $('#kategori_barang').select2({
        placeholder: "Pilih Kategori",
        allowClear: true,
        ajax: {
            url: "<?= site_url('barang/ajax_select2_kategori_barang') ?>",
            dataType: 'json',
            delay: 250,
            data: function (params) {
                return {
                    q: params.term
                };
            },
            processResults: function (data) {
                return {
                    results: data.results
                };
            },
            cache: true
        }
    });


    $("#form").on("submit", function (e) {
        e.preventDefault();

        let form          = $(this);
        let btnSubmit     = form.find("[type='submit']");
        let btnSubmitHtml = btnSubmit.html();
        let url           = form.attr("action");
        let data          = new FormData(this);

        $.ajax({
            type: "POST",
            url: url,
            data: data,

            cache: false,
            processData: false,
            contentType: false,

            beforeSend: function () {
                btnSubmit
                    .addClass("disabled")
                    .html(`
                        <span class="spinner-border spinner-border-sm" 
                              role="status" 
                              aria-hidden="true"></span> 
                        Loading...
                    `)
                    .prop("disabled", true);
            },

            success: function (response) {

                if (response.status === "success") {
                    alert("BERHASIL: " + response.message);
                    window.location.href = response.redirect;
                    return;
                }

                // Jika gagal
                if (response.errors) {

                    let errorMessage = response.message + "\n\n";

                    $.each(response.errors, function (key, value) {
                        errorMessage += "- " + value + "\n";
                    });

                    alert(errorMessage);

                } else {
                    alert("GAGAL: " + response.message);
                }

                resetButton();
            },

            error: function (xhr) {
                resetButton();

                let msg = "Terjadi kesalahan pada server";

                if (xhr.responseJSON && xhr.responseJSON.message) {
                    msg = xhr.responseJSON.message;
                }

                alert(msg);

                // opsi kalau mau pakai toastr:
                // toastr.error(msg, "Failed!");
            }
        });

        function resetButton() {
            btnSubmit
                .removeClass("disabled")
                .html(btnSubmitHtml)
                .prop("disabled", false);
        }

    });

});
</script>

<?php $script = ob_get_clean(); ?>
<?php $this->load->vars(['footer_script' => $script]); ?>