Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796525323;
	b=ug2K8G4CG0wRa7FcD1J2mIv5/2HKrJ5xBCv4TRX9oGfsP8FqvhGuMYhht4yz/PPIAXZ+
	 kjErIGfEG1HSqvwBD4arlEsfQH+8qznzPhtanrIfkd5bHAo5Q31s6UdT7wzbo9WHBxN8C
	 Jm9EMzsWRxL73nNbACjwpUwwtP4uOG2c1980c3XdE/v5bpupgbl8mew7m6vYnWTw3kCGq
	 T9baELrUVwvfeYalvbCwQD+9BH9tDY/VwYAVxcIKUe0uicGs+6dZv35mvBYVhr8GiS/jm
	 vN2wrwHJlFDhuaGOt0BNWbKmbwtMFUW2Cwa0aWGQHv1wvz4+S6dkpRM3lhLT6B2zPuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796525323;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=f2bQIS3QukFugw5jyRb81MoYHGwOtAbxqilKTx6ZK9s=;
	b=5VjUzYlKTWbz/T9bb8p5WdyqV50YKpSk95x/6kM/26LO/EH9Mk36U6dh6CnWUS7TFbUx
	 2Z27l9+nLTj+9Fl811K4wCUPM9qr2PmZyMt3lPsN4OJd0eybFdpoeeRnzWpP2QX4GgUQp
	 oSdvr5oviy9c4rFL+apPIg2GCvZw3VxQK5YxIKAAA8qmSZ/FKiEicO1CKG9Pk5wQqvaaP
	 NqT5a/ip4IhVHu3IvM7+u9GSpAUvfrxqezgOp0NO4CwOSq6bTE5U39IKI1jNlQzcFnm7W
	 YWMadnfKwwS5MFjdYAq3yiYI//iqIzreOvGXPdQsnoH8uWwdFZZWyOvgNTwJrcvX+oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ehny5JgL;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A773606A321
	for <driver-core@lists.linux.dev>; Sun,  6 Dec 2026 02:48:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A773606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ehny5JgL
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cdac6d19ddaso932663a12.2
        for <driver-core@lists.linux.dev>; Sat, 05 Dec 2026 18:48:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796525323; x=1797130123; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=f2bQIS3QukFugw5jyRb81MoYHGwOtAbxqilKTx6ZK9s=;
        b=ehny5JgL6no417hGYUEwaUOOetQqx2R7OrhGDKH/xOAbFZutABtAxpJ1U1xr/n36aQ
         WNaJBtlU82ek0NixRSTdU8FxKqFEhl7exzLMcAY2EyNANY4fTaVKohm5oe5ZXelDC42r
         agxrEKtJSAMNfrrgArkP60qRq2oM76oWHMbk37iu9CjjKshx9wvm0eoRBq3PpA8dw2bk
         p+wKAlagTZZpmFsRbJa2GPwdIahKE68rrnJWd5pEgAowKLiJ5CymS8wKGJD3WW/LcfWS
         I87BKAaMVsj+0s+jbrsEutRBIf0uQ63jNNTbFhlp3EoHiVqRIa4xGhsyN626p7KXQPEy
         SpHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796525323; x=1797130123;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f2bQIS3QukFugw5jyRb81MoYHGwOtAbxqilKTx6ZK9s=;
        b=uce3AOvqEaPp3kvi14iFJW5HOkivdgIJ4OsFLV6/m/apM4wBayyLrsI5Ic9oTwmMA/
         lzX7OlRQWz6U8Yo1x+ZcBvGGSrRrz+6u9DkhiBb8OgoNR+kkZiWPiGua9jblDDVhSCw2
         SAjzU9ei8pSRPyy2JuuVJ6NllfqjaxjcukJb25qTbigBW/Wi6Bp33O+k7ZeI9E3pZLXK
         YNMDskJSqN9GLv9e2D6VZW8o3jKEBe0BykQto8DrvD7b8YF5hj+JRogl6kboqQeLL61q
         fdB2SQNaTPzSGzr9jR4pnEiBerB/YbQnzvFBaKLwbVnY2tCkLhfij6d2d52t/oyveul1
         9Pvw==
X-Forwarded-Encrypted: i=1; AL+hErFEva+KuD/rqyv5QIh8/u8ye+63o1e6AEt7AQH4dCGPfzJhcjoUJFyesaOFuIdNeYlatg56ihWwnlIXlQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z+frGs+7Jiq1CGm9kf9o3+uk+J+cGApUBRfG5HCwBrDW7rH06pm
	6Paws5WgSqCxryY7SHpyrR1YZ3Zdz9jtaG/QBjSy4KAUMOAL7uMY/cF0
X-Gm-Gg: AZFdTZcJrIb/BviZH2Q6CoIe5gi6Z8nUZRsAZ1EXUBVsOv7xaOKrtIxH3vDeYBPIOK8
	jF584O4SJ0bgmxQnqS4JOxiCM44luaOhX8sawysKy150BCzhUFnLdX3cPDTQIFT0o9K522UfxkS
	b/9w+F21xC5q7BBEmZZuhaDnEsjTEMFxjKgeiypBI4W4BdZDJ66Q5lBnDx3BObb+ZWRpf10gcwY
	1iExkH0Nhmkuqt1zjUvIylodtEogJ3pZYUopZA/jBq8KezjVmbwE/IodMktJAL6yTnMD8LyrfpR
	nQ+e4YQI/D6scejA/ZztQc2DlKHDrl4zNrjxmeHrdYl7RXXhV4YpnxeyhfjchTB7/WzK+zXv13d
	VvLYuWPBijpusAOfE0AVcl8Vqifr0cWiKNA0bX92+mErU9gtPZT0x50BJUJg5ddNlyU3fHtg/Zt
	fWlsZTUKcDnHxR5FklRXfSI14wa3Tau4ubkRp7Mzvcj2aknxqClrfz5WgvD/CRlmeNLHQDduJHO
	j5+qoZnhNb6yVlRHgG0Sf8qZM/p9p5BPwsQmltw3zaXYFsQ7kGPVhE3ZNrnnLCJHK7pxI/+BBOs
	vyTzVHVWhr2GW7bUk8Xt0wQSUbyIgifvqWWhu8+VHyk6tNAppLHjDvlbDc+NcU/4CIorAeRpt1h
	MBg==
X-Received: by 2002:a05:6a21:687:b0:3f8:87a0:9267 with SMTP id adf61e73a8af0-41562323f9amr6720550637.62.1796525322825;
        Sat, 05 Dec 2026 18:48:42 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad4:154b::21f:db])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce14ac081c7sm37523a12.29.2026.12.05.18.48.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 05 Dec 2026 18:48:41 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	rafael@kernel.org,
	Mark Brown <broonie@kernel.org>,
	Srinivas Kandagatla <srini@kernel.org>
Cc: Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	dri-devel@lists.freedesktop.org,
	driver-core@lists.linux.dev,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Zhiqi Zhang <zhiqizhangg@gmail.com>
Subject: [PATCH v3 0/2] component: fix match add failure handling
Date: Sun,  6 Dec 2026 10:48:31 +0800
Message-ID: <20261206024833.37825-1-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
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

Hi,

v2 fixed component_match_add_release() allocation failures in individual
ASoC codec helpers. Review pointed out that the underlying problem is in
the component helper: component_match_add_release() has a void interface,
so callers that pass owned data through wrappers such as
drm_of_component_match_add() cannot reliably drop it on failure. The same
error state can later be passed to component_master_add_with_match(),
which dereferences match->num.

This v3 moves the match-data cleanup and ERR_PTR handling into the
component core. The wcd938x us/euro mux cleanup that was previously
bundled with the match allocation fix is kept as a separate patch with
its own Fixes tag.

Changes since v2:
- Replace the per-codec match allocation checks with one component core
  fix.
- Split the wcd938x mux cleanup into a separate patch.
- Route wcd938x_populate_dt_data() failures through mux deselect as well.

v2: https://lore.kernel.org/r/20261204125837.81419-1-zhiqizhangg@gmail.com

Zhiqi Zhang (2):
  component: release match data on add failure
  ASoC: codecs: wcd938x: deselect mux on probe failures

 drivers/base/component.c   | 17 ++++++++++++++++-
 sound/soc/codecs/wcd938x.c | 24 +++++++++++++++++-------
 2 files changed, 33 insertions(+), 8 deletions(-)

-- 
2.54.0 (Apple Git-157)

