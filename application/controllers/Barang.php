<?php
defined('BASEPATH') OR exit('No direct script access allowed');

class Barang extends MY_Controller {

    public function __construct()
    {
        parent::__construct();
        $this->load->model('Barang_model', 'barang');
        $this->load->library('form_validation');
    }

    public function index()
    {
        $this->render('barang/index', array('title' => 'Barang'));
    }

    public function datatables()
    {
        $inputData = $this->input->get();
        $list = $this->barang->get_datatables($inputData);
        $total = $this->barang->count_all();
        $filtered = $this->barang->count_filtered($inputData);
        $out = array(
            'draw'            => (int)$inputData['draw'],
            'recordsTotal'    => $total,
            'recordsFiltered' => $filtered,
            'data'            => $list
        );

        return $this->output
            ->set_content_type('application/json')
            ->set_output(json_encode($out));
    }
    
    public function create()
    {
        if ($this->input->is_ajax_request() == FALSE) {
            $this->render('barang/form', array('title' => 'Create Product', 'mode' => 'create', 'url' => 'barang/create'));
            return;
        }
        $this->form_validation->set_rules('nama', 'Nama', 'required|trim');
        $this->form_validation->set_rules('kategori_id', 'Kategori', 'required');
        $this->form_validation->set_rules('harga', 'Harga', 'required|numeric');
        $this->form_validation->set_rules('tanggal', 'tanggal', 'required');
        if ($this->form_validation->run() == FALSE) {
            return $this->jsonError(
                'Silahkan lengkapi form',
                200,
                $this->form_validation->error_array()
            );
        }
        $this->db->trans_begin();
        try {
            $price = $this->input->post('price', TRUE);
            $stock = $this->input->post('stock', TRUE);
            $saveDataProduct = [
                'nama'            => $this->input->post('nama', TRUE),
                'kategori_id' => $this->input->post('kategori_id', TRUE),
                'harga'           => $this->input->post('harga', TRUE),
                'tanggal'         => $this->input->post('tanggal', TRUE)
            ];
            $saveProduct = $this->barang->insert_data($saveDataProduct);
            if (!$saveProduct) {
                throw new Exception('Gagal menyimpan data barang.');
            }
            $this->db->trans_commit();
            return $this->jsonSuccess([
                'message'  => 'Data berhasil disimpan!',
                'redirect' => site_url('barang')
            ]);
        } catch (Exception $e) {
            $this->db->trans_rollback();
            return $this->jsonError($e->getMessage());
        }
    }

    public function ajax_select2_kategori_barang()
    {
        $search = $this->input->get('q', TRUE);

        $kategori_barang = $this->barang->get_kategori_barang($search);
        $data = [];
        foreach ($kategori_barang as $kategori) {
            $data[] = ['id' => $kategori->id, 'text' => $kategori->text];
        }
        if ($search) {
            $data = array_filter($data, function ($item) use ($search) {
                return stripos($item['text'], $search) !== false;
            });
        }
        $data = array_values($data);
        return $this->jsonSuccess(['results' => $data]);
    }

    public function edit($id)
    {
        $barang = $this->barang->get_barang_by_id($id);
        if (!$barang){
            return $this->jsonError('Data tidak ditemukan');
        }
        if ($this->input->is_ajax_request() == FALSE) {
            $this->render('barang/form', array('title' => 'Edit Product', 'mode' => 'edit', 'barang' => $barang, 'url' => 'barang/edit/'.$id));
            return;
        }
        $this->form_validation->set_rules('nama', 'Nama', 'required|trim');
        $this->form_validation->set_rules('kategori_id', 'Kategori', 'required');
        $this->form_validation->set_rules('harga', 'Harga', 'required|numeric');
        $this->form_validation->set_rules('tanggal', 'tanggal', 'required');
        if ($this->form_validation->run() == FALSE) {
            return $this->jsonError(
                'Silahkan lengkapi form',
                200,
                $this->form_validation->error_array()
            );
        }
        $updateData = [
            'nama'            => $this->input->post('nama', TRUE),
            'kategori_id'     => $this->input->post('kategori_id', TRUE),
            'harga'           => $this->input->post('harga', TRUE),
            'tanggal'         => $this->input->post('tanggal', TRUE)
        ];
        $updateData = $this->barang->update_data($id, $updateData);
        if (!$updateData) {
            return $this->jsonError(
                'Gagal Update Data barang'
            );
        }
        return $this->jsonSuccess([
            'message'  => 'Data berhasil diperbarui!',
            'redirect' => site_url('barang')
        ]);
    }

    public function delete($id)
    {
        // Optional (CRUD umum). Kandidat boleh implement atau remove.
        if (!$this->input->is_ajax_request()) {
            show_error('Not implemented', 501);
        }
        $barang = $this->barang->find($id);
        if (!$barang) {
             return $this->jsonError('Data tidak ditemukan');
        }
        $deletebarang = $this->barang->delete_data($id);
        if (!$deletebarang) {
            return $this->jsonError(
                'Gagal Menghapus Data barang'
            );
        }
        return $this->jsonSuccess([
            'message'  => 'Data berhasil dihapus!'
        ]);
    }
}
