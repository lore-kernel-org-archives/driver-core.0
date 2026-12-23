Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798044683;
	b=mDfCOLQ735TeMCuWCkxX+wS17AtW+SZ8eMXZfqvHwUWW3nRTDa1x24iu0yjHgedicqPV
	 PQogzWu3xYdHOyg90wP9zpY8ydJtQb+d5PY7/AiHqcOg72c273hzrSzz2r7MryceJN8WQ
	 GacVHDWp7mFQbSCmQpVN0AlpdWpgD1fJR+NZ6Cv4Qzjb0VWElabT3HMxEtwHlAaiQfCHn
	 c2h/MnXhPaqYfPbnLKFZOOW9f8hBMngk42g6fok7I00LlZQuavXkEJG4fkwgIN45wjyjZ
	 dcbBCTUBDGdCpSTfkC2oJvBoPjUfkQCXz2Ba8Y0gqb6aQnEbMtx/eFn2OxLbPfXHYoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=sLT8rAXS24whkm2/l+asoK9mQyaQlxICwn2Vm5qJ9Ig=;
	b=ePZgc36iDskF2bvDaNgNlt4rCI94J3vcUzcG9ixN/S18Q0wwHTmLFa/YuOgfPdtAwKuu
	 TnN5cIi9+mKlWeBJG8SNXxnizaB5i97rOlbZ5lYkF51Zhvg/gj1YhStIsoldwfFMXiuV0
	 LfJOB99q0qbqh0sj5FDzAeELDGKRsj2q4daHollLtZ6jpzhuCKANrbf0lOosEwbwuS3Uv
	 m/Xd9d+ey0+sREOvaA+8EWEv6Yg26+046y+OuAxJc1se6hbvHYwfgQwh0YIiXv8XVudeE
	 hRVzIN1PJjcpFrHCylAiWROjfjvHpJfHfM7x+Ln7VdQxf/ShUliQDD8pdzERzmjGE4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gKJWsnuK;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0DB3606A31A
	for <driver-core@lists.linux.dev>; Wed, 23 Dec 2026 16:51:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0DB3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gKJWsnuK
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-56070770cafso15982301cf.2
        for <driver-core@lists.linux.dev>; Wed, 23 Dec 2026 08:51:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798044682; x=1798649482; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sLT8rAXS24whkm2/l+asoK9mQyaQlxICwn2Vm5qJ9Ig=;
        b=gKJWsnuK/kdgyVtOYFyj/V+R+5dASSk8uf7RTd+3JT8JaS5qIZ1gr5NkzgShi+IuPB
         /Zs1itv4+EGEh8eUvo2Pqe5nWMIOamoCQS9YjJfTEFl6b6FB+1OwwLhYIPaIp89EPBkC
         e5yCsNsROy8vUZDmvddSTKC6SNZ+pHusruDRSgXk5257KnREaSOB1+86cXILriBsM0Wx
         zGJmw4VtukHuR9N0tkGFG3o/TJHuX6S7fZapEQEYLneQ3RYWn7geoMi6VtBa8BnXwEwk
         ugtFmuLMZCTYYUSuMZneIFvCCK775dzxCKzRbBwJ+stHUgEAWjzMo8yShfS5QS40CF8b
         UfxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798044682; x=1798649482;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sLT8rAXS24whkm2/l+asoK9mQyaQlxICwn2Vm5qJ9Ig=;
        b=vlTpEAM6codap76efMNDcnlRc6p+dFoL/OVXh7Vo7Os2AIGDJQJIo68HPHRPvJcKMQ
         NhbXfe+u+2WHcD9SrpUBt0yKaEDsSyTdpFf+xMC2zlWSQ+jv/fmmHBaq23lKGYkvytll
         LY+eyf7oqfL7CZpod6Zo2LmljlAB9xX9ONd2IuQj6Mny6cBcGkeWn4luSAu8uDT+maFM
         +FgfuG70KUpdqzrvEe9bQOQALjuU8ZIj9GDReT1FZBbDTzgYplD8EaqGyBT4LClAh3uu
         u2memswTlPVgoEq8EglitySEWyD13a9LBL8DqIr7/hA7jGj9nDOtn29/kWtNjdSFeNCf
         Ec0Q==
X-Forwarded-Encrypted: i=1; AL+hErEcKZwrCvu0lJlJEsi/tjvlc9tV+87kckbUiFmycQhYGCvYS8G8bfw7XXBh9a88OYfT2mccpP+Ztz+gZg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGioRC19h8glHkGazn86SIGRtRmKrdtGafMT/TOydq2tvqjTK/0
	OBxQLMyUtY5FHe/xZFNB4n2Mo0/m6cfZVXoX00JZ/3yiTbL8N5jYsfLY
X-Gm-Gg: AZFdTZemFyOze/UqmuaLUjCKNCkzV4lUFSVbTj9upTYXfyCwvfuAfEoQCnwD3C+eyII
	F518OzkekTW/tGXKOCZDaBD2FiyEJSNmwO8sUkrwj8c4GTCsZJY+yRP//33Xy9P/1B5w2vxgfdV
	5vKlE292lxHr8E2YZ1ga0JhWMgSjoMfVnGlhb9GMZ1vERbCrG46l8YdeFSvuA1LMVQl3kUHANa/
	DFhoJ7qfAxNwkzRD28HRRasxatVAR1SV6B68eiWJ0lIrG1+hDV7gXoj/016lndLq3F41uo6X0lv
	Sk1nDbaK0bG3QhY+jevIOSm7IdAxwUcsQX9U1teLJWJhvt1E1W3G9gohI6RRBbltZET17e6kTNM
	3YhGKyKRvzgEuF8YeZPyxJyyB8qbtapcYvuoh1u4shCZFUGBEBI8rUis4qLzn9VM0slt15w+n8+
	B60CbONRK1Sr9efoPNNaRzT1oq3dWyfZI96uMa+v8mg848ogbPYv3cG2Kjwdgw6Z3Gq4RI3syix
	ycZA+SlL7EXY4Wgte1HU8slyakbfHEEdD7PW78wRCREFGHuQnuA8UvxkukZEeAnqhq09SCnwZBG
	iEvsNEnqOgd8vhhNoPetMlGRjfdxGsEhUC0PsgcYtqlKHG4Q6T1BoxFK5NXNX+O7UKejkdvY25E
	zZHehqHLYgKKXCtq9
X-Received: by 2002:a05:622a:2b43:b0:560:4613:dea4 with SMTP id d75a77b69052e-5608f45f3admr107915691cf.26.1798044681630;
        Wed, 23 Dec 2026 08:51:21 -0800 (PST)
Received: from tofu.taila6b446.ts.net ([128.210.0.165])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a63cc22sm120708901cf.9.2026.12.23.08.51.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 08:51:21 -0800 (PST)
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
Subject: [PATCH v3] rust: io: restrict resource request flags
Date: Wed, 23 Dec 2026 11:51:09 -0500
Message-ID: <20261223165114.3845892-1-georgeandrout13@gmail.com>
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
Reviewed-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>
---
Changes in v3:
- Copy the C comment for RequestFlag::Exclusive verbatim,
  following feedback from Alexandre Courbot.
- Link to v2: https://lore.kernel.org/r/20261222204515.1711593-1-georgeandrout13@gmail.com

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
index 29771355cfce..256fea1e5c44 100644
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
+        /// Userland may not map this resource.
+        Exclusive = bindings::IORESOURCE_EXCLUSIVE,
+    }
+);
+
 /// Resource flags as stored in the C `struct resource::flags` field.
 ///
 /// They can be combined with the operators `|`, `&`, and `!`.
-- 
2.47.3

