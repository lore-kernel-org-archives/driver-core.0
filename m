Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797266981;
	b=Ir19uIk2LkX0zxcF2RezFT3/XMDXbDUXXEepwPTtgkyQdjbqEl9PPeQwEmhTEWwEeFYl
	 jO9npX1icuxzUd73hggxR3IknV6ws/k+gzSu0Xwk82/WlstRXilPzQAI4ZkMxWuXpK9rP
	 mGmxnhNCYnORyTr6T9ftrWJX01f3mJageNXLmoXxRYB13HcGoFP0RizFh7M+2LMVK35AP
	 yvl6mB18WHWX+0bsSpcN56Pee0capqIClSMXS1PJ/fhWo9wEMQt5UCDTojXA+2oUcgeHe
	 6H2hIANQMHqepk/BbYmq3RPnc0mRevTgIxxU4IJ/6wcZpLHeiLCBZ349utMVp9ezO4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2/jaEdybKeZXN9ia28NDKA3gkxUnag58no4gByhYbx8=;
	b=TNJ7x7bo1z87x9roV74S3N23d5qy5HLJ54zs7GjpZv5vFINmRR1txTPEd+ZWgvn4wJ14
	 uSye5gLZ0gKHtPc6R1vxT2Zv/Zd3ZDS/HTHGvpg/xb9xTvLylSkPVPnhMEL0ws9SbqlSj
	 sgOCVHj0wSLh1VwRdnk/TKmQmBNI5VSMx+f3t2luUg5CHMjhfADQDz3PFD47ACQBvqpbB
	 QewvmV7bia3cVaKg0/ljlqaHwiONzsleFs9+g761Zla14FkJ447qVIdlYFoct+YVQm828
	 iAmKoZcUlKTRX+sapoq8paVmUvu2cMGgQvVdl7kk71yeaCEzN6g/VnGBvdIFRGDc5lg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Yd4pX1pm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A0A3606A6A2
	for <driver-core@lists.linux.dev>; Mon, 14 Dec 2026 16:49:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A0A3606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Yd4pX1pm
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so30683145e9.1
        for <driver-core@lists.linux.dev>; Mon, 14 Dec 2026 08:49:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797266978; cv=none;
        d=google.com; s=arc-20260327;
        b=a2hj1+zsiUr81aW7W9DJeSPVcAPm//oBtJo8FlqFA6+qmBVFl6b1zkyPGNCrrSHDMA
         UcKnPEPCYCvXswMas/oXURby9nrao4pEIoY70dYskGd+hiqqUEr0kxHPmo5RvbITZk5o
         AVCLOeFDR5ZXYEdAohokMHmUKxFB1canyH9N+yUKkdTlzPcDHCjtp/WAJgLt9oKBxqUd
         4e+l2lJbLl7uaniuu8XRLLS4XY1rmRaaZmohPCcx6Sj14PvyLs7Hmjj37j6maJFwLmBe
         mBQeHMglf0rxShefWC1EcyDjMYdPWc7QpIva2uuENW4T9yjXbu4su1jvOvYqvBK5HCio
         a7Lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2/jaEdybKeZXN9ia28NDKA3gkxUnag58no4gByhYbx8=;
        fh=+6IpkO8LmfFNfb5HMMjexxasHOzcrX0H/BrHrgKnQZI=;
        b=px32B5XSyZdJIOUiIrnH0FNQoQ91nsOnYBzFTR++We3/XdFiDOTNDnBAO5nKOYaxd0
         ppz+FncN9uaKgZk774K4JAe2r0w9oirLDnxd+uU9EATqRkfxZyi50di/oCOErqAYp2dN
         RDtuHYQxaq7qmGL1QOAH4zd9e+BdglahI56JB6XtqON50Ku2dmAt8VGB7eZyQcIud8+7
         2oRLAhjusWjIRlYVAjG3Fd+hyviaGETMJKShpKdW6VC5Inc45aGGROmkH/NhVZqnAk2t
         JjPolDwJb72otMgNgW9pz0QbxxRZrpUjFd7Acak+LItE7PnaFPy3QoClmZvXo/K1Mw3w
         YXyg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797266978; x=1797871778; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2/jaEdybKeZXN9ia28NDKA3gkxUnag58no4gByhYbx8=;
        b=Yd4pX1pmNxCIJE0wY71IdryueFEFIeSNh/L6Cg0efDvZiEUOuwZE9w9AhwDD9E3Nrf
         qJaAYvtu9o/ZF54LQd1x8tNnGZNRtaNDs5top+UZESw7jma6pzObj0oxY6iQXPhXYgIs
         jjSnVgTJUf+V4Carwbl13U9eITh2r/EBLpQ10OnsnwzqJUT/8NO5GnM18vpdfRBUyt9e
         rThaSR6ficq/YlrWwNcE01x+iTey9NVwhQ4I2vMiKHdC0zMnv+sV+dBf5VStArzTzN9K
         Awu3/VDZuiLOTLWpUYDco4yuNSj9Rx8/JMRXmTvw4RO05ACImQuYRvNfqJO78aiG0PYi
         jWsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797266978; x=1797871778;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2/jaEdybKeZXN9ia28NDKA3gkxUnag58no4gByhYbx8=;
        b=P08G/L8FUnxqtuwoA0zawHku0ah5j+p30TQ5nC/IqVtcI//Zmm9da1/DbIqhvhhUNT
         nT9hzSEJxgH+6DtbC2RbcrNkkHEXstb1UO1+K4XDcS67z+OWgURIdPp1mFyNp5pwuIvG
         N+j4YXeke83C8raMvnRA1KeehGgeGYafjHUbbD5yEtI3HAU21n4uhqUsIZ8MtMZlYF/Q
         cFy+NHyueZ/+wwHI21NDZhRUWvGNgQYy00xYaoh6aKSIfsitGrjg6wD/tmuBcE9cnxn0
         sNFAwU2TtpXkVpLx8uB7pHs2U2egsF2MxyVWPiP6JUiJnMCIYZmvO4ZYK4boWjxlUBga
         Q3NA==
X-Forwarded-Encrypted: i=1; AL+hErGIyA0pcGWTNnD33+5mG9rt6KhlrwNxQ6fvinzymKfra8qx7rBACaxUA+f2BzeBYsmwgmAitRS6G2kZRg==@lists.linux.dev
X-Gm-Message-State: APuU4Z9kSIhb2g8sZtIxXwaohH7VQHfPSfD0C0wt575QgWBlzEknjXLI
	7spdTvCfuUFwFft0KRoRALTDUwY8kxl6NpdmzPihW3mJQcFq4ElWFWpvpTd77e/R5A9rrNKKOQU
	+Rg5Ff3BvtoPaUYwDrjANc+a1kEnXYPkoYvw8ihOW
X-Gm-Gg: AZFdTZe6N/42WfqGN8Jy5I88OdN9ark0cldVQ2VR/kKZDC9jU3uoOQ6WP8zwkwdlesP
	QKcB5hvYytq//R5eC66iyYF8u1vnSktyagow3N1ZuiJFeV04xY51HDGQih7POrbRvV0O+m/BicL
	73XkP7HE+NaLHPkJefrd5cb14y7HQ3gyj4vkhgm4yzLoRjzCLAVURPMhmtJEHa2EHTdG3DvXcSH
	3hVcH1/YXLvevy6wLuzmOk2MZIIbwGjfGkG600meajh5YhKarthkrdfkrSxLx3sttzrgOQikOFy
	4JzTVsOI1h2CKhmI14pG47YBL1aKQHOOi2E5pYCH7aBy6bPDe/leMSbIqkYniSjkuMt691dNyay
	IgIlAJkop9WWJdO7vD/DPD1ckbDHZ7X+vFE8HtVm3FcfY2M3ewnWZJTb29maAihHlXnwsc7rDFy
	stowWte6CCdKCcIpmaFNwhjro3WrDYQc2K2hA=
X-Received: by 2002:a05:600c:b8d:b0:4bb:aa4f:c01d with SMTP id
 5b1f17b1804b1-4bc36816e4amr134470265e9.1.1797266977298; Mon, 14 Dec 2026
 08:49:37 -0800 (PST)
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261113-page-volatile-io-v6-0-5603e527c919@kernel.org> <20261113-page-volatile-io-v6-2-5603e527c919@kernel.org>
In-Reply-To: <20261113-page-volatile-io-v6-2-5603e527c919@kernel.org>
From: Alice Ryhl <aliceryhl@google.com>
Date: Mon, 14 Dec 2026 17:49:24 +0100
X-Gm-Features: Aa3M54ol95TRAldS8qlAEgigigf7MrLjWLegGhCKpJsgIXN6hTPxiOfzNv2xLAA
Message-ID: <CAH5fLggy1YryUuZV7pvAgLB-D0wHx8-1Zcp55mskr94c0jbFdA@mail.gmail.com>
Subject: Re: [PATCH v6 2/4] rust: sync: atomic: add memcpy
To: Andreas Hindborg <a.hindborg@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Will Deacon <will@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Mark Rutland <mark.rutland@arm.com>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Lyude Paul <lyude@redhat.com>, Abdiel Janulgue <abdiel.janulgue@gmail.com>, 
	Robin Murphy <robin.murphy@arm.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, linux-mm@kvack.org, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org, driver-core@lists.linux.dev, 
	dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 13, 2026 at 2:15=E2=80=AFPM Andreas Hindborg <a.hindborg@kernel=
.org> wrote:
>
> Add a helper to copy `len` bytes from `src` to `dst` using byte-wise atom=
ic
> memory operations. This is the concurrent-safe counterpart of
> `core::ptr::copy_nonoverlapping()` (the equivalent of standard C's
> `memcpy()`). Because of the atomicity at byte level, when the copy races
> with another concurrent atomic access (or when a normal read races with a=
n
> atomic read), or with an external access (from DMA or userspace), the
> behavior of this function is defined: the memory is copied at (at least)
> byte granularity.
>
> The helper is the building block for higher-level copy operations that ne=
ed
> to remain defined under racing accesses, such as the `SysMem` I/O backend=
,
> which copies to and from memory that may be shared with hardware or user
> space.
>
> The implementation forwards to the kernel's `memcpy()`, which is
> implemented in a way that byte-wise atomic memory load/store instructions
> are used.
>
> Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
> ---
>  rust/kernel/sync/atomic.rs | 36 ++++++++++++++++++++++++++++++++++++
>  1 file changed, 36 insertions(+)
>
> diff --git a/rust/kernel/sync/atomic.rs b/rust/kernel/sync/atomic.rs
> index 6d27898add42..d25627fa6557 100644
> --- a/rust/kernel/sync/atomic.rs
> +++ b/rust/kernel/sync/atomic.rs
> @@ -848,3 +848,39 @@ pub unsafe fn cmpxchg<T: AtomicType, Ordering: order=
ing::Ordering>(
>      // per LKMM.
>      unsafe { Atomic::from_ptr(ptr) }.cmpxchg(old, new, o)
>  }
> +
> +/// Copy `len` bytes from `src` to `dst` using byte-wise atomic operatio=
ns.
> +///
> +/// This is the concurrent-safe counterpart of `core::ptr::copy_nonoverl=
apping()` (the equivalent
> +/// of standard C's `memcpy()`). Because of the atomicity at byte level,=
 when racing with another
> +/// concurrent atomic access (or when a normal read races with an atomic=
 read), or with an external
> +/// access (from DMA or userspace), the behavior of this function is def=
ined: the memory is copied
> +/// at (at least) byte granularity.
> +///
> +/// Implementation note: this is currently implemented by the kernel's `=
memcpy()`, which is
> +/// implemented in a way such that byte-wise atomic memory load/store in=
structions are used.
> +///
> +/// # Safety
> +///
> +/// Callers must ensure that:
> +///
> +/// - `src` is valid for atomic reads for `len` bytes for the duration o=
f the call.
> +/// - `dst` is valid for atomic writes for `len` bytes for the duration =
of the call.
> +/// - The memory regions `src .. src + len` and `dst .. dst + len` do no=
t overlap.
> +#[inline]
> +pub unsafe fn memcpy(src: *const u8, dst: *mut u8, len: usize) {
> +    // SAFETY: By the safety requirements of this function, the followin=
g operation will not:
> +    //  - Trap.
> +    //  - Invalidate any reference invariants.
> +    //  - Race with any operation by the Rust AM, as `bindings::memcpy` =
is a byte-wise atomic
> +    //    operation and all operations by the Rust AM to the involved me=
mory areas use byte-wise
> +    //    atomic semantics.
> +    //  - Copy between overlapping regions, which `memcpy()` does not su=
pport.
> +    unsafe {
> +        bindings::memcpy(
> +            dst.cast::<kernel::ffi::c_void>(),
> +            src.cast::<kernel::ffi::c_void>(),
> +            len,
> +        )
> +    };

It was previously believed that bindings::memcpy is not treated
specially by LLVM, but it looks like that isn't the case (or if it
used to be, I don't think it is anymore). Should we ask Rust about
using the unstable volatile memcpy intrinsic instead?

Alice
