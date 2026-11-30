Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796079239;
	b=IMS2iFMANwtm/QaY62D0EqLUbGf7eRWyqGBxRUUwdYlNTtNolarNNiLRqLqj9cP1r08r
	 q7U+oEfAKz1wcbeqxAjgFGWSC1FqImxlzQEWWtlBrt6SKAvAek/25i+LLmrSQE4lJBFVe
	 FeoQzFZQgeqcwDs9/eGbU6j2qE5T+nD4Sc2rwuQwlAWLHlhKoTAGnyy9uyJoMKkmOcyEE
	 hInKPW6/gArthnsYhxQCng7JDuIZaM/OagA84c8+xofJIwis4j1CVd+NY+qUMLKuYMhKk
	 5q5bFVlaiUP4dwAnBCmBc8GtKAvHzdcegKDgnwuEwgkj8AmW3DEYFd1XddbRIDfCNdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=62Wfy+i8FJFpSMnVfrzLH+SU9wxJ0R0rHXMC8fiVnRQ=;
	b=RiizGsOVWNjXKNiFOhKdROgZ8f7kNwD9HvaADYiX9kqRh3oDZcxTmoOoPMxcAYYKCH57
	 a3+JTb+5XMcM22mXcsTMZURVP7/bM4wF53AgtcR1P4XPtNWjJ/grkhaz+yCGy6X/AUxO4
	 nK0Hk4uDmyQnhDFK8GY5Jr0vJ2M6EBJ3T7ASeSYXelAcKdpjjB6XtUXyBCYPekvVdhgjw
	 n4+IM/tROrYinwKOcJuPOXvP6/dqbYyJEQdt5czZYW8/8jCVb85+RXISItiAlkHT+guMW
	 Q/lA2QTwXYULaaGzvS8ftPwc4l+f7b+b67ma6PrSZ23fsVd07/8HJcA8cOPfbQmF22Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dz57h5dR;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1316D606A681
	for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 22:53:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1316D606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dz57h5dR
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386177b0516so2523641eec.1
        for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 14:53:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796079238; x=1796684038; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=62Wfy+i8FJFpSMnVfrzLH+SU9wxJ0R0rHXMC8fiVnRQ=;
        b=dz57h5dRKsD6/UlBO9ybQdSLlweJOx+eghiIHsNZ6bctkE+2hiUXzhbY1DLCEsl+Lx
         cFGyZXp76/jhNPMGrm2H7Yca0pT0ttb9pqewAFgB/n7mUz5B378qUh97bQkkCF6uIEsD
         tNbHVqk63nrBQ8l/xai1sed6/ood+/82Lantsg+m2LXdKtsrYpwWjNpE40WKA5nLojc/
         D2wSEeg5SImWz6QzHSthWgE5gIBSz9g4vJWzwR0WnFWP/1UoHGtUxsNayVgjXt7AhJCg
         AIaSlLiv6fBOhhm95Vw36T2O9YzwYuWngGGh7WmlFpQFkgyh045ojVi4+YwdvVkgd617
         6DKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796079238; x=1796684038;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=62Wfy+i8FJFpSMnVfrzLH+SU9wxJ0R0rHXMC8fiVnRQ=;
        b=HUyJ3c/CZx6DBdykv0IHFIfHnQd/V8Jvbdlw23k+SN5lDbMqB2yE65tEUR0S3lcP3C
         l0ASOOOClbNpXoGQCPXTOr4Et3eLurbDib+feqrdrsEHrHkDEQIIgMGJ8Hu/1ut6MEDd
         3gv6kM0KUc/1Q4fG6RP0rtUk6YWdLeJgHxFK1Ldx2zD1Rdf8grjWqYr9XB4ZapYB0knE
         8fPGYCxE/2pRSn6cR5+AsLS341gNth4gT+x37DOVN6dzj+Vz2JwG8r4gN3aguFNwJStZ
         gegBOxj2W+uM56aixIyI9XSyRHn/EI4SX5KtsAEuCUAawejiIfrgr+URQq+PzNwrao5s
         J33Q==
X-Forwarded-Encrypted: i=1; AL+hErFP948E3xiRdrln82Utt5Vtz8GRs6dSbohElUfF/F4XH4VdCikCH3qKkF3CdN54Bw4rRNGEj8fUI1gf6g==@lists.linux.dev
X-Gm-Message-State: APuU4Z/8WbEqMYvt/eEq5T5PPfDvmxawIKjWwreCSNF0as1OQzPd5lxQ
	Pduq9LqJ4BCKpP2aIswJ4RAP01p75O/YKMfj83uDfhKDBTpLb6JHvn3UuSU1CBsgne/c9zhfhcF
	GIYXvp9lYUQ==
X-Received: from dyaw26-n1.prod.google.com ([2002:a05:693c:415a:10b0:359:a8c8:38e2])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:cf84:b0:386:ebc5:3dfe
 with SMTP id 5a478bee46e88-386ebc53ea7mr12209233eec.22.1796079237788; Mon, 30
 Nov 2026 14:53:57 -0800 (PST)
Date: Mon, 30 Nov 2026 14:53:40 -0800
In-Reply-To: <20261130225340.96859-1-irogers@google.com>
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261130225340.96859-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130225340.96859-4-irogers@google.com>
Subject: [PATCH 3/3] firmware_loader: Annotate mandatory fw_upload_ops with __must_init
From: Ian Rogers <irogers@google.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Rafael J . Wysocki" <rafael@kernel.org>, 
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, Luis Chamberlain <mcgrof@kernel.org>
Cc: Dave Ertman <david.m.ertman@intel.com>, Ira Weiny <iweiny@kernel.org>, 
	Leon Romanovsky <leon@kernel.org>, Kees Cook <kees@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Nathan Chancellor <nathan@kernel.org>, driver-core@lists.linux.dev, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

firmware_upload_register() requires prepare, write, poll_complete, and
cancel in struct fw_upload_ops and returns ERR_PTR(-EINVAL) if any are
omitted.

Annotate these mandatory callbacks with __must_init so missing callbacks
are caught at compile time.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 include/linux/firmware.h | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/include/linux/firmware.h b/include/linux/firmware.h
index 0fa3b027f02f..65126ca6c8d9 100644
--- a/include/linux/firmware.h
+++ b/include/linux/firmware.h
@@ -69,12 +69,13 @@ struct fw_upload {
  */
 struct fw_upload_ops {
 	enum fw_upload_err (*prepare)(struct fw_upload *fw_upload,
-				      const u8 *data, u32 size);
+				      const u8 *data, u32 size) __must_init;
 	enum fw_upload_err (*write)(struct fw_upload *fw_upload,
 				    const u8 *data, u32 offset,
-				    u32 size, u32 *written);
-	enum fw_upload_err (*poll_complete)(struct fw_upload *fw_upload);
-	void (*cancel)(struct fw_upload *fw_upload);
+				    u32 size, u32 *written) __must_init;
+	enum fw_upload_err (*poll_complete)(struct fw_upload *fw_upload)
+		__must_init;
+	void (*cancel)(struct fw_upload *fw_upload) __must_init;
 	void (*cleanup)(struct fw_upload *fw_upload);
 };
 
-- 
2.56.1.839.g22a8290db9-goog

