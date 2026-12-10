Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933966;
	b=fYpQKAlCdIjn0TIdGmxGMTpc0rYRQg2lh+Sr8mDw1cyTzc8mY87ufhV+PmrnUpF0CBPD
	 bHbPPzliiuRWBPl6D9FvaeHGxuu7Ym4jMuhVkzDbycN8zu2WOFFYvTRthBT+9ZmAM7L0N
	 6HHb5budLJJ9iAP1g1gien64VvBFXHsl5AKRvaA1cg3YBLch+QzYwtQ+mmgZzjARkDa2j
	 25mLayS7UAXBLZwjODnv6vrW5KFEM4XG2Ox7m24lQrQyn6aY/FErf25Yym8hBkp09Q960
	 GtPCLkIIzo+DxaYQ5+9o6L2E30/9uiBUjZKJQ7+CCD1kxR+DapngMzZOu3heKkrOldw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933966;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Subject:Cc:To:From:References:
	 In-Reply-To;
	bh=d6aUnoMYPrv8u7qZTAVE0s+H6Z6dpUveG6DUjWte6So=;
	b=49OztuRcs/EKmorCRkI229ToLYnRgebxssTg48IjINhxdp7q92he/uQ2xDsqd8VB+83q
	 dPcXsTl6H+AF36K022sWsWfNyuit1BaJRqobXaJsM1ZZ5WaM/jdHnRDin6O6JD6PTXlhw
	 /eARgSd5HxylBgJ2pHrAEOfrninMsXqWNfCl4sBA+9MbUtQ/+FMKp1/Zvqj3O33TVHvON
	 o5Ptw8OQYzUPoJlbX79ejCHKHfqDkL3fuPTzVTC2nUrV/RAd5ezOb+aqPBGTVXZzVx+Qj
	 Pc3YLK36Alda/OU02K0JfuMPRkkvZ1Mlj/80BkgtGN9xsrprXDaK9vwE1QRB7wblcuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N1S63GKL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82EA3606A31A;
	Thu, 10 Dec 2026 20:19:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N1S63GKL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C993D1F0092B;
	Thu, 10 Dec 2026 20:19:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796933966;
	bh=d6aUnoMYPrv8u7qZTAVE0s+H6Z6dpUveG6DUjWte6So=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=N1S63GKLWW6cH8Ei1wHePSx5WyFDwsZ7pjISuQKWpxELuqGHOxjd3dgCBSB3M5Tev
	 gXDj+G62VgR1wFdylRwi9GzbPy8cSM6TMqb3V9v+X51bEOJ/tTFkaLOSxiC3IXrjDZ
	 EzNFNBCw3wydnK3wiBZ0FzxPxVlV0LrM5Z91VgpLnQomxx6Ehtbq/QVmnk7mI3TmdC
	 wUrnFpmX9g334SNEHJJ6ZtVNw5Z9MymewVEyb6jKuMsPEyfxlKwtt5AQQxdAbfGdnh
	 8IfI+rXSN4FkfOjXY0bw/TTCGf4ppM3mkBNfhqv25hlc3kElwSZ1trzXvbOv573Uni
	 xWGKZz9/76lpw==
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
Date: Thu, 10 Dec 2026 21:19:23 +0100
Message-Id: <DNHBXEO7M6J7.11BNS312DSFNS@kernel.org>
Subject: Re: [PATCH] driver core: Don't advance the trigger count on
 deferred probe retries
Cc: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Rafael J . Wysocki"
 <rafael@kernel.org>, <driver-core@lists.linux.dev>,
 <linux-kernel@vger.kernel.org>, "Johan Hovold" <johan@kernel.org>, "Peter
 Ujfalusi" <peter.ujfalusi@ti.com>
To: "Wenwen Fu" <wenwfu@qti.qualcomm.com>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261210093729.4052540-1-wenwfu@qti.qualcomm.com>
In-Reply-To: <20261210093729.4052540-1-wenwfu@qti.qualcomm.com>

On Thu Dec 10, 2026 at 10:37 AM CET, Wenwen Fu wrote:
> A user-space harness built from the unmodified driver_probe_device() and
> driver_deferred_probe_trigger() bodies, with two concurrently failing
> probes and no further external event, was still retrying after 128
> iterations (counter at 129) when stopped. With this patch it settles
> after 4 attempts with the counter at 1, leaving both devices on the
> pending list.
>
> Separate event notification from retry scheduling. Advance the trigger
> count only for genuine notifications, and retry a missed notification
> without incrementing it. The pending-list handling and worker
> scheduling are unchanged, so consumers still retry when a supplier
> becomes ready during probe; the harness confirms a supplier becoming
> ready during or after the consumer's probe still results in a
> successful retry.

Please remove these two paragraphs and only add a brief note on how it is f=
ixed
in imperative mood.  The "testing with a userspace harness" can go below
'---'.

> Fixes: 58b116bce136 ("drivercore: deferral race condition fix")

Cc: stable@vger.kernel.org

> Assisted-by: Codex:GPT-6

Please drop this tag, it has been removed.

> Signed-off-by: Wenwen Fu <wenwfu@qti.qualcomm.com>
