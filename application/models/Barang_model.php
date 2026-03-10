<?php
class Barang_model extends MY_Model
{
    protected $table = 'barang';
    protected $pk = 'id';
    protected $column_select = ['barang.id','barang.nama','kategori_barang.nama as kategori_nama','barang.harga','barang.tanggal','barang.kategori_id'];
    protected $column_order = ['barang.id','barang.nama','kategori_barang.nama as kategori_nama','barang.harga','barang.tanggal'];
    protected $column_search = ['barang.id','barang.nama','kategori_barang.nama as kategori_nama'];
    protected $default_order = ['barang.tanggal' => 'desc'];

    public function get_barang_by_id($id)
    {
        $this->db->select($this->column_select);
        $this->db->from($this->table);
        $this->db->join('kategori_barang', 'kategori_barang.id = barang.kategori_id', 'left');
        $this->db->where('barang.id', $id);
        return $this->db->get()->row();
    }

    public function insert_data($data) {
       $this->db->insert($this->table, $data);
       return $this->db->insert_id();
    }

    public function update_data($customer_id, $data) {
        return $this->db->where('id', $customer_id)
        ->update($this->table, $data);
    }

    public function delete_data($id) {
        $this->db->where('id', $id);
        return $this->db->delete($this->table);
    }
    
    public function get_kategori_barang($search = null) {
        $this->db->select('id, nama as text');
        if ($search) {
            $this->db->like('nama', $search);
        }
        return $this->db->get('kategori_barang')->result();
    }

    public function get_list_by_kategori(){
        $this->db->select('kategori_barang.nama as nama_kategori, sum(barang.harga) as total_harga');
        $this->db->from('kategori_barang');
        $this->db->join('barang', 'kategori_barang.id = barang.kategori_id', 'left');
        $this->db->group_by('kategori_barang.id');
        return $this->db->get()->result();
    }
}
