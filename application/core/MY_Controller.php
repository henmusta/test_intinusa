<?php
defined('BASEPATH') OR exit('No direct script access allowed');

class MY_Controller extends CI_Controller {
    protected $data = array();

    public function __construct()
    {
        parent::__construct();
        $this->data['app_name'] = 'Programmer Test';
        if(!$this->session->userdata('is_logged_in')) {
            redirect('auth');
        }
    }

    protected function render($view, $data = array())
    {
        $data = array_merge($this->data, $data);
        $this->load->view('layouts/header', $data);
        $this->load->view('layouts/sidebar', $data);
        $this->load->view($view, $data);
        $this->load->view('layouts/footer', $data);
    }

    protected function jsonError($message, $statusCode = 200, $errors = [])
    {
        $response = [
            'status'  => 'error',
            'message' => $message
        ];

        if (!empty($errors)) {
            $response['errors'] = $errors;
        }

        return $this->output
            ->set_content_type('application/json')
            ->set_status_header($statusCode)
            ->set_output(json_encode($response));
    }

    protected function jsonSuccess($data = [], $statusCode = 200)
    {
        return $this->output
            ->set_content_type('application/json')
            ->set_status_header($statusCode)
            ->set_output(json_encode(array_merge([
                'status' => 'success'
            ], $data)));
    }
}
