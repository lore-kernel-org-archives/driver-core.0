Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796377362;
	b=XuFC67MGl6ZSuWvW11w4NJORpB2JRzt99mo7IUSR61sECY5Apu1qe5yWCY2HiEewlD72
	 zug9adR8C9CDT3j1H/4LQOPTaRF1JnYSLh53H9eX5Z/vaEC8Hy1XiYJMNaKixqdhR3i17
	 yvrVP4+NChG/lLNDAoaNW4uW94KgeOvN6QLyPXBoNgjIuHQoqoad4rzp+d3RMxRfTrpcw
	 FqFp5GHL0txRbpPhk4zUVo4AjOWUU5ElofbwaRArnq2Q0Q8JkuNTQBLBw5I/HnKmB08em
	 MhGQs1pNgNJAMT8NKk3etAQGnSE+M1EmclRk99Aa/ONLlXb+fynnHnVCvnJgMve6ytA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796377362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=m9eWW33gUqn9seUvts83w/BAVeuwMTEN0IqkIc6ke/Y=;
	b=qwzv5CDhFLAiU5AXZK9at4aHrWknHNnXHuCmTP13go4kcAqIxR9EDMj3K0ESibuQE9o4
	 CtNOvD5JjFG+H8r5qnO1Bj/pRZ/nBOr6HTc17IObS3VHZsVNJcObpXx2sax2EAB10YdCe
	 A6qrc0fzM6CPufzjIB60paCKWlNA8jGCvpu4fHhsUYgDmXZi3TTPb0QOmMycYfUuDtJCz
	 icCwc70ao6IW5+NBBbBPrNMWuP+UaEZJITe/IyKUkFvTX+GbozrHCdYZ7UIEDGD2J5MLP
	 i1tIi/9Iqk1HJBluh4OmXXfFF/WhZzDtkDTR0Ylu5KhYDe7f3X/UoeoOOCPNDQd5uXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=dmeW6rqP;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB297606A333
	for <driver-core@lists.linux.dev>; Fri,  4 Dec 2026 09:42:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB297606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=dmeW6rqP
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so4526795e9.3
        for <driver-core@lists.linux.dev>; Fri, 04 Dec 2026 01:42:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1796377360; x=1796982160; darn=lists.linux.dev;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=m9eWW33gUqn9seUvts83w/BAVeuwMTEN0IqkIc6ke/Y=;
        b=dmeW6rqPYX88nhMJNrvFY1LWMk8zgr3BiaKGuwH5QV1b4sipNpcmuX7VNtYfilgVyL
         NHxl71necq5RrsmnZzKNq8F9B8O5pHzaI892XzRjmAMJKmlqH9OrrJ/bcBB8CMpQ0Ja6
         Ob7FNBmTS1lE+tAoDhVokftWBFdncuKoNCqmJx+h3KdOxyLGNOKoof7cQzWdG7t/5il7
         s35cN8Z/UeMvuvXf4Xq4VXenjrW0kME8BH+/UoVDB3DJay3mMR/Jf4YoY2WED5vQFqKX
         MsF/GybJtvFn6kZh2XarIGh+pMU8y1gjEwh7nPQU2pQNIgZBVjGHCwQsC79sRLRRoPcH
         upmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796377360; x=1796982160;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m9eWW33gUqn9seUvts83w/BAVeuwMTEN0IqkIc6ke/Y=;
        b=mq4mpp8MM0XQxpe4ONoeXcBV5f4PqVe8ebSR6VtS5CB5OtPjxF49G4MqxfoWSsTuwY
         4Z1TvOC7iZPhEXH99I4iqpnpxCXer5nvYKWI0Z0wmzKUc0RQb0pgr42z6kKQHsO+sQMe
         KXPciaik8CZLv5oHNNgW/TGGEvMwXRAq3a/sitin34UJWN0mEC9BvkwNNEPCPHOlhc5I
         Xl/1qyVIa6xnUgqSdAOOr2zE3Tg+qIJ8cmyvrBCvF9ZOTy8wCjY0d2mn/3G54Sp+N4RW
         mSW/19mY0Mr+9iYCjYY2PNtS6FU5CQxrp21yT5NoX/bod1oPb0ziYqmVIDaFL6HHmEAg
         xl5Q==
X-Forwarded-Encrypted: i=1; AL+hErGoHnMnk5OE0Bbnu/w0c/hReZSfe49oVGrvR8sb77dD+qF9MOT5Im5hpI1vJOJ9RNJJdE8FBQbe9XAYsg==@lists.linux.dev
X-Gm-Message-State: APuU4Z+g4zQmj7owQyyn/WR2u7svkBpAGv5cDLxx0Rc6UQiVa1wqxGQ1
	1SNmz1mzKDJ1E2EZxHK0Se2FTWT9ED7CLIYfmbMI/VVmBABARMyAppW05dWmLRcJmhKxCA7BwFc
	DEkeRqjzy
X-Gm-Gg: AZFdTZfwQsueGc9C0vHIxd8ecJtcEHKGSSRrGtgeT/A6k8hZOQ6IC1VlSRoHQa/X+NY
	qyEanGTnFbqlFbWoUT2yj10pye6Lhlp2OCqwOCksAoVA4+MxPJQCwakLOry/5i1twRBRagOEvuN
	hw5xr5H+2ji5uTkqX9awCmjtWOLDnESIEjDcW2KTolym11/etTO1lLyneKkLhYHL8ljecpID14g
	qGc/Sof0eM3lzwuGu32Qa1JPAEn3fQJrVmjYqtuVDxOctIXKK/TCXGFCXRV75g9wnMmvC143drx
	8sUtnz4CJ2GZZT3xFZvVBaiPaZWKiGD+u+1777R+gvLVBdHBf41sX9I9WJ02GtpzoR36qBcCXRp
	1kFgXeSXXhTUujNjSLlpvX6uajvFWkyfiq1WBhwvRNj3olk54Xf5manp7nXwMM4CMDxRi0VcNbu
	No70ewZ9BUA3iGjTzCLXZ7xyQOtPtIrU2/VOIJmAo1vEXiiTB4inWP+qfqEnrPIP/SC9h5CUwHT
	wQM3ltJGuGEzeSQvt4PEgCHZ1om+NPui/3kMeu8rO4HSVtNr6KIQ32ZWhX3RWvnd+IIndp+7Ct5
	rGVbgYHTFgh8tPTovAFdzXBnF0xV7mJFStdw3oHlX1rk0wunQi7FFgX617rMQqcRYQ==
X-Received: by 2002:a05:600c:4595:b0:4bb:6a5a:783d with SMTP id 5b1f17b1804b1-4bbeb8e9c5emr22752955e9.18.1796377360326;
        Fri, 04 Dec 2026 01:42:40 -0800 (PST)
Received: from [10.0.0.233] (tmo-084-240.customers.d1-online.com. [80.187.84.240])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea09a089sm78648935e9.1.2026.12.04.01.42.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:42:39 -0800 (PST)
Message-ID: <af5baefa121be4291ed1ae39f3d10118da7fab70.camel@amutable.com>
Subject: Re: [PATCH] kernfs: don't take a failed id allocation for a wrap
From: Alexander Mikhalitsyn <alex@amutable.com>
To: Josef Bacik <josef@bacik.io>, Greg Kroah-Hartman
	 <gregkh@linuxfoundation.org>, Tejun Heo <tj@kernel.org>
Cc: Christian Brauner <brauner@kernel.org>, driver-core@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Fri, 04 Dec 2026 10:42:38 +0100
In-Reply-To: <20261202-b4-kernfs-id-wrap-v1-1-99d9a77c1300@bacik.io>
References: <20261202-b4-kernfs-id-wrap-v1-1-99d9a77c1300@bacik.io>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Wed, 2026-12-02 at 14:40 -0500, Josef Bacik wrote:
> After one failed id allocation every new node of that kernfs root
> gets an
> inode number above 32 bits on a 64 bit kernel, and the 32 bit stat()
> and
> getdents() fail on it with EOVERFLOW until the root goes away.
>=20
> __kernfs_new_node() stores the result of idr_alloc_cyclic() in the
> u32
> last_id_lowbits even when it is an errno. The next id is below that
> value, so id_highbits is incremented as if the low bits had wrapped.
>=20
> Reproduced with failslab on radix_tree_node while making cgroups, the
> inode number of the first cgroup made after the ENOMEM:
>=20
> =C2=A0=C2=A0=C2=A0 before: 0x1000002c0
> =C2=A0=C2=A0=C2=A0 after:=C2=A0 0x2c0
>=20
> Getting the last id once more is a wrap as well, and the stored errno
> covered for that after an ENOSPC.
>=20
> Fix by only recording ids that were allocated, and by counting an id
> equal to the last one as a wrap.
>=20
> Fixes: e23f568aa63f ("kernfs: fix ino wrap-around detection")
> Signed-off-by: Josef Bacik <josef@bacik.io>

LGTM

Please, feel free to add:

Reviewed-by: Alexander Mikhalitsyn <alex@amutable.com>

> ---
> =C2=A0fs/kernfs/dir.c | 8 +++++---
> =C2=A01 file changed, 5 insertions(+), 3 deletions(-)
>=20
> diff --git a/fs/kernfs/dir.c b/fs/kernfs/dir.c
> index 800af10d9511e..95563c73aed78 100644
> --- a/fs/kernfs/dir.c
> +++ b/fs/kernfs/dir.c
> @@ -671,10 +671,12 @@ static struct kernfs_node
> *__kernfs_new_node(struct kernfs_root *root,
> =C2=A0	idr_preload(GFP_KERNEL);
> =C2=A0	spin_lock(&root->kernfs_idr_lock);
> =C2=A0	ret =3D idr_alloc_cyclic(&root->ino_idr, kn, 1, 0,
> GFP_ATOMIC);
> -	if (ret >=3D 0 && ret < root->last_id_lowbits)
> -		root->id_highbits++;
> +	if (ret >=3D 0) {
> +		if (ret <=3D root->last_id_lowbits)
> +			root->id_highbits++;
> +		root->last_id_lowbits =3D ret;
> +	}
> =C2=A0	id_highbits =3D root->id_highbits;
> -	root->last_id_lowbits =3D ret;
> =C2=A0	spin_unlock(&root->kernfs_idr_lock);
> =C2=A0	idr_preload_end();
> =C2=A0	if (ret < 0)
> ---
> base-commit: b8e026b973764a52b92c0cdc1d3cf96f2abc1058
> change-id: 20261202-b4-kernfs-id-wrap-99d9a77c1300
