Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798474841;
	b=cVwRx1HvQGcw7KdcEF7cOuzH3OluAG+9oP0oVGwihV8DOBpgOw0VgYv9BHzUUZH8FQn9
	 sWiwWq9AA1t7ZkMhyGELVzxqco3BxbyFdUZKiH99lppe+OejJd8JruBCFH585yX8B9+6Z
	 7b6GLtl5ozorDm1enVSq1zxm058HlYTGhmmoQAbsXuDTRSCEMuRJsNSEJAQgM37DFQ4YK
	 1UD0j/zYO8ojsbYB7+CSx19ynoUx4Os0G4IC0OIZjrd1X1ad9GYs2KIfnEvzJeCYzgxD0
	 u1cJ/Ufw0lO4wAGrs2Ygl9uCwU/DFeQjvVElTkVFIlC8vt1k2413vCnoz3o0XJYrPWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798474841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=q78mm+UBkQaSQ/A9ivnO6CgvWUVQC4hB5JR60F0LiiI=;
	b=P+GT1NywCol1iGQSsGh3r0pNTuZJ/d1eRV1hlLKORxvDZilidbVOLpV+KqYxz9+6wWmY
	 5MuHrRfv3Mw+xZEmZe4X61FFXOu1XcTWAKm8Lga7tRUSMBzhqn50JNE1Ry2Tsr2rrwA3p
	 gZ24zrdn1+Suer8HXJzzfw8sRDsjoL6D0gch7EPbF+fpOHch4SzaGt/Q3ic8N4gBCu7dn
	 LP30hyVOhuSByRLrdSwoZVHXTbURSeOhrDCN17xw52ZoXc9FxeSkAPdmdvW2TIYNRB9oL
	 aw7BrnCAQrNnbNks6vQCAYvbR5xyh32cJqvuAJlFKupg34Bkb7N7OYTluHqRDfIs/iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nsbOLqgl;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC212606A335
	for <driver-core@lists.linux.dev>; Mon, 28 Dec 2026 16:20:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC212606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nsbOLqgl
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-5624511ebc5so3487651cf.3
        for <driver-core@lists.linux.dev>; Mon, 28 Dec 2026 08:20:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798474840; x=1799079640; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=q78mm+UBkQaSQ/A9ivnO6CgvWUVQC4hB5JR60F0LiiI=;
        b=nsbOLqglGKWVSSj/siEQlEw6Bqa9kKEg2pm4rMXG4Ig21A+2nElSCzhudnB1YQAAUe
         xsFCTnsbwydeOER1V2PUCNqc6ByTkDlPh7jz4m6EibXd/PnzUNN8iEV89ubG73rTLBin
         EMMdb8o7LZNq62s0Ttc/ohvBrRn/MotsTe9ziUViVcYPqqgH06tDxoPuc0Ohr1GbdqQM
         mriistvk1GJTz67VXqSZwZeXQ86LsPiWCQMl01p5wmv48VkwiQWYibFtlbm2oOkbKK+Q
         1Y/ure+FfMWHfuRJo7D/m7JYaWRQhhwTq5t8tWBVHDbe5Dujf0MgdfzOu+pmNbINO58g
         ++Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798474840; x=1799079640;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q78mm+UBkQaSQ/A9ivnO6CgvWUVQC4hB5JR60F0LiiI=;
        b=GeGaTKQbJ1CXyU0uIkSkYDjNP9Gj8MqIgB72x6CWIbtaOiG3wpAZpX5UbLvFOEtF+k
         5go2ehZaRkRTIU2HIuAhXfQF5R0Kh+Rnq6Ehk71rBIo7ljrp/TW5vSFxtd693o4UPHoE
         9rOv2JQ3AMZUJ8wyGm3CdLm5pT0vJshqXYdKNps4IygV/EnYqpwOuvk+pEG060uwU/iG
         VeVxMn4QQnGAXLfz3uwLJMHFWLB8yH/F7flAKGsPNtrp4u8U6UefwpZNBRDDyLekxMO6
         eG/Ed4tMXZfwdTdjrziB+xI/GmH/lK7lsXLZVqJso6Z3tUvnks/sYtbrlE/98tGLJ2l7
         FE/g==
X-Forwarded-Encrypted: i=1; AL+hErGqgxjy0NHU598MxhMEKp8k0OzZ+L/R96OoRk/IKlV8Ztwat+ach74kYg8aYFvgOPCBT+tY7HBJa2eRXw==@lists.linux.dev
X-Gm-Message-State: AB4q+uF849ubbkpwkx9cgiej9NnoRYWuwZVA5w6COfv6yWYocQQZ8Wco
	1QuZyJDluU6woFxJ0aw7cjo5tTzk+/nOAfx/mzLZZWT1Q8kMsDNHCkRB
X-Gm-Gg: AZFdTZfiLHQMIO/36idIE4pns5TK68vFAmaXyh8YDVkolQXPQ+dgpVDHbupucmiwckC
	6+9iZbpSJIYuTgJW3IHf6+Pu/1nO1Ulg0eDxRKPAtvQwXG7ZrXNolFJURh/x//lWJj/YeBuFawW
	IQCAnpTcSiaEPY5gpvxLTJ+YL+0DK79WWcd1KPG6qa4bv6RUhkl+0IPhMQakPzah3KV06aM0Qsw
	zclOpuxYMKefnyKPuCZnmgrpoXrGd9ojPuQ3oTF32cFMsdMeNIBlXyttbZiC8y/nYlObPpLeCcd
	VZrke+yx69ZmbOZDRT2DLhCcEyC8wVyygQVzN4B977K5gVsKCqNi0mlnSLtmB8/Sg7sMHFjhPF4
	zaZGD8aRVItNojsHQPUbpU3NcKKcsP20BdGpOxtoWXZnpBcqt9CwlraNIbQaHIjehIS7KZTQkip
	6D3t7H3JQu2/Ef9crUduDb4ddquxPfr5FlmbPwlhAgNUaeLAZV0EYa8tq6LP3U0jDYbsrp1C6La
	qUd3aouhc4KibTWv2HFv8n+Z/nRyt0bYTe6EcRNI+qmFFQeCEjXN+umYy+fNrJMaerpNX9+Gzxb
	sYGSI6hVE9pQOrvNjx28Pd8j8wxK6Pth2T/yHmK+6AgbO7Avy3J0z0ykC2qULwrBLzkdGAAs
X-Received: by 2002:a05:622a:347:b0:55e:2e5e:48a with SMTP id d75a77b69052e-5608f42f1f3mr385305261cf.1.1798474839595;
        Mon, 28 Dec 2026 08:20:39 -0800 (PST)
Received: from tofu.taila6b446.ts.net ([128.210.0.165])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606e99ffffsm224824191cf.13.2026.12.28.08.20.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 08:20:39 -0800 (PST)
From: Georgios Androutsopoulos <georgeandrout13@gmail.com>
To: gregkh@linuxfoundation.org,
	rafael@kernel.org,
	dakr@kernel.org,
	johan@kernel.org,
	ojeda@kernel.org
Cc: david.m.ertman@intel.com,
	ira.weiny@kernel.org,
	leon@kernel.org,
	boqun@kernel.org,
	gary@garyguo.net,
	bjorn3_gh@protonmail.com,
	lossin@kernel.org,
	a.hindborg@kernel.org,
	aliceryhl@google.com,
	tmgross@umich.edu,
	daniel.almeida@collabora.com,
	tamird@kernel.org,
	acourbot@nvidia.com,
	work@onurozkan.dev,
	driver-core@lists.linux.dev,
	rust-for-linux@vger.kernel.org,
	Georgios Androutsopoulos <georgeandrout13@gmail.com>
Subject: [PATCH] rust: auxiliary: require static device names
Date: Mon, 28 Dec 2026 11:19:09 -0500
Message-ID: <20261228161909.2188531-1-georgeandrout13@gmail.com>
X-Mailer: git-send-email 2.47.3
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

The auxiliary device registration stores the name pointer directly
in struct auxiliary_device without copying the string.

Registration does not retain the lifetime of the supplied name,
allowing the caller to free the string while the auxiliary device
is still registered. This leaves a dangling pointer in
struct auxiliary_device.

The auxiliary bus expects the name to outlive the device, as
described in [1].

Require a 'static lifetime for the name in both Registration::new()
and Registration::new_with_lt().

[1] https://lore.kernel.org/r/20261013192935.2243291-2-sathyanarayanan.kuppuswamy@linux.intel.com

Fixes: 0d1803d25f8c ("rust: auxiliary: add auxiliary registration")
Signed-off-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>
---
 rust/kernel/auxiliary.rs | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/rust/kernel/auxiliary.rs b/rust/kernel/auxiliary.rs
index 901a06c55c30..deb269c45d2d 100644
--- a/rust/kernel/auxiliary.rs
+++ b/rust/kernel/auxiliary.rs
@@ -470,7 +470,7 @@ impl<'a, F: ForLt> Registration<'a, F>
     /// If the registration data is `'static`, use the safe [`Registration::new()`] instead.
     pub unsafe fn new_with_lt<E>(
         parent: &'a device::Device<device::Bound>,
-        name: &CStr,
+        name: &'static CStr,
         id: u32,
         modname: &CStr,
         data: impl PinInit<F::Of<'a>, E>,
@@ -496,6 +496,7 @@ pub unsafe fn new_with_lt<E>(
         let adev = boxed.get();
 
         // SAFETY: It's safe to set the fields of `struct auxiliary_device` on initialization.
+        // The name has a static lifetime, as required by the auxiliary bus.
         unsafe {
             (*adev).dev.parent = parent.as_raw();
             (*adev).dev.release = Some(Device::release);
@@ -549,7 +550,7 @@ pub unsafe fn new_with_lt<E>(
     /// borrowed references.
     pub fn new<E>(
         parent: &'a device::Device<device::Bound>,
-        name: &CStr,
+        name: &'static CStr,
         id: u32,
         modname: &CStr,
         data: impl PinInit<F::Of<'a>, E>,
-- 
2.47.3

