Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335861;
	b=ZGz8i5azvxT6u298FZs5h3zrhpKERYtxYEQjZSDLtxN1oQDsH0D7l+1klS027byG0ahm
	 z4MK/P/mnT1sIpydKafd4fFZ7Ke84z2+lAHWAmplOcd4XXGy+pH2/ZekcrD3dhu0V9a4z
	 JMQXo0577fATIhXJHsfqVzCc1rKwX3KfdgJEO3mBAPJR70Mtnba/ejJDcf0mFg9ILqMcl
	 739LGl8e8gyYRT8jnYh0YJXq0MZadSXtWz1K2k7qtmIHLCbF0num54KAiRm+iWEyvu99o
	 kF/saAKEHBZ33e7+3SjKGmsm/JlNevTOZcte3/CvXn/cbzWa0CbDl0sgpLDqbOslA4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335861;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZErKBKYgyZXxhzUBkLRHXz3Lrj4sCuW0MwpLkUeFBPI=;
	b=3kjQVocsb36t5dEVFOFOLViEy+a2lUfYgEA5uGYLwOmn2jWnTuT5UfFljdlrn5+zqgwP
	 +ivKUwekyVQMyvU6x//IswdJKj+wG1gd+4F3yb6KPPfAsJGM9s0WD0/W89wKHnqURQxEC
	 ETvittujEzbeivQFYdM86hTbKz06pvJmy+Yc+83AIcc8Iv1028fFMoMIIHasW+ZTEqeSC
	 lFv0YGT3BsBS2pXCB2UURX31UcxF6F6NmyZOP677RwxLzR2G/3/W6ShoTYQsL4GQ2+dGe
	 RtYQxBmtEWyEHnMElV54nakKCuBSss4Ukt1NF4o4cBELY9Q426uSSltderi+NGSyPQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=atotTxKe;
	arc=none smtp.remote-ip=209.85.128.72
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com [209.85.128.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B811C606A33D
	for <driver-core@lists.linux.dev>; Tue, 15 Dec 2026 11:57:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B811C606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=atotTxKe
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bd8f9a9742so2223865e9.0
        for <driver-core@lists.linux.dev>; Tue, 15 Dec 2026 03:57:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797335859; x=1797940659; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZErKBKYgyZXxhzUBkLRHXz3Lrj4sCuW0MwpLkUeFBPI=;
        b=atotTxKeROoQS0+SRAH4sprwA00FvfzDVE8xvcDE/X+XTjFsyDXqhByQsCLgzczDqg
         /RkfAylN5K+mHstvxkKf7Zt1OIgOUGtivtiwmZ+Zb2NqXBF+hGXxInWyucf/nFcV2OI6
         t5+hLWeDoSNAcVsHlhiIMBB4Sj0x8CRHaZIWFRCGurrq3KxKyXdMA/XIR9Hiq9/lpx/E
         9xdWCaip+QZ/m6Yy0EcVDKE1aFWK7jLx1U22xKnl4YqmyZ2R5Lij6TZVy8fuN0Wc7tkQ
         xoyGxhNy7E9/d/Sf39ArwiQqc1+uTuAj+G+W4vIv96+d0mBIDm8Uok0VjKcEjzX0X6F8
         J4sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797335859; x=1797940659;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZErKBKYgyZXxhzUBkLRHXz3Lrj4sCuW0MwpLkUeFBPI=;
        b=j5nSsS4sD+nN/eeh05nPSk0vjkHN0bV4iwmJ2+69hjO0lpdS6LuIPKEyCUCTu3RiWR
         TBJYTqbaZisbwhBelAdpEzdxcDPj/p1JD2kzUN+jmYhMZmbZO2Zk9TbRLQA/h1bijaFS
         qFNCDbt5WpfjCiZ3eFQ7f+Qv6Hc5REpGIpQIlRNG+rjqVJglSHp0EDVCPHnJVBP1s/bD
         119u9pcDD4bxXgFGt75/QWSS3a7xeZdZ1+zgTe7wftXQzWh7Mv3fcscha+HckOZl1SBc
         2JJqRi3cSlCcr0Huz1YiwQc6/CELRlucs6efOEdOqBDWNHZNDS92EWxIUVDd+zuAl/pf
         +ytQ==
X-Forwarded-Encrypted: i=1; AL+hErFAfE2lxgkAHB09C35HwVPPm6eliL8VojhrlPJn0exJEmadh+H5/2GwPwa1r+3mQJeH1YMkA76qYlIVDA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHYQh7dP9Sijf9je5itlIfMUDbGPLoX6+6O1pRxnEQJI7BqqlGy
	gjiVoN72P8gm5dceD0kd+8QDHMCBXOiq7IWufSCR2k0ulwOhTkrF2fsjp6/0Dvnu52sqMrWcAaY
	hWmZ2ioGk27UD0z7r9Q==
X-Received: from wrmj17.prod.google.com ([2002:adf:e511:0:b0:4a3:6d62:8105])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600d:8:b0:4bb:d58e:eaa8 with SMTP id 5b1f17b1804b1-4bd8c1011aamr27573235e9.1.1797335858845;
 Tue, 15 Dec 2026 03:57:38 -0800 (PST)
Date: Tue, 15 Dec 2026 11:57:25 +0000
In-Reply-To: <20261215-rust-workqueue-v6-0-9143688862d7@google.com>
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261215-rust-workqueue-v6-0-9143688862d7@google.com>
X-Developer-Key: i=aliceryhl@google.com; a=openpgp; fpr=49F6C1FAA74960F43A5B86A1EE7A392FDE96209F
X-Developer-Signature: v=1; a=openpgp-sha256; l=1146; i=aliceryhl@google.com;
 h=from:subject:message-id; bh=7E75Ekt+pC+BkqMwu/hN4UDOpDtk+BYJ0n9g8Drwvs8=;
 b=owEBbQKS/ZANAwAKAQRYvu5YxjlGAcsmYgBrISst+xB45CrYTEyaq9DokobKF5B3lH1Wcqoiw
 4W/YM9FDuWJAjMEAAEKAB0WIQSDkqKUTWQHCvFIvbIEWL7uWMY5RgUCayErLQAKCRAEWL7uWMY5
 RgPGD/oDAAuu7Apr1KhW0uM7FnJXNr92PDgxok+n4a0wSNG1Ly0nH0iwefUVDUY/WnZpKrHwr3h
 yYRQShdKcFZ4nOgd32LJFYWPtAsqPKKnRlhvvOFrvW68/QyiecAKRIOQHRtGSiX9R819Pe6f75Z
 Ekv1omGMK5t9tfh22996DkEW+L5eukkpYlh+OIyxOt72s6MqsgPvlMb7ETNsFtIv9C/oEvVFFLR
 AtKYSocojdOleNiOCj//1to4emDTh1twPTZERGF9Ysaj6ze55PneI+FDXTVEuhmyk8zYh/fd6sa
 xavN9zRINQIIIuK1yQXYp+bPaFK7bhM3FTIlhrJOIlM3/jbXdrrEuTjU1cJH6DOuWA1brFfFd3F
 EFPcVrurOxQOKlOhbkyuWzeUeAK+RsT0q0tHBo5PL0kMwwLfEhE38CX6bOC5NNDb5jR8zUgS2dq
 o9Ga2Y/gnN3fMI2tySioQrCDPKWcPDVvtekDNWnZZqQnvdD95SWSRebhbMqvKg1gk0t03E5OXS4
 BRnXoNPIyR2YZZL01Sm59PJpAE3fqEwp+lnzg1SaG7+CdZBE/dxrmf6/X6mVAzMBv3E5jy8B/Sz
 fO852njv7zljdhRtgvypJd+XFzjkatLc8yUjogi2SNLWv2aahmDnkKsPCiCPq7c/eabZvSX9ev+ Yj4v3Q36pbOvXCQ==
X-Mailer: b4 0.14.3
Message-ID: <20261215-rust-workqueue-v6-3-9143688862d7@google.com>
Subject: [PATCH v6 3/5] rust: workqueue: create workqueue subdirectory
From: Alice Ryhl <aliceryhl@google.com>
To: Tejun Heo <tj@kernel.org>, Lai Jiangshan <jiangshanlai@gmail.com>, 
	Danilo Krummrich <dakr@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	"=?utf-8?q?Bj=C3=B6rn_Roy_Baron?=" <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, 
	Andreas Hindborg <a.hindborg@kernel.org>, Trevor Gross <tmgross@umich.edu>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, "=?utf-8?q?Onur_=C3=96zkan?=" <work@onurozkan.dev>, 
	John Hubbard <jhubbard@nvidia.com>, Philipp Stanner <phasta@kernel.org>, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org, driver-core@lists.linux.dev, 
	Alice Ryhl <aliceryhl@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following patch will implement a workqueue builder in a separate
file. To prepare for that, create a rust/kernel/workqueue subdirectory
and move the existing file.

Reviewed-by: Daniel Almeida <daniel.almeida@collabora.com>
Reviewed-by: Philipp Stanner <phasta@kernel.org>
Reviewed-by: Gary Guo <gary@garyguo.net>
Reviewed-by: Onur =C3=96zkan <work@onurozkan.dev>
Signed-off-by: Alice Ryhl <aliceryhl@google.com>
---
 MAINTAINERS                                    | 1 +
 rust/kernel/{workqueue.rs =3D> workqueue/mod.rs} | 0
 2 files changed, 1 insertion(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa2..13c0ef4301e9 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -30271,6 +30271,7 @@ F:	Documentation/core-api/workqueue.rst
 F:	include/linux/workqueue.h
 F:	kernel/workqueue.c
 F:	kernel/workqueue_internal.h
+F:	rust/kernel/workqueue/
=20
 WWAN DRIVERS
 M:	Loic Poulain <loic.poulain@oss.qualcomm.com>
diff --git a/rust/kernel/workqueue.rs b/rust/kernel/workqueue/mod.rs
similarity index 100%
rename from rust/kernel/workqueue.rs
rename to rust/kernel/workqueue/mod.rs

--=20
2.56.1.987.g2ec0ab4260-goog

