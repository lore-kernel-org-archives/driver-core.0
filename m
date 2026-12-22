Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934658;
	b=PRTjsoJHn7lQa5sA8JyFK/MCaKlOlvn8HhuNHFAPnWOHatpM3D+Ip8Ajc3rcTu8uqGKR
	 Gr6cTy0wRMsg9wzPDciITDwVoDMHkpU52cn5GsxRMTLWni0Fd5ifXYF3kNio9YP3i850p
	 FJPaCDpPptzYeSCYp4A+BSXl6QUPAn+zoyPoR1bHe+ppTln+rJSDoZviQZLa4l/GwNfZf
	 E0HmQBjpqrx/4NMi0iaUwT/1EUTAX1xCK7adZE+NHZcrDvKBj6m86UyIAAU/pbovQrvLo
	 aVOUHyjRnAnElr+M/yE05X+GfEmhquDGFvaGY8QWwXUsl6N/frJkg9kTHyyhEnRyO3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934658;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=H0GfGVGFMQaJFGqEPQvWbC76ne3vf0G0cgLVeGbxOrM=;
	b=McnhZA5ADsUwA7bDm0NNUXbOp+SH/q6P+uXhT1fm1IyxyMx2BqoRDVpmFm/0ePRqPd30
	 FzBVnIjQp0gZ7JDhF78vH9cejhiTclJFEUwxysOnNXLt3SMrzcMqCNXUcziHfLUdQl9Li
	 Xlvv2bVxhbOZnOoGX+DQCoD/tYS6dSe5w7m1L4pzO8aQQifpv2Rv6nk0+fx7tXVO628Lg
	 /Nwa5oG8/hb2yWb1qHEiZUbDfZlL18rNLaDK9ro3WKlFHnsB6xcT+VAU3O4l1cAg1Cz8K
	 MkzeKtIVZzFmwTcJlEAUHhxeEzb8dBcHHxWhgShjaByqrFHpFs0dm3Pe/4uxa8WjwZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=onurozkan.dev;
	spf=pass smtp.mailfrom=onurozkan.dev;
	dkim=pass header.d=onurozkan.dev header.i=@onurozkan.dev header.a=rsa-sha256 header.s=protonmail2 header.b="SB8/3umG";
	arc=none smtp.remote-ip=79.135.106.112
Received: from mail-106112.protonmail.ch (mail-106112.protonmail.ch [79.135.106.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C04EF606A333
	for <driver-core@lists.linux.dev>; Tue, 22 Dec 2026 10:17:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C04EF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=onurozkan.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=onurozkan.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=onurozkan.dev header.i=@onurozkan.dev header.a=rsa-sha256 header.s=protonmail2 header.b=SB8/3umG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=onurozkan.dev;
	s=protonmail2; t=1797934655; x=1798193855;
	bh=H0GfGVGFMQaJFGqEPQvWbC76ne3vf0G0cgLVeGbxOrM=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=SB8/3umGB7/3cwh7Ez2SX4fIRHrEnNlc/CGiUOD0GcXkYrHRYQ5x5mrwetPOp0oJ7
	 +PNSUZ1zRwMxNBAaMxU1SoOY8hY2uRGnC0EvukkTXx4sJJ92vDN5xvifltSKJ+NB3d
	 qAhcoQAwSd+u3gOkaEYjJowODmsSn/cBoIlYtOQYyrus3llYSuvfxov7WnCc2XMd8o
	 15ixmyYzfTMYoLHVsMIMiX3SNnBvZt+jE+xGY33gL/tG5djIiw6mL3EWtIiULBep/Q
	 VAo8oDWpfnqbzRkGJclycYHnMPVdRCWjJsvv/IachJcOKFy11B8KDy0KrhfXNmUYYL
	 Sd0zebJuUgbyA==
X-Pm-Submission-Id: 4jtrfL2tGlz2SchF
From: =?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>
To: Georgios Androutsopoulos <georgeandrout13@gmail.com>
Cc: dakr@kernel.org,
	aliceryhl@google.com,
	daniel.almeida@collabora.com,
	ojeda@kernel.org,
	boqun@kernel.org,
	gary@garyguo.net,
	bjorn3_gh@protonmail.com,
	lossin@kernel.org,
	a.hindborg@kernel.org,
	tmgross@umich.edu,
	tamird@kernel.org,
	acourbot@nvidia.com,
	driver-core@lists.linux.dev,
	rust-for-linux@vger.kernel.org
Subject: Re: [PATCH] rust: io: restrict resource request flags
Date: Tue, 22 Dec 2026 13:17:24 +0300
Message-ID: <20261222101729.161665-1-work@onurozkan.dev>
X-Mailer: git-send-email 2.51.2
In-Reply-To: <20261222063310.614883-1-georgeandrout13@gmail.com>
References: <20261222063310.614883-1-georgeandrout13@gmail.com>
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
Content-Transfer-Encoding: quoted-printable

On Tue, 22 Dec 2026 01:33:10 -0500=0D
Georgios Androutsopoulos <georgeandrout13@gmail.com> wrote:=0D
=0D
> Resource::request_region() passes arbitrary resource flags to=0D
> __request_region(). This allows safe Rust code to incorrectly mark=0D
> non-RAM resources as System RAM.=0D
> =0D
> Consequently, memremap() can return an invalid direct-map address.=0D
> =0D
> Mask out flags other than IORESOURCE_MUXED and IORESOURCE_EXCLUSIVE=0D
> to prevent callers from overriding the resource type.=0D
> =0D
> Fixes: 493fc33ec252 ("rust: io: add resource abstraction")=0D
> Signed-off-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>=0D
> ---=0D
>  rust/kernel/io/resource.rs | 8 +++++++-=0D
>  1 file changed, 7 insertions(+), 1 deletion(-)=0D
> =0D
> diff --git a/rust/kernel/io/resource.rs b/rust/kernel/io/resource.rs=0D
> index 29771355cfce..78ead20bb06a 100644=0D
> --- a/rust/kernel/io/resource.rs=0D
> +++ b/rust/kernel/io/resource.rs=0D
> @@ -98,6 +98,9 @@ impl Resource {=0D
>      /// Exclusive access will be given and the region will be marked as =
busy.=0D
>      /// Further calls to [`Self::request_region`] will return [`None`] i=
f=0D
>      /// the region, or a part of it, is already in use.=0D
> +    ///=0D
> +    /// Only `IORESOURCE_MUXED` and `IORESOURCE_EXCLUSIVE` are used.=0D
> +    /// All other flags are ignored, and the resource type is inherited =
from the parent.=0D
>      pub fn request_region(=0D
>          &self,=0D
>          start: PhysAddr,=0D
> @@ -105,6 +108,9 @@ pub fn request_region(=0D
>          name: CString,=0D
>          flags: Flags,=0D
>      ) -> Option<Region> {=0D
> +        let flags =3D flags.0=0D
> +            & (bindings::IORESOURCE_MUXED | bindings::IORESOURCE_EXCLUSI=
VE) as c_ulong;=0D
=0D
Can you use Flags instead of the raw bindings here? I think you would just =
need=0D
to add Flags::IORESOURCE_EXCLUSIVE.=0D
=0D
- Onur=0D
=0D
> +=0D
>          // SAFETY:=0D
>          // - Safe as per the invariant of `Resource`.=0D
>          // - `__request_region` will store a reference to the name, but =
that is=0D
> @@ -116,7 +122,7 @@ pub fn request_region(=0D
>                  start,=0D
>                  size.into_raw(),=0D
>                  name.as_char_ptr(),=0D
> -                flags.0 as c_int,=0D
> +                flags as c_int,=0D
>              )=0D
>          };=0D
>  =0D
> -- =0D
> 2.47.3=0D
> =0D
