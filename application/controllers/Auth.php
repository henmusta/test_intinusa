<?php

class Auth extends CI_Controller
{
    public function __construct()
    {
        parent::__construct();
        $this->load->model('Auth_model', 'auth');
    }

    public function index()
    {
        if ($this->session->userdata('is_logged_in')) {
            redirect(base_url("dashboard"));
        } else {
            redirect(base_url("auth"));
        }
    }

    public function process()
    {
        $username = $this->input->post('username');
        $password = $this->input->post('password');
        $user = $this->auth->check_username($username);
        if ($user) {
            if ($password === $user['password']) {
                $this->session->set_userdata('is_logged_in', TRUE);
                $this->session->set_userdata('username', $username);
                // redirect('dashboard');
                $out = array(
                    'status'      => 'sukses',
                    'redirect'    => 'dashboard',
                );
                return $this->output
                    ->set_content_type('application/json')
                    ->set_output(json_encode($out));
            } else {
                $this->session->set_flashdata('error', 'Invalid username or password');
                redirect('auth');
            }
        } else {
            $this->session->set_flashdata('error', 'Invalid username or password');
            redirect('auth');
        }
    }

    public function logout(){
        $this->session->sess_destroy();
        redirect('auth');
    }
}