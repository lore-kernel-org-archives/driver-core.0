Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796026461;
	b=g5+pRaVxoThWmraUCQHRSsYJj8Zh8UctzxPhROvmzu2vcxRWTDYhqb5mOSctwyI19cum
	 BGlB1FoExeqgscvreIfWav11B5blnwagv0LhxFLJkcTKQLCuGfPONF099Spbb5Le0yjEe
	 r6/wWL5r+2N1N+YnHD18FoSkyZoPnetIANJp3m00aQ1DM2EidqdNDB4U+4jbMUWdfqwAn
	 l/Ia/fFpUckDBi0/tTs6fSDssvVf19QmhYl/UCjD24c66O6mVqNVfoO0UD0MqisUyGvY/
	 CvpXu+5hERltHLoRXWfefMbPFI63Swd6xSw6MN0PYv2T4DoUspzZIuQnaPZ0doFWpyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EqubnblqKH4vxnVwnYm2rRYVXauPbMNfUXD7kaW6WCM=;
	b=ZZ/rC4M8XByuaTOZzFUD7VjUHWXhisCIkpEKjSxNSZBVo4jEl7Om3hv2guvOKelIlT31
	 Zm5TuIkfnogM3910ATXx2OnzFMzYWX9J0uae2bJdv4HSP7gp11+ur/3wr9Aln+vz0I20p
	 1DclzgcW7K6KSkN6e2gG/ISZuwuevIYCBjeZ6+0uMMcgrTWkTfQl/Z0Ti4ZI66EsvOIWb
	 rln6zt/iA0te2QL8p1iSKGLP1JSToxftqBBKDAguyR5g24a9Aspwmaox9UQu3GLyAn/gn
	 /M64q1Ii1BSMW59904ot0UNlV4uhKW7sTw77SENHByvUQ0xA/aAxX3n6Ym0MmBGFoTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VPouOcpf;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC1C1606A320
	for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 08:14:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC1C1606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VPouOcpf
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-93f20c3aaa5so849833585a.2
        for <driver-core@lists.linux.dev>; Mon, 30 Nov 2026 00:14:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796026459; x=1796631259; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EqubnblqKH4vxnVwnYm2rRYVXauPbMNfUXD7kaW6WCM=;
        b=VPouOcpfbxXU4icaU/F7F6gn4NsTksaZXG3agosujlZV03YyFIQJTyeY3CPa/cJeMi
         3a0jM8cbT+ThOY1pljfWOf261RfSwpP5hIHMRW+OZlSczMt46LHasVZLx9qrKdbld5i1
         vrigt5imBQpL3v3rE4YKQ1rTQ7iewE23PSuoGycE03b97nYbaI3tN94MEZcdMJU7wIVM
         H1kj4boMfAqguEPn8o6oUuTONVFV9rxH4b+Z0/yq8eJvX2HepK9mSqRZ2KDPdgsQwx46
         HGz5PsPNl7mrj6ZXyKNDV4GP+R82Mu19cNgqdry5oybiUXm7MOh3e0nWPhn+4oPgWhVE
         TgEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796026459; x=1796631259;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EqubnblqKH4vxnVwnYm2rRYVXauPbMNfUXD7kaW6WCM=;
        b=bfERckVRywlD27Yv9SFCpxrVMImtdJjd/DDyVEnV3Nfn/FyxVFjHIK2RArMPUBXBlV
         sQ5xom51DdOwsU3N5nrlJDuuAY9fmxyz5HCRTLFuy5f+TVBiCkSBb9zKT2lkx/MPUNGN
         u//JE7XyikoE68LbKBFoR06LiSfh4HVNDCmTI3Jyf6DEFzXe8OORtwgxuBchEhh/L8oj
         sghENqjsLjFzRKzixJMwcL/MS4F+Ljvf2dtBlj1mNzfIQ7djfhEdWwHqNY97r+CiG/nU
         GleDfJH4hbJM5O8C8R/sshco24KY3btOJw5iMgZuejb20NbCrxFYxKA2ubwfG0OsFDQh
         /UDA==
X-Forwarded-Encrypted: i=1; AL+hErEI1s+absxUcLiqieH/Bpfu/a1Zg4jDFA8GKtG7bbgNGOOs8oO716EWm66i6vqUb1jxKXdhCMxJlg+Jtg==@lists.linux.dev
X-Gm-Message-State: APuU4Z8K8hjaA7uQEzBgcVaWqqAEiDeytp7C+Y9RFAmOnV+hVPtYn5wJ
	squ8a3k8CIX+mXhAqZAmeYED48RFk9jTTjaIhQ4mvVNfZid6ALaRWz2e
X-Gm-Gg: AZFdTZfBjU+z5SD6alvvAWRnVjtUWyPGB9lefjMhXlA+Yy/jsjhXgTReMnNcXYCqEhS
	F0l1+O7Tllg7YZ36VdfPeAZpDt9ArEUg1OQ1ZvNQhZRFljCbfhc5kBqXzpe7e8rpmi01ToseMJ2
	i3+X0Kfq8fmM9syaOq9d/JaK4K+6zdxQ7v32VwSAHzMUmqQBikdYlXn2gqyUoFbUKrMiUh+i+Fr
	AmdV3NYJcF68pDRm+yftAN22pCn5XdQAfGFLsfEo2wzZOUS3i0kIsm3rVBBKfnsbdqmMlCy4sIX
	4fOjVIjvNEqn21FhOLxRRD+G6V660pPxsKd/6hlnay3zhl4C0EVcfJA3a+nA/m5pNgR77l3jkrb
	no6l0dMyTapLLpA9gLKugpWin1wLWQkHzWqCOJoih+hecaGOJKEn5mSLE5jKkh20BG8bK1o4Jut
	J/MzIQmxT5CPJKIp8cX0H5PzzftkeYW1anpIc8QbbJ8YVMfkuTNhFLw2FiHpSu9iPwQhInFV54K
	eqspWGE0xrf7tP+FWOk/HuYmUpwDCyC2uR3pPO3Al9BxO48+/OkjtQ9NZo4lXDIKIPmjGK2UEqa
	IPl7YsjsLIH48JVtJoPggcE7ECZqiL7Ka1C1DXSWK5TZ82MAh9H4KzCBvHiZ487AHnIEqjjo9sK
	IdTAHrx5rlgSP67bWJcMtItVwDx6TYU723UuMXQQ+NikTlNWTEc8YCwJ//JqlG5iJY+Y=
X-Received: by 2002:a05:620a:4446:b0:949:6574:f367 with SMTP id af79cd13be357-949bac8c5a9mr5875759985a.80.1796026458787;
        Mon, 30 Nov 2026 00:14:18 -0800 (PST)
Received: from ArchDesktop.local (w-md-584f3aa9d2-143172-1.tingfiber.com. [64.98.249.166])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb424fa6sm2457456485a.40.2026.11.30.00.14.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:14:18 -0800 (PST)
From: Boming Kong <michaelkongboming@gmail.com>
To: rust-for-linux@vger.kernel.org
Cc: Boming Kong <michaelkongboming@gmail.com>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Yury Norov <yury.norov@gmail.com>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	driver-core@lists.linux.dev
Subject: [RFC PATCH 0/2] rust: Add compile-time overlap checking for bitfield! and register!
Date: Mon, 30 Nov 2026 03:13:56 -0500
Message-ID: <20261130081359.158313-1-michaelkongboming@gmail.com>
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

This RFC proposes adding optional compile-time overlap checking for
bitfield! and register! to reject overlapping fields.

Currently, register! does not check whether user-defined bitfield
overlap. Accidental overlaps may lead to unintended modification of
other fields and introduce driver bugs. For example:

register! {
    base: Region<0x1000>;
    pub CONFIG(u32) @ 0x100 {
        7:0 mode;
        11:4 index;
    }
}

Modifying either field may unintentionally affect the other, as they
share bits 7:4.

I propose adding optional overlap checking to bitfield! and enabling
it by default in register!, while keeping it disabled by default in
bitfield!. Users can explicitly enable or disable the check like:


// This code will not compile
register! {
    base: Region<0x1000>;
    pub CONFIG(u32, overlap=false) @ 0x100 {
        7:0 mode;
        11:4 index;
    }
}

The validation would reuse the existing field masks and be performed
entirely at compile time, introducing no runtime overhead.

Although some hardware registers intentionally provide multiple
interpretations of the same register, these could be represented
using register aliases. Mixing different interpretations within a
single register definition may make the code more error-prone.

Do you think this is a useful feature to add?

Prior discussion:
Overlapping fields were previously discussed and confirmed to be an
intentional feature [1]. This proposal preserves that functionality
while allowing accidental overlaps to be detected if user request for
overlapping check.

[1] https://lkml.iu.edu/hypermail/linux/kernel/2510.0/05029.html


Boming Kong (2):
  added optional overlap argument for bitfield!
  implemented overlap flag inside register!

 rust/kernel/bitfield.rs    | 26 +++++++++++++++++++++++---
 rust/macros/io/register.rs | 24 +++++++++++++++++-------
 2 files changed, 40 insertions(+), 10 deletions(-)

-- 
2.56.1

