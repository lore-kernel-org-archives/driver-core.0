Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798780734;
	b=m2aAUjRIrvp99awnNbxiF5lWwjun6SCzzqf0tNoH0hkaJ+bTPBkYzFeVl5ervUL5Z6nw
	 HQZOM0axr89vThkHwmWIuJPmIREC9GUiLv4HyH5OguuBGxOBCc7vAV8LIjUAfzWQBU/3c
	 pSrl9gpH0hc2oE6Ldsy0VvjyTrCqC0KhR2dCXeuRdAAUDvn9tQxjKPddWnAF61J3YZKK9
	 ehOxRd+bOawC9alvyg3SEnMAisLG1k4XdQeHVkd79vKz0glwvPREukubKpEYJdHQxFtlr
	 uUaz7UbwuYeNYtLAU9aEbmPPQ2a5kFa0N4AAMd1TyhXmEe+Hd3Etv8VnRn1xUvgfweQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798780734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=vXA7vQmw5HsxknSRgTF388Q9BMj6yt8F17+bdLTtysE=;
	b=U/OrNdvT5l8clkvua5n6MQFLD73qy2wdfS9mJei/9Fzd4NZYrkv1qKevNrsvSiLxPPDF
	 DSTrNYtOH29tJ/eTJP9hxcxB+TGdyOKiUU5wp5G2EdEPYW7gcdcvpuZKnS2YspKTnQQce
	 WwLHP4oX5OqXmNs9tjgPJUYHBJE8rvTdW35/Hd1JqYl0YASCF0Wu6jyyQ0/ANh6evrBn+
	 wbrJ0lGxaIRrGpyUCFy2jQRdkwDmslI2CE7uefbZR4AbsxG654LQsHQtBxWOfU4CWPwSm
	 3yLJ7DajidbqqtZZ3LsgWUEEyt1X4pVtdinn1KdLOhBqsN9p7Kh3cD8/+r+nSVBYN9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nBc+TktG;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBD07606A31F
	for <driver-core@lists.linux.dev>; Fri,  1 Jan 2027 05:18:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBD07606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nBc+TktG
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-38b7ca71453so3951326eec.0
        for <driver-core@lists.linux.dev>; Thu, 31 Dec 2026 21:18:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798780733; x=1799385533; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vXA7vQmw5HsxknSRgTF388Q9BMj6yt8F17+bdLTtysE=;
        b=nBc+TktGRRgFDHer51N6MBJjjvEef4MbJrCoMbvt1jMlVfuFG5CQYTT9Im4UpW5vqs
         6GumAWE9K4D6nxDsD2sO0xKVnK86XfuWLYsqIOG/Ar/h/AKu34yQjiXwOHtdIY2SkiZb
         TnLFU+l8DKktCEHvmLfXP3am/ceMM9uXlNKTkDsabOI+p7nty2ZCZSc66+n/x29Zmh5E
         wOVVq8Q0tUAEFfuXH0VNjWzlJH3F6zJljs4yNtnUyOT5pfHlscfhJ3X+y2X6NHkgsX9N
         HPnx1pN0FHZSsjjlCKKP9NVBEEUy5Q3HZbizl+aWwVzTCKu6Lur6DPT3it7/+JbaMT+O
         e/LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798780733; x=1799385533;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vXA7vQmw5HsxknSRgTF388Q9BMj6yt8F17+bdLTtysE=;
        b=RLDM18zFmVJjisnxheJtSrXDgL9SuaStOeoiztAOt7K7yiPmHDTFAe1JKxqSKPJb8V
         ysLSSFjMqJx8BFon+nO0e9RodM3ijx3LZeufLOmXfXU0KGSp0nG/kWWtpHBAWeFDL/X6
         lANL2myZFEVk1AexF6r/xBideTy+anuN0IN3ouDJaTIq4JJUG792rvCOBrC/4iMZbKkj
         fzx1SsNkvTGO9+6nTutdRs7o6qf3MTnxHqe1zRBvVViNpX7HAWTF6hoTFKitX6NOvRsl
         7N0La9Xnf4HWcCqcsXNwQ0salOebv5uECFgIou82OS7ZXVIDykf5CqUdAYmEa9ge//No
         aw5g==
X-Gm-Message-State: AB4q+uHbkyp8WvAKlh3c/aQhGHvOBMz2OOYJAk9qBmIj4Y3JxY1vfyz0
	+VGJ/W6LAGOnvLDbfxSzv8mlz6A3yTLbuTz0BUyFAx1+O5O+pJSQ8eaR
X-Gm-Gg: AZFdTZe4/E5ULyKEOXg49RPrNvs30vJ7IDNm91IvHlVCPeIkuYEpJ6cfxkGrj54mIGJ
	5KOi5fxDBTMllmI6fRJPsGvZX6P4m73WF1jmCgd5/pVaxxjbSXPyJr1fN0HbFaZ+zb3aRj2ecwS
	7tV6wyAlkR69wQ0NooiEp/VecZsoOai6B3U9KHN1tdigomy12NXkg5RF1vnS2zpNIz7IxdRSDQO
	8GmoYJZVnwSFbDCsb/yP6lrobZiOUU1UfNwN0iHm910O4nFarMTUrZxs8eRYeBhEslQTmBeodQU
	alPBVBmcO+8VmZgeakqoX7lD2xYzPWuJdq6XkQvKioM9ZK4BlOcfpt9bIE/vM2PeVmpGBlBOOWZ
	8EbVBorDb8XvshSPT5elHqDogWxUlKa2GNqZ2CTJyyZaVfxISmQ+CiXt8g7ALFbvHvdWSo/ogVy
	f+KLbeNazVyOj69HRJmoonyaSCs6LmfJXyzvSZhon0j9NS8hBylxw5U60l3f8USgNPkR0cTGSUt
	rTdxp0OJ3Dki729hdUfzC1ENAHqZCuxEefYKX29Z/vIcAondObyF9s5VT5CuaxCNcDjUJBQCG7K
	CRq736UxCwPg4yAQSSJMS3mmTN84A+QSa3LjcWYWJrNCIIppQNhYqEH/ZpkqOPG8B5AQRuCZSAT
	05yE=
X-Received: by 2002:a05:7300:3084:b0:386:b3e6:e741 with SMTP id 5a478bee46e88-38b27906c26mr47212622eec.26.1798780732616;
        Thu, 31 Dec 2026 21:18:52 -0800 (PST)
Received: from fedora ([103.120.31.122])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm83451201eec.29.2026.12.31.21.18.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 21:18:52 -0800 (PST)
From: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
To: Luis Chamberlain <mcgrof@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	zhoumin <teczm@foxmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Arjan van de Ven <arjan@linux.intel.com>,
	Ming Lei <ming.lei@canonical.com>
Cc: driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
Subject: [PATCH v2 0/2] firmware_loader: Fix recursive lock in dev_cache_fw_image()
Date: Fri,  1 Jan 2027 10:48:35 +0530
Message-ID: <20270101051837.150966-1-ankitkhushwaha.linux@gmail.com>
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
	dpm_for_each_dev() -> locks dpm_list_mtx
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

Fix this by introducing and using async_schedule_domain_nocall(), which
fails to invoke the argument function synchronously, when it cannot
be scheduled for asynchronous execution.

Ankit Khushwaha (2):
  async: Introduce async_schedule_domain_nocall()
  firmware_loader: Fix recursive lock in dev_cache_fw_image()

 drivers/base/firmware_loader/main.c | 12 ++++++++----
 include/linux/async.h               |  2 ++
 kernel/async.c                      | 28 ++++++++++++++++++++++++++++
 3 files changed, 38 insertions(+), 4 deletions(-)


base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
--
2.56.1

