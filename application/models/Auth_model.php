<?php

class Auth_model extends CI_Model
{
    protected $table = 'user';
    public function check_username($username)
    {
        return $this->db->get_where($this->table, array('username' => $username))->row_array();
    }
}