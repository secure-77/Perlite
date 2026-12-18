<?php

/*!
 * Perlite v1.6.5 (https://github.com/secure-77/Perlite)
 * Author: sec77 (https://secure77.de)
 * Licensed under MIT (https://github.com/secure-77/Perlite/blob/main/LICENSE)
 */

// load the Perlite classes (Perlite\Foo => .src/Foo.php)
spl_autoload_register(function ($class) {
	$prefix = 'Perlite\\';
	if (strncmp($class, $prefix, strlen($prefix)) !== 0) {
		return;
	}

	$file = __DIR__ . '/' . str_replace('\\', '/', substr($class, strlen($prefix))) . '.php';
	if (is_file($file)) {
		require $file;
	}
});
