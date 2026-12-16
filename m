Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443589;
	b=Lp90UktRmFDaFshMCMOHulGU45r7JwVu41lU2Pm0UOD3HD+1Or3YKZPO+uAl0RJSPHkY
	 ANVaC2So3M6lRi5wu42PHqAaVAnl1vAJy2xMQzaJRYrqwE8tuugN+0TE3O8nNPgdAOkRC
	 O9c+BxyHvmBugWxxcP0Os4yON8sTKsnxk00rxLJZG7Cb6OZAOH8wtu9lAlBUmyhBSDOnE
	 SuoLrJ819qa+aThf3uJuazxJSA92CLppg3mODGUD9SovtdmtG/8SwLOq3w65Bzky2bYix
	 4TBna3DTlRP8dRFvXWGPFNnfroPA0eyyILMKLsD3fzCzExf+q+EuWjI40rYaJ8pjHOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443589;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=ZmKjf5EcYUukEPg4WxGToYJll47S6BoyUz2nFK3nCG0=;
	b=wo24+i9rd7UGyNd2MM8lGzRz9NZ8LDJhD9a9fs+4XQ3ogYY+4wEICeON/5ggOEeO4UYr
	 iFtO1h07izV+ot5Bu8zWywG0g7h9x94s8BtH3GdYksXwh4g6sA4nCKRB4fhBVD8KebgwO
	 vsGkItH6qgjQ0JJbstrhaS/ltTSlkVhkXb+YS8DccfvcL0/+NotjJxhHaxXCF9LzyF0dE
	 kjKS1ZEAT4Eq5FpbLdutshm3e2FVhA4hNv9Mz586j9m5gt4rVHqVnQgGWYdMRdCTy0wYR
	 rgRkh4FIz4lwsi0egAS7GQQsxfWoJkQSKfv6mfHsTMJYq69V1uuJyAe4p1G2XVRSLLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yyvs346W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A67B606A32E
	for <driver-core@lists.linux.dev>; Wed, 16 Dec 2026 17:53:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yyvs346W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3CDD1F01565;
	Wed, 16 Dec 2026 17:53:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797443588;
	bh=ZmKjf5EcYUukEPg4WxGToYJll47S6BoyUz2nFK3nCG0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Yyvs346W8PgY1+E1BWNBEG/EfmCpspQLWankzUH6aD0gMfSIa/y6hRL6gwsLMPXQm
	 7AnSumH/vn1lxa3EP4Is70RDMYDCY5sXIqJR3EoV/7zvA0Tg2MPQo41LXuA+otF7Vb
	 RP9JvoDh4iCElYbBLHzDbc+manxI5dAgQwPtQ8fhkPY5gHSCdmTxfe6Zovja+4379e
	 VegGQI6cFm91YBqFMaGmhpU6Y5l4J5NGhSfuY7xTr39v4pa7bnrXs+8MIdugWGPaxn
	 Vgpg1dnPpPQXv7mppbxeAjN5tCl22FHjB0y+ogG82EwqQaUaTM6yX0/a5MtT05haF6
	 jnMVStErghQKQ==
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfauth.phl.internal (Postfix) with ESMTP id 236A6F40068;
	Wed, 16 Dec 2026 12:53:07 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Wed, 16 Dec 2026 12:53:07 -0500
X-ME-Sender: <xms:A9Aia6i1QMUp7FLHUCddLi_j4izBPWx5IeAUS3tOAOKJmOF0R3-MZA>
    <xme:A9AiawJfRtBFVNx7Ko6OOQ95LFztPY0kEgvWHG1KoAlNgvCbfxep11oc5Kdjw_wI6
    Up4qP6eM6JdUF-_4v6HbnDVpw6qBYVwLI5jbWDGlT7cmXQ9vP4wcUY>
X-ME-Received: <xmr:A9Aia5VJ24j44cuuLR1gGEt_c3rgBs5b8cQUhXRZK1Zd93ODCNnN46t6aCC5RoPImy7fN8Y4saskpiFpq4hWFFm_LRJK-X5H>
X-ME-Proxy-Cause: dmFkZTGtqT01fjrTfkqc1s82wM26hp8Tw2olYvw8zh2nwKActq4HTynlxR4Ei6mvRB6iNv
    /BTyXfceZ4TPuXD+xVwN3R2ybSrb7UY4iuRSiF8TNZRxA98jXOmqqK1JB3+J4B68VMeTso
    QvWmWn0MmrZMmFbwB+TCDwB5vYG68RZQuLV1ORgYlzkrZsxInQbRSOMFS15EPy41lcetWl
    MscekU4o+Pkd5I+p7G4PGbQuTos0n0gVQocZQA5+GVe/s8ZOYRYKtEziGnxaPpWlhK8xnL
    1L4HqfK3cc15hMycIgli6x1JYrFdYqb6tctZ3rkmvLVuUgOW3M5XDmaqAfo3Ua0ks0OWg3
    DPO43idi7tADbarkkoPXH1prKxcOjqCO5BhPKilfwBCkwWZpgs6ykrxMCY+PakFGkbXY7f
    ZYRinDIHGXwx4uQUz5SBnDsC7f2gHB5XnhjJJp/52ufqEXKSVQAxA2i7WNgcPigycJ1Ffc
    hylja+7peBlBQ3jSvaQBd0LCUhFr+g+JkswL2kgv2nixQZhxR9IMOkjLC0YZAxWRYzMIJh
    HNWZybTtYMBq7aVbGEwzTS0RzVEs2cPl1pOlbxaBo7eU/2jNepyM+RbKC25X27egdSrCMh
    Km9N11mt6mx4GpAgNosTnIV4qNanjIB6Ptk/Ypp20zqvAagGo95v8xVKfobw
X-ME-Proxy: <xmx:A9Aia60ThFIpv-ORA8_WVPo3BYk59iBr8ZcbSfZkQiV0bE2eqgUAMw>
    <xmx:A9Aia-QhiTIEqs8zGwFmwHP2iDeUtxngmAyC1vmrEMZwWwgr89xUlQ>
    <xmx:A9AiazUwwZOwp2z2eLWzjPX923fmA-H87h-URGAboEKXRxG8HY8xCQ>
    <xmx:A9Aia1OouF1yqWEwd4ui-Nf8Qqb4Ko6vqV7KAdOfYTZQE-KfXBkssg>
    <xmx:A9Aiay2lwyFjWvowAIhBGrxjsU189rr_p3oTRckALTdFh6mpI6wMr7EL>
Feedback-ID: i8dbe485b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 12:53:06 -0500 (EST)
Date: Wed, 16 Dec 2026 09:53:05 -0800
From: Boqun Feng <boqun@kernel.org>
To: Gary Guo <gary@garyguo.net>
Cc: Alice Ryhl <aliceryhl@google.com>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	=?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>, Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>, Will Deacon <will@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
	Lyude Paul <lyude@redhat.com>,
	Abdiel Janulgue <abdiel.janulgue@gmail.com>,
	Robin Murphy <robin.murphy@arm.com>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	linux-mm@kvack.org, rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
	dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v6 2/4] rust: sync: atomic: add memcpy
Message-ID: <ayLQAamnlw863AIj@tardis.local>
References: <20261113-page-volatile-io-v6-0-5603e527c919@kernel.org>
 <20261113-page-volatile-io-v6-2-5603e527c919@kernel.org>
 <CAH5fLggy1YryUuZV7pvAgLB-D0wHx8-1Zcp55mskr94c0jbFdA@mail.gmail.com>
 <DNMCBAWWHVWU.Z4JSDSN3W8TP@garyguo.net>
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <DNMCBAWWHVWU.Z4JSDSN3W8TP@garyguo.net>

On Wed, Dec 16, 2026 at 05:40:52PM +0000, Gary Guo wrote:
> On Mon Dec 14, 2026 at 4:49 PM GMT, Alice Ryhl wrote:
> > On Fri, Nov 13, 2026 at 2:15 PM Andreas Hindborg <a.hindborg@kernel.org> wrote:
> >>
> >> Add a helper to copy `len` bytes from `src` to `dst` using byte-wise atomic
> >> memory operations. This is the concurrent-safe counterpart of
> >> `core::ptr::copy_nonoverlapping()` (the equivalent of standard C's
> >> `memcpy()`). Because of the atomicity at byte level, when the copy races
> >> with another concurrent atomic access (or when a normal read races with an
> >> atomic read), or with an external access (from DMA or userspace), the
> >> behavior of this function is defined: the memory is copied at (at least)
> >> byte granularity.
> >>
> >> The helper is the building block for higher-level copy operations that need
> >> to remain defined under racing accesses, such as the `SysMem` I/O backend,
> >> which copies to and from memory that may be shared with hardware or user
> >> space.
> >>
> >> The implementation forwards to the kernel's `memcpy()`, which is
> >> implemented in a way that byte-wise atomic memory load/store instructions
> >> are used.
> >>
> >> Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
> >> ---
> >>  rust/kernel/sync/atomic.rs | 36 ++++++++++++++++++++++++++++++++++++
> >>  1 file changed, 36 insertions(+)
> >>
> >> diff --git a/rust/kernel/sync/atomic.rs b/rust/kernel/sync/atomic.rs
> >> index 6d27898add42..d25627fa6557 100644
> >> --- a/rust/kernel/sync/atomic.rs
> >> +++ b/rust/kernel/sync/atomic.rs
> >> @@ -848,3 +848,39 @@ pub unsafe fn cmpxchg<T: AtomicType, Ordering: ordering::Ordering>(
> >>      // per LKMM.
> >>      unsafe { Atomic::from_ptr(ptr) }.cmpxchg(old, new, o)
> >>  }
> >> +
> >> +/// Copy `len` bytes from `src` to `dst` using byte-wise atomic operations.
> >> +///
> >> +/// This is the concurrent-safe counterpart of `core::ptr::copy_nonoverlapping()` (the equivalent
> >> +/// of standard C's `memcpy()`). Because of the atomicity at byte level, when racing with another
> >> +/// concurrent atomic access (or when a normal read races with an atomic read), or with an external
> >> +/// access (from DMA or userspace), the behavior of this function is defined: the memory is copied
> >> +/// at (at least) byte granularity.
> >> +///
> >> +/// Implementation note: this is currently implemented by the kernel's `memcpy()`, which is
> >> +/// implemented in a way such that byte-wise atomic memory load/store instructions are used.
> >> +///
> >> +/// # Safety
> >> +///
> >> +/// Callers must ensure that:
> >> +///
> >> +/// - `src` is valid for atomic reads for `len` bytes for the duration of the call.
> >> +/// - `dst` is valid for atomic writes for `len` bytes for the duration of the call.
> >> +/// - The memory regions `src .. src + len` and `dst .. dst + len` do not overlap.
> >> +#[inline]
> >> +pub unsafe fn memcpy(src: *const u8, dst: *mut u8, len: usize) {
> >> +    // SAFETY: By the safety requirements of this function, the following operation will not:
> >> +    //  - Trap.
> >> +    //  - Invalidate any reference invariants.
> >> +    //  - Race with any operation by the Rust AM, as `bindings::memcpy` is a byte-wise atomic
> >> +    //    operation and all operations by the Rust AM to the involved memory areas use byte-wise
> >> +    //    atomic semantics.
> >> +    //  - Copy between overlapping regions, which `memcpy()` does not support.
> >> +    unsafe {
> >> +        bindings::memcpy(
> >> +            dst.cast::<kernel::ffi::c_void>(),
> >> +            src.cast::<kernel::ffi::c_void>(),
> >> +            len,
> >> +        )
> >> +    };
> >
> > It was previously believed that bindings::memcpy is not treated
> > specially by LLVM, but it looks like that isn't the case (or if it
> > used to be, I don't think it is anymore). Should we ask Rust about
> > using the unstable volatile memcpy intrinsic instead?
> 
> I used to believe that this doesn't affect Rust, as Clang is involved in
> lowering `memcpy` into `llvm.memcpy` intrinsics, and Rust just turns
> `bindings::memcpy` into a `memcpy` itself (where copy_nonoverlapping would
> generate llvm.memcpy).
> 
> However, it turns out that the SimplifyLibCalls pass can also make that
> transformation, so clang is not the only thing making that transformation.
> https://github.com/llvm/llvm-project/blob/main/llvm/lib/Transforms/Utils/SimplifyLibCalls.cpp
> 
> So if we don't have volatile memcpy intrinsic, the best way is to ensure that
> all platforms have `_memcpy` and we call that instead.
> 

Do you have an example that shows `bindings::memcpy()` would be compiled
to an intrinsic instead of a call to the our C function? Or there may be
some discussion about it?

Regards,
Boqun

> Best,
> Gary
