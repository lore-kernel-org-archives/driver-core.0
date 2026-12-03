Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796261745;
	b=Ry4rbsobRomIQiEDzjpS79M6OmbNX7Ug/gEB5uJn5Qp9be2fiMysk3g5OxcLaz6Mxq2/
	 AcobaSdtS1OzOwCEutlzMX1jbjwjj+6khvD5V6QcEWrAhDRtTpcrsJFouBxSUWUgypBv+
	 rIG9jdo4gY6wkAJryt7nC4MRKpKwcJwRMhg8fcSwy4XXYzFUsCsYXKzCHkCojL23tpdR2
	 dfieFO99TQlmOF9WVDn+bxdc+497GNbqHsk14/hbBvw+d+t3ZVhqrPbnlaeo3U+5tgLiD
	 DqN4zgbt6Skc+EHgKqM5sqYSPWiu1ap6OJ6cVf6Max5phhc2hrB7cQEscTER43GJyFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796261745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=1eCHTCdSl5/UN1ohzVRb2Qvx8AtvUeorVvMWUM6MLWs=;
	b=lg/GjqmoOEreIcc08LMzIhvf/1BhdkF/1PQI8LIka7nogf+PF6ymlvWlyGCv4wsjDcyN
	 uhsg0x9UeGUmc5vpuRBGsBCDWML8kHYApXFyvkD1jpc90fwPWlL+tyOatgvjd7M9/1wWH
	 5QW+0tJG2ehxi86GyZgr5JAeD66kuQNwrheIhGBZ0BLfxfu2nWW78CrPFWHl+w3Cgx168
	 YrQ1SshRiEhS4GqxrjlbQbgSGcyaf5ClQjoMwXu71JqUe0+Y/mq6ujDYYLlcJaHesf5iO
	 gKWH+oBOO/h/JqVS5HsdiBk9v0nN2LzPoxEfXcuclmc+L9HFDK2C9oEqYfXdkol2X0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N0YaHHmw;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64BF1606A322
	for <driver-core@lists.linux.dev>; Thu,  3 Dec 2026 01:35:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64BF1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N0YaHHmw
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386c71feeeaso11773404eec.0
        for <driver-core@lists.linux.dev>; Wed, 02 Dec 2026 17:35:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796261743; x=1796866543; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1eCHTCdSl5/UN1ohzVRb2Qvx8AtvUeorVvMWUM6MLWs=;
        b=N0YaHHmwu88D8dwCYiEsHbBQk8z8RxSm3A8O1Ou5iaX8PbMiM7SRwVQzvJ4M6TB1Ge
         H44qhvMQ4wbBch7t1yW6JmuRioPDQI16hmPQtX1VTMYM07bJn3DSzWngpSRDev+ZiG66
         F/u+kBPBYFcAl02q82gRE/3Kr3GSZ/pRtl6qWX753gdG7x6iBxzPuxIezAC2GYwIIX3b
         DrDoTMtc2X7S5JDrb+sXidEFyMjDw/pj7XJQM0Qcms48OzB9LOIVeGfBy2l0saZxIuFN
         AwpaGgWDcgR4QNbPYpvxRcs6rgrF2oUAHWczLvH6kUqmcRcEtiNdEq85EdU2vzLnYv9F
         qhKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796261743; x=1796866543;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1eCHTCdSl5/UN1ohzVRb2Qvx8AtvUeorVvMWUM6MLWs=;
        b=OQ8GaCGVD3/ZNElkvPDxItoJlXTIekEYNX+XWPulzh4JcSfPDM6lQfI1YH9JH1+tz7
         UKOzphQ87J91lxWKEzulyozPHj44BLk5BSO6LmLTeu6czEDBQw58/+GDfcKPwKKnWh8r
         zBCtx1INLV3wao6+vzUE64f7EJiwUjJEs3EhJmsp5WRj1G1orRQak/WuKitgpQ7RW8Te
         mTR8LNX/OcejD27NqqEkyf5nJ8/EZi0m8ubJJ8Dn+GHp3/SWLqckILfXb9Q/8FJiVW9e
         emcFnY0Pr0nKeSyoehi6Cqokxp71NMhFc0NhNqMWxrcQb7HhQimMMBtDtl1V1q5cxTto
         uSmQ==
X-Forwarded-Encrypted: i=1; AL+hErH/Hpv5HB8ghTpCf4FrD6fE+ognJtGNOm3jOTEi5j5nybBWo7eyIX7YbbXK4zXkfwAqQQFVXDGua1jbHA==@lists.linux.dev
X-Gm-Message-State: APuU4Z9V3xW9QLG8jrexKtmChKsSxdlLHHI43GJG6xAd3c36TVWZE1Wh
	LkXDJr8je7QHjigqpO9iZekcJxaDiA7Bjey6NFkNscQ8W/DizNC2C/YD
X-Gm-Gg: AZFdTZeLWgdFmVh0dae5HP1UsrKMt5ds6lsWQzY3qs9RGK9xGXKRLEmGpKIYWdqqrQY
	rzUkaRxo/pYgzyZR6MSq223Diir8hgg5sCxWl5627IxkbUazYnnpFsXTTpu0CT1380ZlVDKXlfM
	a/E7OLY6bHXy5UFrPPos6NMGpX/jXxGvBxLeC0PuP3h6tBLEmtofl6JJQD9O8nZyosZ2bAP8z8B
	+jybiZUYwR2SSDzYShO/5ZAATziuffelDoGJkb/hwRKRD8no9BcB8VBQ0wYI7KGZ4uNxULvoEvD
	uKdcwTm4Z5hu0MhDJIq5UFaxJssHGdP3P9WftZG3owf6//KGkUyGlEZYJ4YcG3UW3qFL4oHzzGA
	5OiY0xK/FIHNZW6EeqVl7MI1oiZdCrlEu1uNJy548MsYzYs/1fwldx8ZrM5Stv4HW5P61mSDZPE
	XdLLrGKqLMVK4KZ8nVzKVsNayfdMAMmjMf7Y5ZtlfUtq5y1mfocNqTEg9Y/A5p7EvhMR2wmQJ0k
	ilvTLHCAoOxaIEXt5+/c16mFC6hzTr+UtZOqTdZ+vdxrK6d4z21V5eTjUvpTX8FuUSA9ncq8L0t
	TPuV9VBgEWrI8Ohzw3S3pclxLFB2RL6Tj3uMZLRsBLzcanJFVfY9K8/jKmr0S4iQqV6d5I8ASWJ
	LdKVXQlLUi0NnaXXr
X-Received: by 2002:a05:693c:41c3:20b0:387:cb1:2214 with SMTP id 5a478bee46e88-3870cb12290mr12098851eec.22.1796261743175;
        Wed, 02 Dec 2026 17:35:43 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:5b9e:6509:7a57:220])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm155432860eec.11.2026.12.02.17.35.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 17:35:42 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 0/3] driver core: swnode: fix release with shared primary
 fwnode
Date: Wed, 02 Dec 2026 17:34:48 -0800
Message-Id: <20261202-swnode-shared-primary-fix-v1-0-7ff23caaa1ed@gmail.com>
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIADnHEGsC/yXMQQ6CQAyF4auQrm3CjCNEr2JYVKZITRxIC4Ih3
 N1Rl99L3r+BsQobXIoNlF9iMqQMdyig7SndGSVmgy995Xzp0JY0REbrSTniqPIkfWMnKxIFd+q
 OIdC5hvwflfP8a1+bv22+PbidvkHY9w9PbgONfQAAAA==
X-Change-ID: 20261201-swnode-shared-primary-fix-aa415f344a97
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>
Cc: Johan Hovold <johan@kernel.org>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Daniel Scally <djrscally@gmail.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Bartosz Golaszewski <brgl@kernel.org>, driver-core@lists.linux.dev, 
 linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
X-Mailer: b4 0.17-dev

This series fixes secondary software node reference count corruption
and premature detachment when a child device shares its parent's
primary firmware node that has a secondary software node attached,
causing reference count underflow and use-after-free in the ACPI case
or early detachment and a leaked reference and sysfs link in the
non-ACPI case.

The issue came up while converting Windows ACPI GPIO lookups in
drivers/mfd/arizona-spi.c to a secondary software node, and also
affects existing ACPI MFD parents sharing their companion fwnode with
child platform devices such as
drivers/platform/x86/x86-android-tablets/lenovo.c.

When an ACPI-shared primary firmware node is detached from a child via
set_primary_fwnode(..., NULL), the child's firmware node pointer is
still left pointing to the parent's secondary software node, and
platform_device_release() drops an extra reference per child via
device_remove_software_node() or fwnode_handle_put(). When a non-ACPI
shared primary node stays attached through release,
device_remove_software_node() unconditionally clears the shared
secondary link and drops one of the parent's references, leaving the
other reference and sysfs link leaked.

The first patch adds a per-device flag tracking whether the device
attached a secondary software node, uses it in set_primary_fwnode() to
avoid leaving a shared primary node's secondary node on the child or
modifying the secondary link unless owned by the device, and gates
secondary software node removal and managed creation reference release
on that flag.

The second patch replaces the un-refcounted owner pointer in struct
swnode with a managed bitfield now that per-device ownership is tracked
via the new device flag.

The third patch adds KUnit regression tests covering shared primary
fwnodes with unmanaged and managed secondary software nodes, detachment
before release, child-owned secondary nodes on shared primary fwnodes,
release of unregistered devices with managed software nodes, and
device_remove_software_node() on a registered managed device.

This series is intentionally kept minimal for stable backporting.
Storing the secondary pointer directly on the shared struct
fwnode_handle still leaves broader limitations unaddressed:
set_primary_fwnode() only detects direct parent sharing (not grandparent
or sibling sharing), parent and child or sibling devices sharing a
primary node still contend for a single secondary slot, and cross-device
lookups of fwnode->secondary are not synchronized against concurrent
removal. A separate follow-up (such as an immutable composite
fwnode_handle) would be needed to address those cleanly.

Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
Dmitry Torokhov (3):
      driver core: swnode: only release owned secondary software nodes
      software node: replace owner pointer with managed bitfield
      driver core: platform: tests: add shared primary fwnode swnode tests

 drivers/base/core.c                      |  15 +-
 drivers/base/swnode.c                    |  19 +-
 drivers/base/test/platform-device-test.c | 328 +++++++++++++++++++++++++++++++
 include/linux/device.h                   |   7 +
 4 files changed, 358 insertions(+), 11 deletions(-)
---
base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
change-id: 20261201-swnode-shared-primary-fix-aa415f344a97

Thanks.

-- 
Dmitry

