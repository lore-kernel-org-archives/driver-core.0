Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972330;
	b=iPu6wut57bcIOo+mnV53fwRQEC1ZlPb1WUhMKQmaBkr+N7UkhGOu4bScTe0igLHlhmSG
	 QRZSkaJygRp7HCPscAs66iQ5w41Mm0wskFdOGMhBE+rNcK40MeNFbi+I+0XjO0wJLeVB+
	 lDkYXr3lC2vqShrEE6OHF2ddD7/CscG+fthbPMcZi/6rD9Q6x7ecqtJmcNFSrzo40Qvu1
	 INw4TiO3sp0RvpRKPeuj58bxNoHOghF746r7jQ0JR/AQsjo9pF8lh7f945FZwrwmKPFGJ
	 dr0YByxrkKcTfqme/rqKS8sJokstd0elSIFVxLgY5E6hjygR9slwe92ci/RyRCS5t+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972330;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RVgWt7J++GrQuQc7MFx1NWwCUwy1fFh/VCXDMnO3SK0=;
	b=qzBanRIbruRcJi4wMIXgICxlsds4hF0SwPRBcIiG/EQlT2UWq5T7H278fCRnPlSNDYm6
	 Z8OQuVXS9Her7XqG+khY2nZ2W8ODhutXR1/IqcGNWSeKKAUb5bqnfqLMWsvnjhpZi1fGH
	 V68k7vVp6llBYzLF/nwVeS9PhuR6airnUMPmuk93SVSYQn/nBYtZvZJk0/MUNkw/P9H7h
	 XkfT7Cju5/DLIHEHtirN/nnhkQd99/rAJ18J+42Y7ATYfAUGGEy6U53Q6ggP6rNdEicSG
	 3i98WsiHDQuLKhQcCSS5JHQdgp8ybEgDYqn+BERX3qDMH5rYCEP8y/FDmFF3isPU78A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G0X4Y1M6;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D812F606A333
	for <driver-core@lists.linux.dev>; Tue, 22 Dec 2026 20:45:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D812F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G0X4Y1M6
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94c91e29ebaso132276785a.0
        for <driver-core@lists.linux.dev>; Tue, 22 Dec 2026 12:45:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797972329; x=1798577129; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RVgWt7J++GrQuQc7MFx1NWwCUwy1fFh/VCXDMnO3SK0=;
        b=G0X4Y1M6dHuwdxnd/jNtFHICbxS+w6xROnM2fRi1Hv05XhrpQi7F88Go9BuzeO7HVU
         9K910Nc/eJidXduIJEYjdvyoRJdOX3wP+nWe6QcZTD3+M9aCC8jESw83/FjhqAE+xG85
         gCvOzp5x5b7zD0qs5ReCneGmHZ+beDg2Y9+UbgV/HEWxUDjztme0WTzPVYhSlk48ITDM
         uLCJLucBZZL8/HW9SZ5GM9Pe3k980AT20vz8reMAFZsoMWLOSIQ3qUpHbn4sa9YI8FY7
         S87jzCi6/XEzc0NXJQHso6D0OetDayO/gDZxBzsUW1GRUOI7F0rHpqbzW8ITacNOtbr9
         xTcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972329; x=1798577129;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RVgWt7J++GrQuQc7MFx1NWwCUwy1fFh/VCXDMnO3SK0=;
        b=22QBPOyQG44K89P9OG57gd4uRO4bHGgF/vPo+zHiHmz4g2zf/QXR+3KTPKzMcS5Bba
         2ONfLfw3bINvNXyOjnO2tDgw+gC7V9MwE0c0/FIJtzfJZgb1vv9ldQOtnpqZRQv73X0H
         HEggfNp3foVHvpW1eKiPr4wK0lYKt1vcS0tzU55dUM2NNLgHMb3Yi26XxDNjwu/Q5Swc
         H3wc2zzw2zNNKSAN0wHtG7VJI8wZx5yxjHQ3mMzO78zrcW632jaT1zqOZTmFXB0hFLjv
         vzkG/hA6PPe0SiBmd+InfQKV2f/W/ywWIJFM2+ZCRNf3U9nuiOjfHULBTNDtg0Ddayb+
         gpHg==
X-Forwarded-Encrypted: i=1; AL+hErENGQy3GX77aokfZcD9a4wK4k7VIiSR23R9gTgpYUBNPfN6zwIs0issPQowyR4l0NLJzPZoYsmBSEUmcg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFQ+5TEUfaXxTHTMD+tUK1MAjpDs+Fk6oGuJ25RPWR0Ha96kk6y
	OizzkDAK0GBZgrokN0qh2vbCOogRwSWbpfSavvO7w0Mj3+Vj2g5ULjgo
X-Gm-Gg: AZFdTZeXOGn4FvtIXfK4S72me8sHlMzZFwpikYm2PiwWTP7LnBVhxxFQc2rzif2Dsge
	7EWj8xdDK4dSahLEwjq6XYU0K6u0KhPhIQxlW+zan5z8hHxk3lzUhCYrIQPIYnvIj3B5rWYUHGQ
	C7at265ZONCUa/nVUsZIWxmkcOtXIc3Pth2Usak3daT7TrvwACKOxTQYOL2XbBUgYY9fyxLVxBS
	FMaf47HWsFohDH/PbiOpHXXE2M80hgz4khDIGH14eqFP52ulxZRt9ZOAq25ssuRSg5gj5v1sVDy
	EkPWQh6d3L/B40MK8+6pGU1tKZ2ib/2RHW0aH9g+hNnJ1rq0WtIK5h10URc/2N1K0ywHPpTjjHA
	3sDoGj0Vrx9oqdcW8k+8nrta1pp25v4etMP6JXnWjA7uJZfLAzTfwYTKlOJmjckSXl81Z/Ieybf
	2GUA3E1xiYOfKnkzy2AIU0f6KheGZJ076yS8Zqn31jho5Q3SwNUuxdD+LVVknbTwRqAP/Y8Oapc
	bvM+KUFt94baDI/+94EMz+1BGkPpkHPftGOo6qZm7pY/Z1E9HDQlRzc94r0nBuu6GU0vfkogtfU
	wKnQCd1RPoww6hcVBp9UiJsjru9DGcE52nPw5uZ6qmXDnRLQZueFqSU3hRyTAM7oQuhmV3s=
X-Received: by 2002:a05:620a:4d82:b0:94b:3ed7:1ffa with SMTP id af79cd13be357-9562c1f055amr417337685a.51.1797972328700;
        Tue, 22 Dec 2026 12:45:28 -0800 (PST)
Received: from tofu.taila6b446.ts.net ([128.210.0.165])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951def4cffasm900330385a.8.2026.12.22.12.45.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:45:28 -0800 (PST)
From: Georgios Androutsopoulos <georgeandrout13@gmail.com>
To: dakr@kernel.org,
	aliceryhl@google.com,
	daniel.almeida@collabora.com,
	ojeda@kernel.org
Cc: boqun@kernel.org,
	gary@garyguo.net,
	bjorn3_gh@protonmail.com,
	lossin@kernel.org,
	a.hindborg@kernel.org,
	tmgross@umich.edu,
	tamird@kernel.org,
	acourbot@nvidia.com,
	work@onurozkan.dev,
	driver-core@lists.linux.dev,
	rust-for-linux@vger.kernel.org,
	georgeandrout13@gmail.com
Subject: [PATCH v2] rust: io: restrict resource request flags
Date: Tue, 22 Dec 2026 15:44:45 -0500
Message-ID: <20261222204515.1711593-1-georgeandrout13@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resource::request_region() passes arbitrary resource flags to
__request_region(). This allows safe Rust code to incorrectly mark
non-RAM resources as System RAM.

Consequently, memremap() can return an invalid direct-map address.

Introduce a dedicated RequestFlags type using impl_flags! that only
allows IORESOURCE_MUXED and IORESOURCE_EXCLUSIVE. This prevents
callers from overriding the resource type at compile time.

Update ExclusiveIoMem::ioremap() to request the region without
additional flags, since the resource type is inherited from the
parent.

Fixes: 493fc33ec252 ("rust: io: add resource abstraction")
Suggested-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>
---
Changes in v2:
- Introduce a dedicated RequestFlags type using impl_flags! instead
  of masking resource flags at runtime, following feedback from
  Onur Özkan and Alexandre Courbot.
- Update ExclusiveIoMem::ioremap() to pass RequestFlags::empty(),
  since the resource type is inherited from the parent.
- Link to v1: https://lore.kernel.org/r/20261222063310.614883-1-georgeandrout13@gmail.com
---
 rust/kernel/io/mem.rs      |  2 +-
 rust/kernel/io/resource.rs | 20 +++++++++++++++++++-
 2 files changed, 20 insertions(+), 2 deletions(-)

diff --git a/rust/kernel/io/mem.rs b/rust/kernel/io/mem.rs
index 32a919099dcd..7214050221d9 100644
--- a/rust/kernel/io/mem.rs
+++ b/rust/kernel/io/mem.rs
@@ -201,7 +201,7 @@ fn ioremap(dev: &'a Device<Bound>, resource: &Resource) -> Result<Self> {
                 start,
                 size,
                 name.to_cstring()?,
-                io::resource::Flags::IORESOURCE_MEM,
+                io::resource::RequestFlags::empty(),
             )
             .ok_or(EBUSY)?;
 
diff --git a/rust/kernel/io/resource.rs b/rust/kernel/io/resource.rs
index 29771355cfce..eddb6ad2c80c 100644
--- a/rust/kernel/io/resource.rs
+++ b/rust/kernel/io/resource.rs
@@ -98,12 +98,14 @@ impl Resource {
     /// Exclusive access will be given and the region will be marked as busy.
     /// Further calls to [`Self::request_region`] will return [`None`] if
     /// the region, or a part of it, is already in use.
+    ///
+    /// The resource type is inherited from the parent.
     pub fn request_region(
         &self,
         start: PhysAddr,
         size: ResourceSize,
         name: CString,
-        flags: Flags,
+        flags: RequestFlags,
     ) -> Option<Region> {
         // SAFETY:
         // - Safe as per the invariant of `Resource`.
@@ -176,6 +178,22 @@ unsafe impl Send for Resource {}
 // to which are safe to be used from any thread.
 unsafe impl Sync for Resource {}
 
+crate::impl_flags!(
+    /// Flags for requesting a resource region.
+    #[derive(Debug, Clone, Copy, PartialEq, Eq)]
+    pub struct RequestFlags(u32);
+
+    /// Modifiers for requesting a resource region.
+    #[derive(Debug, Clone, Copy, PartialEq, Eq)]
+    pub enum RequestFlag {
+        /// Resource is software muxed.
+        Muxed = bindings::IORESOURCE_MUXED,
+
+        /// Resource is exclusive.
+        Exclusive = bindings::IORESOURCE_EXCLUSIVE,
+    }
+);
+
 /// Resource flags as stored in the C `struct resource::flags` field.
 ///
 /// They can be combined with the operators `|`, `&`, and `!`.
-- 
2.47.3

