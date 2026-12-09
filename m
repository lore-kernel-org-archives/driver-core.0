Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804447;
	b=3gM+N8X0n/7pICbI4AGtoObSrYy+/r2PKpxpKNpKAu5NosS6uAiJd3Oq5el8Ult6rBEn
	 MBz089wflbhKUtaomtLi3mEqZTJWe1PQQFpGW2SKm/NjntR/Lw8d/ZQl3WtlwvvnpsYhl
	 X3YERlwKjCAnW3VsftbSXnGzD/q4TzgYRpLnyu2tsW+6s73g/fzBLI4im/zFhmYaZXidz
	 DlHhl/jjrq4nPRXj7axUKn5eOnKeL/zBsnEPcapcbZZn/5wQVJv0KslMtBVjkjGQKTWxL
	 qiKbia4OrDzH8guFzgSF2H1b+1biq2aFRguL1s37lsxihdxd97Bf2f+WJJVtxpQNWUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804447;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID;
	bh=IZCKp/rrTmakbgpQZTG77dbanryDis80G2Qp0ysukNc=;
	b=4w+5r7ppuofhVpIMGjjfwtpMbjy/Ep95cBOVXpKysgA43w6OVI4/S9oJ7Vkw4xeOKHNM
	 wsb/J+lykKO/2G7NVDqOx30GC8FdUMWLkWskk7IJdjdZLx+NSxeUdWJotBb0MoydmBE7i
	 ZmttKER8lgQvZzi5TZJH507Ox4OJN/AgfKIoizS++RZIMaHdqJG+TtPLt0dBds4l+SO1F
	 xF6LjQOC1NAQR7vqlcINq+30vTTYCNHQg0SuYRqvwGipxhNhnT4lWe8zsj1QrAK5z+AF0
	 eU0mqv2dI4O50DCwedsHNwpAssDTbU66FIV0gwFoXmwFCkseim+WdRuXNpXLhDF2I3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bqlxS5lZ;
	arc=none smtp.remote-ip=91.218.175.221
Received: from mta0.migadu.com (out-221.mta0.migadu.com [91.218.175.221])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 036E2606A32D
	for <driver-core@lists.linux.dev>; Wed,  9 Dec 2026 08:20:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 036E2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bqlxS5lZ
X-Envelope-To: driver-core@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=IZCKp/rrTmakbgpQZTG77dbanryDis80G2Qp0ysukNc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796804445; v=1; x=1797409245;
 b=bqlxS5lZ+9XxBjzk0is1wUPCJogtrzfWTzeBvLdMPoyN04nlD69pcZxPOJ5iTt1XE/+oWg1k
 9bwNzQ12U9SYZMJG7+DCHe0SUIr5g8DDWhrV9GHp+ViqrM7NB70I0pyOeyJm0dyZa6dnxbRVRFg
 VBYad0H2pCvATd5sTDH4BlwA=
X-Envelope-To: driver-core@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id c09baa6f60403140;
	Wed, 09 Dec 2026 08:20:38 +0000
X-Mizu-Trace-ID: c09baa6f60403140
X-Migadu-Flow: FLOW_OUT
From: Alvin Sun <alvin.sun@linux.dev>
To: Daniel Almeida <daniel.almeida@collabora.com>, Danilo Krummrich <dakr@kernel.org>
Cc: Deborah Brouwer <deborah.brouwer@collabora.com>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, Björn Roy Baron <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, Onur Özkan <work@onurozkan.dev>, Lyude Paul <lyude@redhat.com>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Rafael J. Wysocki <rafael@kernel.org>, Johan Hovold <johan@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, Ke Sun <sunke@kylinos.cn>, rust-for-linux@vger.kernel.org, dri-devel@lists.freedesktop.org, driver-core@lists.linux.dev
Subject: Re: [PATCH v7 00/10] drm/tyr: add VM and BO ioctl support
In-Reply-To: <1103933C-C9A7-48C8-8890-449313716EB5@collabora.com>
References: <20261122-tyr-ioctls-v7-0-3a2af624b992@linux.dev> <1103933C-C9A7-48C8-8890-449313716EB5@collabora.com>
Date: Wed, 09 Dec 2026 08:20:38 +0000
Message-ID: <bdcd1d986e007a67.1796804438@smtp.migadu.com>
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list

On Mon, 2026-11-23 at 19:25 -0300, Daniel Almeida wrote:
> Alvin, can we have your thoughts on this [0]?
>
> See my reply, which is directly applicable to your patchset [1].
>
> — Daniel
>
> [0] https://lore.kernel.org/rust-for-linux/084F476A-BD3F-4FAA-B47C-E875B542AA1B@collabora.com/T/#m14abaa8f4cffe0475a8ee9c1387d61c077ff7533
> [1] https://lore.kernel.org/rust-for-linux/084F476A-BD3F-4FAA-B47C-E875B542AA1B@collabora.com/
>

Hi Daniel,

I rebased the series onto drm-rust-next and it no longer builds. The DRM file
private data can't store a Vm anymore: Vm now has a second lifetime, the
MMU's resource lifetime ('iomem). It is an existential lifetime only
reachable through with_mmu(), so it can't be named in the pool's element
type.

Danilo, you said the pool "can (and should) stay in the drm::File private
data". What did you have in mind?

Best regards,
Alvin
