Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797755487;
	b=2x9g6zUZJihpRTTpTF90/nx8nvJw2YdSY5gU5GvSb78QW73VK8iqTnvla0XesCaB4GHO
	 MPQp3ehEdQe69FF7Wi6beJZyxD/PpXD3DN50TgjTZ1CSwYUKy/N61feNUDsB02mHsx+uu
	 hbfekGKSLUEvMRkQNhMrRdWgqbYRfUAGemBt0VGEZRgDJJAFgiukuj+iGRVcjxFrWlXL5
	 GCOx5Hl+fPU4ZcjiPb4ZIK5FSXjBJ4NQW3g4ZXe7SR8yy0NyxwiYRedvp0/mZc78N6abL
	 mtfBU/mNGwix+mVqjTR/0BC8ytpAfotVXwsaCDdIgc/gBA5Q2N/rD3C2ec3Pv6pWviQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797755487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UBUuVyQjNh7FPG///SuQF2NRh86jWs1VmQCouLv0qCE=;
	b=xqvFSkEiDv7GQmoA02zW+zY96Omim22GVxY/wRDt8kiRAnzPVna+GlwB+iT1+9PMb8eB
	 pEy1nxhBgdaeE08Lklu42+3KIhKac1FZy3URaf3N/sL1JH+VKAQiuENWOl7pPPsMYc+q6
	 9EXrnx5v+f2HXsH6Gv5NS6ii/OS/aolDJg7zcATy6rK9AO5PbU2mVaAMVgiyZZB9+pcs6
	 Rt6HpP714JzvTzV0F2mcS/N4tXwv915BXziz0bpgzahAhbwz88Tu1FCZOOlK4rHk8DY15
	 q81gbyDOl04yZ8DehRVQTBW9EPJcu9SDfqyBVPTwVuQ8ZK4oHkg1al2zyE1kh2cdOBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zEBGHwuL;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C8A1606A31A
	for <driver-core@lists.linux.dev>; Sun, 20 Dec 2026 08:31:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C8A1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zEBGHwuL
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38ab585c86aso182224eec.0
        for <driver-core@lists.linux.dev>; Sun, 20 Dec 2026 00:31:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797755486; x=1798360286; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UBUuVyQjNh7FPG///SuQF2NRh86jWs1VmQCouLv0qCE=;
        b=zEBGHwuLTGh94UiNnhFpfOZs2LuQSl/OidIJgnt8/p9+3dyOGHO25/lOrsk3zAztcl
         /HuenDYGyKF7vpriT2360wNB9Md06FwDZXVg/KEP+DbJuZ23KO+xMEclh9dxXojVhOe8
         VC3KS64Q6HjwVZeODoPxcBnU/yaicsYucK4UN7FBjmPh3cC3pWMXhr+rpijq+mfu6Zk2
         sw7kGbWDe7QT8mB6U+VQ4S5d85t9LyZYxvBEESzXsQqRXMiqr3UXAkTApJjQAGl8FcJh
         pMJgAzqh6f1EqOuXe/YseW3V8hfAJYCoHeHfiC7AU9sB0CWjms9fcZ0uGWc+8vohLyVP
         21QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755486; x=1798360286;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UBUuVyQjNh7FPG///SuQF2NRh86jWs1VmQCouLv0qCE=;
        b=pAS8QVfcWlXPknZmZj/BIumzOwzIWVi882S8vLpedKFJqzRSUmkZlrTkSdZXGhPXWA
         BCsSBQ1DSNqUbX3gdAcixo1OYEOoZfi31A2qv5qSluR+h0FQ6lQvS5haDZGo4YkzfKbC
         FaSQfsEuKfT2Vbc/lJY/iA18K201Y7NwuScFjawN8G4enPTDc2rQkABqt6fChZIyXEH/
         sF1ra5CMvtHQdWKgQd4rS20ewWMO726I7yMecGvjj6uLPEugBYwouFdFMqe4NIxYcnus
         RukrdUTNARRlM+3b+Gk9cmhOy58az1rMfpPkmZpt/rA1I/pSaXqfmIzKEItwJXXlw+G7
         DSSA==
X-Forwarded-Encrypted: i=1; AL+hErERXAmpM8S3IuhacOxM0SpUSinzvWSAY0oovXcChukJ5yKJVC6iojxrl+LF7Z1C0Ie1fNfyhfGgTmbrEw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGPJV5akVvxRCuOXLveM0qGhweMw3InFH63el9s1PFOzuB58M0X
	Ws1AExNBvu2dzxQVpSshPdhOV53rUggRLNfxm8VsOihYmUpCxNy34U8q
X-Gm-Gg: AZFdTZfoh3AR5yEGyaRSpz9BULw+RpZZdjJpJAKjnjmuhqMdV+0Hvs9xEFPFrtFOAx1
	ymGKu/NICtVuEMmun2CgFeKl83Y/nN2ptbvPndmf6mbcKDlaQrauXGCb0kxApXRGKuh2dBOjuAJ
	wDsotYdPP7A6RrZ78W96B5rmS5me0ck4w4U9AKRMnC2dE9oJiLK6CJROHd73o0a+ALpRteWvDyj
	aoWWT2vbTv8w4pp7qg4+LQMeRawnCdFCU3XxXBEU5oQf2wRB0BZvv1118vTq5FAdvGRPcBfBmSG
	GyJ8U6ejhKOHbqiGeHmviGQPA1E2dKWAFP2v2EeUKlGzvxLn3z3SlfJXmxmq7vw2/4EogmeY0Gm
	zp9+RKghmpo3AveFx8XMcWemumdB1aRBWrVc3SDU3LSAfNTbDEX3JYx9KYluyDK0yOVe/mInAuI
	mq0vVYs0+jhXwP/CIYQW8ldTlsXcYAB7sg7NJB/ELStTf7VqWnby1j0Q7hNJ3TfOFM71UieztBm
	iyjux39StRaakOzea71ST3e4wEG+Trrx4k+OPCDc2h9vm0omN0/8sgr1YuroHDhFhtaPAVOrmVo
	KRm2SoQVdUDO6EMawXGbWAtjgpLJfgLQdJwrRJTdxFpLSpgEUURSd5c4ZEZ17lhC
X-Received: by 2002:a05:693c:2295:b0:36f:4981:da16 with SMTP id 5a478bee46e88-38a9a392ee6mr5648837eec.25.1797755486194;
        Sun, 20 Dec 2026 00:31:26 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a338226sm13260660eec.14.2026.12.20.00.31.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:31:25 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: gregkh@linuxfoundation.org
Cc: rafael@kernel.org,
	dakr@kernel.org,
	johan@kernel.org,
	driver-core@lists.linux.dev,
	linux-usb@vger.kernel.org,
	syzbot+cea0030a649d7f1f8039@syzkaller.appspotmail.com,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: Re: [PATCH v2] driver core: bind an already claimed device even if drivers_autoprobe is 0
Date: Sun, 20 Dec 2026 08:31:13 +0000
Message-ID: <20261220083113.59062-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <2026122037-entwine-varmint-6914@gregkh>
References: <2026122037-entwine-varmint-6914@gregkh>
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

On Sun, Dec 20, 2026 at 08:05:53AM +0100, Greg KH wrote:
> So this isn't a "real" issue?  It's only manually triggered by a fake
> device and root permissions?

Yes, that is right. The crash needs root to write drivers_autoprobe while
the data interface of a CDC NCM/MBIM device is claimed but not yet
registered. syzbot gets there with an emulated device, I reproduced it the
same way, on dummy_hcd with raw-gadget, no real hardware. It is a NULL
dereference on disconnect, not something an unprivileged user or a device
can trigger on its own. The sysfs race from the sashiko review can only be
hit with a widened window, I could not hit it on stock code.

I have said so in the commit message and dropped the Cc: stable in v3. I
kept the Fixes tag, because the bug is real, but it is fine with me if you
decide this is not worth taking.

> You can agree that having random boolean values in function parameters
> is a horrible thing to do, right?

Yes, agreed. v3 replaces both with a flags argument
(DEVICE_ATTACH_ASYNC, DEVICE_ATTACH_BOUND_ONLY), so no call site has a
bare true/false any more. The v3 is in a new thread, with the test
results in the notes.

thanks,
Vineet
