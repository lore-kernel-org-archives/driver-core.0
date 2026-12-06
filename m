Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796578208;
	b=Xx+Jrb0wDXtM81r1JjCdzB+L3coR2o7PvxMWXp+cmeY1IIy2jvEwL8KQ0wqCbFfx1x2q
	 gDhK6iaVdeo3tGdJ/LK7XdTWQCvuWDm50RvZslR24gcb/sqbZT32gTc6yT+tM60s6QIS+
	 BWYDOxBnnUpcK6H77jv/WYgZAMV7ZCyf3+W+s1M3cp2Aqla6lL9eQFYjGLclq9pwOOGPM
	 V5F3LcTcjsV8CChhE/npWBjV16C8vrjVWLH7z+zUyqSilVrY2qflZ7BzoYSmRBRW/gklM
	 HVmAmQVm4JFniJnnmPf3lkgAfCrVzMnc/YcB5TqiV2J8DAUHLUnmBUuhiVYxZapjNyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796578208;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:To:From:Subject:References:
	 In-Reply-To;
	bh=Doyjs/mQH7IiiUo0/o1k9/9IQfhMrqD3/bBRAMal+TY=;
	b=sRzqBwqgkTzzOjfqPvwXJnm3FIUVXF9yGSn3ct7VRqdiG9p1U+Cq0Ki2oti3+jehPEf1
	 hLq9u8t4c/83sHctH6nnAeS8K5SDAABM1oWXw1ytdaXXT1M9QYT+oxDTASJdgn7408jWN
	 d3bx9AnVUG2pjOREZmU2WJIFfdv6PzymMZpDxHEDfT1qGhhMoeFNyy68noW/BYcdplBts
	 SOXkeDxt6IoFIQ0yfovBO76p/0xd+8lOyFJqYS0CPw5KP3uihXuw7YF2m74rs4jEgNM/1
	 ubt7Ko2fA94YY1esTNNgsXXaxKivXgzzsWInvOWMrsFnmvqLlxYwrqK0Ulh/952Ym8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="IGUdUs/i";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 736A4606A321;
	Sun,  6 Dec 2026 17:30:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IGUdUs/i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F8AF1F0093B;
	Sun,  6 Dec 2026 17:30:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796578208;
	bh=Doyjs/mQH7IiiUo0/o1k9/9IQfhMrqD3/bBRAMal+TY=;
	h=Date:Cc:To:From:Subject:References:In-Reply-To;
	b=IGUdUs/iZJIhh/UBsE1u79l+6H7BQ+wKVzNFxPRH4ylQZ7uKiOFNsf3n6Ez8V+J4N
	 ugx5Y9hXCWFkhc2fSbXOTg5ebon2oXOn/Zg9Sexr4NSoORF7OJqp0SPe8vLAKEZRaU
	 +lKRC2mBLaS8bPMEhrY7aUJ0zRy3FtcyPU8TgEmFpOLGn/5EVfBdWze0Z5ewHbFHcN
	 1Jg4MDQlOfDXrfSoFuyQ/AATr3E28RmTwTLDzW1Y05rUEiWc/Dw8/ubFfsj2gxfVLs
	 neZ56DETiyWqSJ5+RSF7Bvd4llnz3E21N72VJdPfHzcEmoExxN00Fiv7olh0Dgf3Bl
	 u44gk89Kpi6WQ==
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
Date: Sun, 06 Dec 2026 18:30:04 +0100
Message-Id: <DNDTTLCZAWW6.23A3AE4VWDVI7@kernel.org>
Cc: "Alex Deucher" <alexander.deucher@amd.com>,
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>,
 <amd-gfx@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, <driver-core@lists.linux.dev>
To: "Ian Rogers" <irogers@google.com>
From: "Danilo Krummrich" <dakr@kernel.org>
Subject: Re: [PATCH 0/2] drm/amdgpu: Wait for xcp and ualink sysfs kobject
 release on teardown
References: <20261206172242.3911853-1-irogers@google.com>
In-Reply-To: <20261206172242.3911853-1-irogers@google.com>

(Cc: driver-core)

On Sun Dec 6, 2026 at 6:22 PM CET, Ian Rogers wrote:
> Routing note: Based on driver-core-next (commit 45eeed1f8094). Please
> let us know whether you prefer to Ack these for driver-core-next ahead
> of v7.5-rc1 or take them via drm-next after v7.5-rc1.

(Since there is a series of patches of this kind, picking a random one.)

Except for the checkpatch.pl patch I think this should just wait for v7.5-r=
c1,
taking all of those through driver core may create unnecessary conflicts.

Thanks,
Danilo
