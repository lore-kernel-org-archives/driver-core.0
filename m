Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913516;
	b=nBWxqfU6DvSUT7Z/8vueFGyn8JAre42h66BTQnk3eAPyJZctQrXQMIWULfcOGC0D5/MI
	 apxS4L1KjlVnGEFXId5/o5oe2eADYGis69xNXEwQEHg6Mlx6QqLmFsqPNL+G9MR+i0Ue8
	 Fvz6QzskxpxiwMDeqHH59n8ctDhGNHmKOL/hQX5+4bX+G+MfR0AeH88FdiddiQlxQg56z
	 FMli9sEqd87Q9Rs7ZaMY89yDcPoMR0p9TtCEli8qOweMrIQBAJvlfJ8CirVpOrIz4SmOj
	 lADomZYjDuL+Iv8GMWmQ5lXhiQEVi5rz5Y7we4gf7rJFo2AInTLadZj8os4b4Z1mARg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913516;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:To:From:Subject:Cc:References:
	 In-Reply-To;
	bh=oa87dAKePkXA0UukpVy4bSxKBfVaZrj1W+2ddBAjU14=;
	b=aRiUj1C9vOzERoW9ZLJVEgH9ArNij5VuJ0GNBwO+HIttpHgYOXwXRQOyagu7qJm4ux1T
	 Vn6QVtoclGPoHqtC4U9NjB/eLYsevM/T2FzRSvgPin460d+NYPc2Y0JmBIodw4N/3H8JB
	 oNZ3uA39ok8ZDSxqKBkLeh6BnlWRKAHAHoKKALdT0hIn+3KCzYSby/uvLyMBaBCEB5VVg
	 bXptl6mSNzjiXnMAwxrldoJKrAB3wA3ysOcECVuC7ERMbY+hqG49JLeGpRK0aDecmsRUn
	 KBICdF94QAjebK/T6gde5aHekimVWQukFeX7tsGfMG8u+WGgaewTnsbb9G6KaeraNKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X46lI9Uv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82D0F606A32E
	for <driver-core@lists.linux.dev>; Thu, 10 Dec 2026 14:38:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X46lI9Uv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F30C01F0092B;
	Thu, 10 Dec 2026 14:38:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796913516;
	bh=oa87dAKePkXA0UukpVy4bSxKBfVaZrj1W+2ddBAjU14=;
	h=Date:To:From:Subject:Cc:References:In-Reply-To;
	b=X46lI9UvWH8N8bAAv/upPvwVIDfGQkoNVmVIvpGJ7KEy8MAFgr7wbykwHcOcHi7MO
	 vS+aqLxwB0jU9JzN5PKM7KbrkAgO0baUYh1I4KPDPJah9pmdHvM9Padx6YTwZPqRpc
	 euUNQA4GCqWFSJ80Vu8v++vCuWJfvcG0SpSEiPoT37JciiKXlE3zsqzbWW1FQPxu5x
	 r3qxwv6x9uC40qsai1iMwvgUylbzmcCQMdG/r6PSSjl0MXma9mH+d+WoYjxrZ5GD9o
	 b6QzDaeRhUkfGCvNAt5knvXnt9CIYctEPpYmjhxWG3dAoh3PXLrlErgaEQfFl7kuo1
	 0sRXMvk5NEXYw==
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 15:38:33 +0100
Message-Id: <DNH4OG3IJSCS.3A2ER55A8ROGG@kernel.org>
To: "Andy Shevchenko" <andriy.shevchenko@linux.intel.com>
From: "Danilo Krummrich" <dakr@kernel.org>
Subject: Re: [PATCH] devres: honor __GFP_ZERO in devm_krealloc()
Cc: "Bartosz Golaszewski" <bartosz.golaszewski@oss.qualcomm.com>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>, "Rafael J. Wysocki"
 <rafael@kernel.org>, "Johan Hovold" <johan@kernel.org>, "Bartosz
 Golaszewski" <brgl@kernel.org>, <driver-core@lists.linux.dev>
References: <20261209-devm-krealloc-gfp-zero-v1-1-f5cf568ac93d@oss.qualcomm.com> <DNGN8E08CQGE.1CA6MRPRCFDCI@kernel.org> <axqrzU2Tx673dN1Q@ashevche-desk.local>
In-Reply-To: <axqrzU2Tx673dN1Q@ashevche-desk.local>

On Thu Dec 10, 2026 at 2:40 PM CET, Andy Shevchenko wrote:
> On Thu, Dec 10, 2026 at 01:58:16AM +0100, Danilo Krummrich wrote:
>> On Wed Dec 9, 2026 at 4:51 PM CET, Bartosz Golaszewski wrote:
>
> ...
>
>> There have been quite some follow-up fixes since then messing with kasan=
 tags,
>> etc. (see __do_krealloc()), none of that is really straightforward.
>>=20
>> It's quite unfortunate that implementing devm_krealloc() on top of kreal=
loc()
>> isn't straightforward either, due to the node update that is required.
>>=20
>> There are a few options to make this work that came to my mind, but they=
 all
>> seem rather undesirable:
>>=20
>>   1. Bring back __krealloc(), which was removed in commit 1c948715a159 (=
"mm:
>>      remove __krealloc"), which leaves freeing the old allocation (if an=
y) to
>>      the user.
>>=20
>>      It was removed because the last user went away, but I personally fi=
nd it
>>      rather abusable.
>
> But __do_krealloc() doesn't free memory. The user(s) of it does.

Yes, this is exactly what we want: devm_krealloc() would use __krealloc(), =
and,
if necessary, replace the node and then free the old allocation.

>>   3. Always reallocate, even when shrinking, with the obvious downside.
>
> This makes sense only if we pass the page size boundary (or rather switch=
ing
> slabs) either direction. Otherwise there is nothing to do except optional=
 zeroing.

There is also the KASAN bookkeeping. Even when the allocation stays in the =
same
bucket, accessing memory beyond the new requested size is an out-of-bounds =
bug.

krealloc() updates the KASAN bounds in that case, whereas devm_krealloc() d=
oes
not.

Being able to use krealloc() (or __krealloc()) to implement devm_krealloc()=
 is
therefore desirable.
