<div class="row">
    <div class="col-md-12">
        <div class="panel panel-default">
            <div class="panel-heading">
                <h3 class="panel-title"><?= isset($title) ? html_escape($title) : 'Dashboard' ?></h3>
            </div>
            <div class="panel-body">
                <?php if (!empty($readme)): ?>
                    <div class="alert alert-info">
                        <pre style="background:none; border:none; padding:0; margin:0; white-space: pre-wrap; word-wrap: break-word; color:inherit;"><?= html_escape($readme) ?></pre>
                    </div>
                <?php endif; ?>

                <div class="table-responsive">
                    <table class="table table-bordered table-striped table-hover">
                        <thead>
                            <tr>
                                <th>Nama Kategori</th>
                                <th class="text-right">Total Harga</th>
                            </tr>
                        </thead>
                        <tbody>
                            <?php if (!empty($listbarang)): ?>
                                <?php foreach ($listbarang as $val): ?>
                                    <tr>
                                        <td><?= html_escape($val->nama_kategori ?? '-') ?></td>
                                        <td class="text-right">Rp <?= number_format($val->total_harga ?? 0, 0, ',', '.') ?></td>
                                    </tr>
                                <?php endforeach; ?>
                            <?php else: ?>
                                <tr>
                                    <td colspan="2" class="text-center">Tidak ada data.</td>
                                </tr>
                            <?php endif; ?>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
</div>
