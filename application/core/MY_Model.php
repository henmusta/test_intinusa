<?php
defined('BASEPATH') OR exit('No direct script access allowed');

class MY_Model extends CI_Model
{
    protected $table = '';
    protected $pk = 'id';
    protected $column_order;
    protected $column_search;
    protected $column_select;
    protected $default_order = ['id' => 'desc'];

    public function find($id)
    {
        return $this->db->get_where($this->table, array($this->pk => $id))->row_array();
    }

    private function get_datatables_query($input) {
        $this->db->select($this->column_select);
        $this->db->from($this->table);
        if ($this->table === 'barang') {
            $this->db->join('kategori_barang', 'kategori_barang.id = barang.kategori_id', 'left');
        }
        if (isset($input['search']['value']) && $input['search']['value'] != "") {
            $this->db->group_start();
            foreach ($this->column_search as $index => $item) {
                if ($index === 0) {
                    $this->db->like($item, $input['search']['value']);
                } else {
                    $this->db->or_like($item, $input['search']['value']);
                }
            }
            $this->db->group_end();
        }

        if (isset($input['order'])) {
            foreach ($input['order'] as $order) {
                $this->db->order_by($this->column_order[$order['column']], $order['dir']);
            }
        } else if (isset($this->default_order)) {
            foreach ($this->default_order as $key => $value) {
                $this->db->order_by($key, $value);
            }
        }
    }

    public function get_datatables($input) {
        $this->get_datatables_query($input);
        if ($input['length'] != -1) {
            $this->db->limit($input['length'], $input['start']);
        }
        return $this->db->get()->result();
    }

    public function count_filtered($input) {
        $this->get_datatables_query($input);
        return $this->db->count_all_results();
    }

    public function count_all() {
        return $this->db->count_all($this->table);
    }
}
