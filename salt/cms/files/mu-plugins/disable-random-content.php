<?php
/**
 * Plugin Name: Open Contracting: Disable Random Content
 * Description: Disables the /random/ redirects to a random published post, introduced in WordPress 7.2.
 *
 * @package OpenContracting
 * @link https://make.wordpress.org/core/2026/11/05/your-content-is-going-to-get-more-random/
 */

add_filter( 'wp_enable_random_content_redirect', '__return_false' );
