<?php require_once 'includes/functions.php'; if (!logged_in()) redirect('login.php'); redirect(current_user()['role']==='admin'?'admin/index.php':'user/index.php');
