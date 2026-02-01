<?php
include_once('include/dbcon.php');

$user_query = mysqli_query($con,"SELECT * FROM admin WHERE admin_id='$id_session'") 
or die(mysqli_error($con));

$row = mysqli_fetch_assoc($user_query);

$admin_type = strtolower(trim($row['admin_type']));
?>

<style>
.left_col {
    background: linear-gradient(180deg,#1f2933,#111827);
    color: #fff;
}

.site_title {
    font-size: 20px;
    font-weight: 600;
    color: #fff !important;
}

.profile {
    padding: 15px;
    display: flex;
    align-items: center;
    gap: 12px;
}

.profile_img {
    width: 60px;
    height: 60px;
    border-radius: 50%;
    border: 3px solid #4f46e5;
}

.profile_info h2 {
    font-size: 18px;
    margin: 0;
    color: #fff;
}

.role-badge {
    font-size: 12px;
    color: #c7d2fe;
}

.menu_section h3 {
    color: #9ca3af;
    margin: 15px 10px 10px;
    font-size: 13px;
    text-transform: uppercase;
}

.side-menu li a {
    color: #e5e7eb !important;
    padding: 10px 15px;
    display: block;
    border-radius: 6px;
    transition: 0.3s;
}

.side-menu li a:hover {
    background: #4f46e5;
    color: white !important;
}

.side-menu i {
    width: 22px;
}
</style>

<!-- Sidebar -->
<div class="col-md-3 left_col">
<div class="left_col scroll-view">

<div class="navbar nav_title">
<a href="home.php" class="site_title">
<i class="fa fa-university"></i> <span>Library Pro</span>
</a>
</div>

<div class="clearfix"></div>

<!-- Profile -->
<div class="profile clearfix">

<div class="profile_pic">
<img src="<?php 
echo !empty($row['admin_image']) 
? 'upload/'.$row['admin_image'] 
: 'images/user.png'; ?>" 
class="profile_img">
</div>

<div class="profile_info">
<span>Welcome</span>
<h2><?php echo htmlspecialchars($row['firstname']); ?></h2>
<small class="role-badge"><?php echo ucfirst($admin_type); ?></small>
</div>

</div>

<br>

<!-- Menu -->
<div id="sidebar-menu" class="main_menu_side main_menu">

<div class="menu_section">
<h3>File Information</h3>

<ul class="nav side-menu">

<li><a href="home.php"><i class="fa fa-home"></i> Home</a></li>

<li><a href="member.php"><i class="fa fa-users"></i> Members</a></li>

<?php if($admin_type == 'admin'){ ?>
<li><a href="admin.php"><i class="fa fa-user"></i> Admin / Librarian</a></li>
<?php } ?>

<li><a href="book.php"><i class="fa fa-book"></i> Books</a></li>

<?php if($admin_type == 'librarian'){ ?>
<li><a href="librarian.php"><i class="fa fa-user"></i> Librarian</a></li>
<?php } ?>

<?php if($admin_type == 'admin'){ ?>
<li><a href="user_log_in.php"><i class="fa fa-history"></i> Members Record</a></li>
<?php } ?>

</ul>
</div>

<div class="menu_section">
<h3>Transaction Information</h3>

<ul class="nav side-menu">

<li><a href="borrow.php"><i class="fa fa-edit"></i> Borrow / Return</a></li>

<li><a href="report.php"><i class="fa fa-file"></i> Reports</a></li>

<li><a href="individual_report.php"><i class="fa fa-file"></i> Individual Report</a></li>

<li><a href="borrowed_book.php"><i class="fa fa-book"></i> Borrowed Books</a></li>

<li><a href="returned_book.php"><i class="fa fa-book"></i> Returned Books</a></li>

<?php if($admin_type == 'admin'){ ?>
<li><a href="settings.php"><i class="fa fa-cog"></i> Settings</a></li>
<?php } ?>

<li><a href="about_us.php"><i class="fa fa-info"></i> About Us</a></li>

</ul>
</div>

</div>
<!-- End menu -->

</div>
</div>
<!-- End Sidebar -->
