<?php
defined('BASEPATH') OR exit('No direct script access allowed');

class Dashboard extends MY_Controller {
  
  
    public function __construct()
    {
        parent::__construct();
        $this->load->model('Barang_model', 'barang');
    }
  public function index()
  {
    $list = $this->barang->get_list_by_kategori();
    $this->render('dashboard/index', array(
      'title' => 'Dashboard',
      'listbarang' => $list
    ));
  }
}
