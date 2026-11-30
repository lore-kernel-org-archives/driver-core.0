Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796079233;
	b=Hr74ddu3R9QR8BmABhCQh1r0HDPNmmz+4CFGXxLA+NKO3XjY7mj8s7wonhvlQif6nCpS
	 aN+PfJCf923E/KSSapPVtitvieREemi7OqBvR38OsZif8RNaacUDEIT+EGLD9ArZPr/jm
	 oiUqyP7xt97yAwHx8PdhYT4QKZ5ZYyZgXaQ6fGMrm7bKmEvax7QDNq4BpxRKGtYRO7+rj
	 w0lBmFk99xc+0p7K2/34fIA7m1/fZr/8pXnhZtCW+g24ZCWv7eAL2v+aJvrjTjVc+b+jS
	 BN/G9TSQ17OACSpdh1VywqySwC+qDeK+Jw9NIvFs93GNz13QMXx09Pa0uPePi+BtgGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=8cohzD+qmW5sfsNXaoQgdo/Qk9eAr7/mckvMjDjCvng=;
	b=pd7m5mDv+psEDbzNQG96AeRdquckLud+BHGhbuYXS0xWZw7KDMuPiW7FSV9OG8deZZ1S
	 mlDwkWwWoujAhLYJu9AyLgUgAWO3jgMwVhfC5fEfDj1Dlzwkcm/CHfB5MqWu2HPGP2H3F
	 FCHSmdvoPPRI/pEOB5U5jE2D54qCM3TjIukzHjgSuG1pHtycdXSSnwjFQa4nqEbkda6RR
	 kIfPeoh1aQ3ME7TnUbQcldx+Ww8+q7mFZrcVs9rfRtxqMRJnCuizmRZ5ql++Y3oqr0LQv
	 hgCHDUP6TyADz++qCNdUCOmT9/aLJignVGauKY4lDto4dT9rseIh3JdBXsGFEpdmKoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GnjO7kAt;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20071606A31A
	for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 22:53:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20071606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GnjO7kAt
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b587ffea77so2933758c88.1
        for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 14:53:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796079232; x=1796684032; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8cohzD+qmW5sfsNXaoQgdo/Qk9eAr7/mckvMjDjCvng=;
        b=GnjO7kAtFiFZ0KtdXxTarWqWmrTR4kMc//vfu7+jqJGFoo7FSxpqqt5+0hTgYUB4jN
         /S1zMAEiJiatTpQL6WSekTc7NFDwX40j4Ql4lhjZT4BIG3pFh7pvSRvizS4j+Biwiwfe
         fcauSc4LjlrVmC+5FW+W4rBkTFt56yZkAm8VmVW9odLlJ4azN6poh9/dfCr3wvWzDkmf
         G2eO1ifOA0cBsxpXFaMr8wIpi9srIpLm5JKmrZNEgs6BD7FWikwWHRgxK+ih59RNeNIa
         crtUepc++yb2KO9FuUhMscmVVcGwoQtbataRW+to4hJ1cxa+2CmWdJPBdzfKc3a69k80
         rzWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796079232; x=1796684032;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8cohzD+qmW5sfsNXaoQgdo/Qk9eAr7/mckvMjDjCvng=;
        b=MUXm4rwcgBs07+5DSGOJo5uuUdC06sFybyfyaEEBS/MFNoFfLTmTDvCM8hCExyeYD/
         NXLWlDkMqSeT6To6hqVZL64l1+bx4MOMqohn4nSb1CeYWVLZrhyNOIHI9EwZ1fDcQiEw
         ChUrZZ5PWV4we1xpiJBWSOSvOmpnPL8tdbp/MakAOj5EsNgvogNjWjyiT2j9kumNb4JM
         jlq2zclefpRpLkv+kDfZ/WRfO0jRi+/NVDVZhMgtMTiGfgY2Vjj9ep4SOhhgh5H9Kxge
         NeRVxzoD4WJgya3znmnEhvjeDSUpZSP99qacQLK1MeylOEjZnv6/nP4Lv3VyaW93kIN5
         c+YQ==
X-Forwarded-Encrypted: i=1; AL+hErHe0Rz1hc6J+IfPianHYDaM5YfwRcXNW4uQlQ0U3waTK7a/HZPE7aCId2T6+jZd7mlJqmLyd1nCmFWueA==@lists.linux.dev
X-Gm-Message-State: APuU4Z/tlm13A/9bceKA6T0jQ5K/lkRt+exCAw4yQ7+gW7/7VvVJZqnL
	saFW2lBHbx6nUV9UgXAvzbnFBtxaoeh5jdV99xJ/KCbLBOsHKhbsw8IjthH82hjATEeokQiDCCu
	MlZLc32FvkQ==
X-Received: from dlbtu5.prod.google.com ([2002:a05:7022:3c05:b0:1a7:44f:3bc7])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:7e82:b0:189:d6bf:7eaa
 with SMTP id a92af1059eb24-1b56f39c64bmr25856803c88.16.1796079231659; Mon, 30
 Nov 2026 14:53:51 -0800 (PST)
Date: Mon, 30 Nov 2026 14:53:37 -0800
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130225340.96859-1-irogers@google.com>
Subject: [PATCH 0/3] driver core: Add __must_init annotations to core
 registration structs
From: Ian Rogers <irogers@google.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Rafael J . Wysocki" <rafael@kernel.org>, 
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, Luis Chamberlain <mcgrof@kernel.org>
Cc: Dave Ertman <david.m.ertman@intel.com>, Ira Weiny <iweiny@kernel.org>, 
	Leon Romanovsky <leon@kernel.org>, Kees Cook <kees@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Nathan Chancellor <nathan@kernel.org>, driver-core@lists.linux.dev, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Following the addition of __must_init in driver-core-next, this series
annotates mandatory fields in core device-model and firmware upload
structures whose registration functions reject missing values at
runtime:

  1. struct bus_type::name and struct class::name (checked via
     kobject_set_name() in bus_register() and class_register())
  2. struct auxiliary_driver::probe and id_table (checked with WARN_ON()
     in __auxiliary_driver_register())
  3. struct fw_upload_ops::prepare, write, poll_complete, and cancel
     (checked in firmware_upload_register())

All existing in-tree initializers already populate these fields; tested
with an x86_64 LLVM=1 build on top of driver-core-next with zero
warnings.

Tooling note: Clang's require_explicit_initialization attribute
(__must_init) was used to verify all in-tree initializers, and an AI
coding assistant helped audit the registration paths and draft the
commit messages. All changes were reviewed and build-tested locally.

Ian Rogers (3):
  driver core: Require explicit initialization of class and bus_type
    name
  driver core: auxiliary: Annotate probe and id_table with __must_init
  firmware_loader: Annotate mandatory fw_upload_ops with __must_init

 include/linux/auxiliary_bus.h | 5 +++--
 include/linux/device/bus.h    | 2 +-
 include/linux/device/class.h  | 2 +-
 include/linux/firmware.h      | 9 +++++----
 4 files changed, 10 insertions(+), 8 deletions(-)


base-commit: f62fba71a846ebe59423bfd057af023b418935a0
-- 
2.56.1.839.g22a8290db9-goog

