Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798706682;
	b=Nq3nXz2uB8GkOiEX94hmwe6UWMjTP3sh/HWpZ0BQdOiwBIu6DjWyCjFp5NGv4hAPGxJR
	 TEyvpDlEoqxR89I6RA3D9Pe8yi/WQe/Wphw2qLjwzSjIhXnbv4S43DdfNKGfLKwRuCy3K
	 IjtAPzOZZidN5+hS0/yRWvWc+4JMRGQQtln2irneEdW3pWAOKwBx8pFWzq9sih2QtRJHG
	 SvhS0nQeSQIEGDJsVe+trodg+3hKPXNNN+suUy2Pz9jP4KB1O7TMBaa48h/keS6EewFwi
	 CfsmV+hnG+gCLk4avU+VYeAYG5VvDy5GDtEL0/jJVc3+AG7PIvhZIL4EuikeMQLt9gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798706682;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=mkd3BWH+yPFF9lIr70y9rypETXTs9c/KTsxfnrU67G8=;
	b=Rha+XX24KoDao1/6R5fwoxCvZm/hliyvF3i2o6m7OkQoxx0i6gsLTSlJ+MraVU4BKJmY
	 trsu+CUFmWM1s4mwWiMUVZzxCxz5LCcu9MQb4sXqqW3TGLu9Cfzjdhog2C6fdG+4fPvhX
	 4fGunuFey4ucw7hhokjGy98eXhIFOWxUU+OLQCO7fDNzsfQGtODN1aB3c+/ufLjqTBK2c
	 wRL1OBGaZ/Yk0WgrYOPqGkO9XITIwUbyUGsnBFGNW5ghQmStQ8YNWhv2eu5CID6l/xST4
	 tM3hghvaA0IXMXJZ8UXkBKg/SCpnLUDzsNM8DxwLxfJ7+DwrhqfND/G1KIn3QpuweOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VtMLjM01;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88E84606A31F
	for <driver-core@lists.linux.dev>; Thu, 31 Dec 2026 08:44:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88E84606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VtMLjM01
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-38d75e27ae4so798759eec.1
        for <driver-core@lists.linux.dev>; Thu, 31 Dec 2026 00:44:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798706682; x=1799311482; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mkd3BWH+yPFF9lIr70y9rypETXTs9c/KTsxfnrU67G8=;
        b=VtMLjM01pRccwTywVr/hQZcBPr05gvI9ZPaSSDU3P016edIMuxycPrh5j3X9bcPoH2
         eA+4kChYNeEO2P6o5vKlxipvlHKtsfkg6zOrFOB0huONpkOgbGhb4lc0heN+GLQvaE0J
         1mumw0ixSuJV0kfoOKHIwtmiVXMoGDTfMDtmUwYKNet34CvM53lKQWwHUVCOwi3+U31F
         KqLlOuNMxEgxwrloZV3Rs+cjoOHbTgzSY7qJ/L5yAyS9RaccExo9/cdWLm+Bh4C7F4EN
         2hgc2D0gHwz9pmLLJL80pWsUie9k21a9GGKiOvhdDPYNjpmpkOsLnAFrNTRJEDYPcKHU
         dK7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798706682; x=1799311482;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mkd3BWH+yPFF9lIr70y9rypETXTs9c/KTsxfnrU67G8=;
        b=Qc+04ftwVmUBEkvVTAOe1EvxyijB7X5DJVxJRSdruMw66HGnwsq92NTfzBKvr3xCAO
         rjHvelKDDtETMGZVSKCGK1DmqieO036RnGAjAMrJ6TOkJAxNPfY8cSEqzwXWgRcU0WEt
         Fig1d1HdRXF2DFrTJUwmT8cOd9JF4uWtVvEObwehLgyeULgGv6O5tJM0qh8zXstwxpCc
         k4NAp2uNo8Kk328Gxugi6UoVziMldGv81IaHLvkm9OJVa7ZFLwO/UwIwFGKJv5qeEEEo
         00lBSeHqzjyDdwmED9g7lj0LQCVgUrv4yjhmMpJHzTtIyCLqzEe7nLou2bxf7iSWxc83
         VF/Q==
X-Gm-Message-State: AB4q+uFyS6SbgupvKzOarkCTLpvERcCQ7SPP77mb9QZM7VCvAl4WfFoe
	kXWJRU4Hz018sExnDnGj7hYFuGE5nLvXmd2+ZwVfKPz95J8dE4EG1n6a
X-Gm-Gg: AZFdTZdUdJCLEiyvDVuvGSPStAJDkW76YmIr/yiybiuk2NL3UZNUP9M28QhIeJnjyAw
	b9U0BiRfrTEM+b8tE0YLVJZRR9N4mpy68JnPs7k/ZdWdXhsFK2Naq1k0UKVVDGy/kQrfnWikXYG
	hLWuKAkSouoqXMqcJ5PIumuhaOz2HcQ9XHGad6S9MwqbiUGHXdfHWwkAflrWRdquRiA08cU8v2Y
	Y0GFSw8fKEyaBvwM3etmsjJb+ng27fihNh3JPSqiTscCpY2d5TsePntJQVt05ua82x2XQA3TAMe
	7JK7b/ZfSJXmZn0ydabGZDjnKZHzeq3ei3SQgT0MtK1SWsHj5h9uAOl+0tBOXuI7KNBIyCk+CnW
	TPPqc8/tv1H5aApnxLNw+DxaEqGQryWTRdhHmQR/2wXi+Y+eItEfL8/bHeqG9SropF7S1PAXVkD
	7zT5s53XHrD+n8IVevx3w2X85cvvTBv4P++M9jkEBbOCtM54YvnDX/lMpXZztVCbgHrKGgZARum
	AC6XzDqt33geAgq3u8YXTkOZ/x1jx8rBBOqhdPjrwmoLqxWOhTeu81Ag31pVv+jEyFXGHP0wcnZ
	n2R5Iz1Fcc3R14xDp5LC0qW6WZCySP1x7JSu94/zlfuiaZeYMkeGVA6Qpw==
X-Received: by 2002:a05:693c:228a:b0:386:a728:6c11 with SMTP id 5a478bee46e88-38b27887b1amr41151738eec.17.1798706681622;
        Thu, 31 Dec 2026 00:44:41 -0800 (PST)
Received: from fedora ([103.120.31.122])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d267a474csm69113425eec.22.2026.12.31.00.44.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:44:41 -0800 (PST)
From: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
To: Luis Chamberlain <mcgrof@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Ming Lei <ming.lei@canonical.com>
Cc: driver-core@lists.linux.dev,
	Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
Subject: [PATCH 0/2] firmware_loader: Fix recursive lock in dev_cache_fw_image()
Date: Thu, 31 Dec 2026 14:14:21 +0530
Message-ID: <20261231084423.35096-1-ankitkhushwaha.linux@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

device_cache_fw_images() iterates over dpm_list by
dpm_for_each_dev(), and its callback dev_cache_fw_image() schedules
__async_dev_cache_fw_image() using async_schedule_domain() ->
async_schedule_node_domain().

However async_schedule_node_domain() falls back to executing
the callback synchronously when its GFP_ATOMIC async_entry
allocation fails or pending entries exceed MAX_WORK (32768).

callback trace -
	device_cache_fw_images()
	dpm_for_each_dev() -> lock dpm_list_mtx
	dev_cache_fw_image()
	__async_dev_cache_fw_image()
	cache_firmware()
	request_firmware()
	_request_firmware()
	firmware_fallback_sysfs()
	fw_load_from_user_helper() -> acquires umhelper_sem
	fw_load_sysfs_fallback()
	device_add()
	device_pm_add() -> again tries to lock dpm_list_mtx

Since the current thread already holds dpm_list_mtx, this results
in a recursive locking deadlock.

Fix this by collecting the fw_cache_entries for each device
matching resource first then schedule firmware caching after
dpm_list_mtx mutex is released.

And add a comment about the usage to dev_cache_fw_image()
in different cases.

Ankit Khushwaha (2):
  firmware_loader: add comment about the usage for dev_cache_fw_image()
  firmware_loader: Fix recursive lock in dev_cache_fw_image()

 drivers/base/firmware_loader/main.c | 66 ++++++++++++++++++++++++++++-
 1 file changed, 64 insertions(+), 2 deletions(-)


base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
--
2.56.1

