Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796070087;
	b=zbRcCoe+yHcCMbpo6gRBjbRcRuwBi1B6PLcW5IymknqHc/piLjZ/UeFOmyoC6JekH04J
	 2O8jCIydCWZZEewjF1EQvKAa2I52vm1eww/eJhkmbFwKZWQnkVXuO3RiuBbBmnpNls1tj
	 /mKoPH0GjrNMlqSCsDnvJCwOmh8UDZThg4hZb/mAQtAofNxuUMfH21oAeI95ap8lX3C8A
	 P/A1/FNNbYVgBjNR89wdYcH3QkuzXSRRyHy3+AOP3R6mzwtb+Nt9pRs3yRtdNnmJ/fh0T
	 0abCVFAjo40F5n6umwKuE6/VfardxYwJxf61vsK3EaudynS97RhUU2cMkP7ieeCoVqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796070087;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=Spr69L4qMF+LlMXEqVA2V3u69/BsJoRbol8t/NrI0Qs=;
	b=MXGJAcJVkjq8dgHkbb0FyBnFp6XaCwKkDXhuJIv0G5oKvwZIDYN/tv0Vu1gFGBrVVGIZ
	 9NDRa8uyLawE+1U7LlbybKPa3wUtWBqcSIiN/t/CrLoXBPB9sWEQiqNRgFT2L/c6pa1Jb
	 ibw18sfYXy6KARPSlsxbP1Ve5eyHlJ1CE27Jk/pGWhgObLSTBcXY788SjoBVBmn9XGiim
	 Q5nnmQeQxDPA4PdSyBUuzm8KKzwbEx1nI3sSxmDpPExb8bNwo1epH1CAvQntP8CIxRhHk
	 7jdJLTmYISzdCQcRwA78i+uhAHNvGHvJYs747cS6vwwy3arneLhqsdpLATjuGu4dmRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bUBvdxJM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17EE9606A32E;
	Mon, 30 Nov 2026 20:21:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bUBvdxJM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796070086;
	b=vdCS9MIMPdC3yEZiqqxs4AISCzygtcMv3k1QctFHqcTP9+Kcqox5Vu227Ev/ZKhfWe9Z
	 A184OtB23xgRrkd4GYiI1PUjA7lT4ejMus6bkjt3MifbCFyAF4dQSlnuBrVf2z1GDoZ5a
	 WOyfUk1HJ2y/45R20QytMi+oL+4aQFYWbX20zt659gthKj4p4lvGDF/fXLonWbqJBQyW7
	 g4wpDb63asNM+bcK3QJyq8HP3XYEcEfdWcNraNOSK7jNQaqCK1mg3ZQTfgtFdYtwWuRkz
	 CtJCuXVRQqKPjRqd4bdjTKbw8lCoJkGER+o8QzphOSeSYszUiE2VoCB4Yf+5IsQxAzA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796070086;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Spr69L4qMF+LlMXEqVA2V3u69/BsJoRbol8t/NrI0Qs=;
	b=X+C1oquLhSX5UrFwWgMPAX99FS7XQqPwCMCI7pLh9J3p2kIAQjGUY0gnnI/6pCzEuUdg
	 lFXvpeiumwxMn7jiatyq4QilghhXJ3FtqUmF1RYGxq4VZsL1FCtfqYLgypKZji7HLZub2
	 BX6zVwUCtp+XgykasdtH4PvTg5UzyMkyGNLftCLP+qe9um3YlHJH4p5o/JBITYKGmHFee
	 B1JrdNHqJSzDQdKseig4ejSSjtn0tC2ulz+NNgfXCwon62QLOL0Njzu81/OLTydxknp2n
	 W93XVQqgKHKzUUuem91U2DEc1Y0miDVX9p8u8hDcknUoqhTazoRtpvCpMPkP7XbOyWA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D41861F00899;
	Mon, 30 Nov 2026 20:21:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796070086;
	bh=Spr69L4qMF+LlMXEqVA2V3u69/BsJoRbol8t/NrI0Qs=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=bUBvdxJMg7l7e1d1CPeJl7qedd0Xju8SrQgf7/zWCymioGwwpbnNBdTyS+34o4hZw
	 F4QBiEjss8xZDdsFklH1qBFbncdTEoOf8afiencv/FQ5bDEletLD5P12FJyVbJKe4H
	 YhQNE3Ep+4dg0T0H7vrbkb6NXyJ/Zt2hL1fbaSomCwjFRPcu29wFo2hf8WA2fC3G61
	 eNExeiTWY9zl6sgQEFqLwWelnW12xdFDTbD0KgNVTyeWUxtBGbVNTQDkrg81UA3rcD
	 ATwhsgrI5cSjXsn77QMyr32TKTqudhQRATpobvi3AtlCLZc3La5Zle1jLa7k5eh8cg
	 iSV8ZuUxFmzXg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 65BD24E99F;
	Mon, 30 Nov 2026 20:21:21 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Subject: [PATCH 0/2] regmap: Fix bus context frees on init failure
Date: Mon, 30 Nov 2026 20:21:20 +0000
Message-Id: <20261130-regmap-devm-ctx-v1-0-cfabbeaadee8@gmail.com>
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ5AMBBA4avIrE2ikyBcRSy0HTUSP2kRibi7Y
 vkt3rsgsBcOUCcXeD4kyDJHqDQBM3SzYxQbDZRRoRRV6NlN3YqWjwnNdiJVea41GZWVJcRq9dz
 L+R2b9nfY9chmezdw3w+gWYvtcwAAAA==
X-Change-ID: 20261129-regmap-devm-ctx-2955bb2c1077
To: Mark Brown <broonie@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Johan Hovold <johan@kernel.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 linux-kernel@vger.kernel.org, driver-core@lists.linux.dev, 
 Guenter Roeck <linux@roeck-us.net>, linux-hwmon@vger.kernel.org, 
 Xu Yilun <yilun.xu@intel.com>, Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796070081; l=1029;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=7IyTG9neOYjEwSRPDRGVYcf0HkHPqpiOzqe0u9jjxeg=;
 b=U9YaBrK9EWG0KFeh2j8Ge0vHDisAER/ZhudYiauCF1NZuRZB6D11paLn6tkAqvYOCl7NG0htP
 GAUtxex5KEeA6i3YWAGZfxMdfFI9jbER64yShtOu9JI+yxDTPk07D37
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com

Since b1ef855c6260, a failing __devm_regmap_init() can free the bus
context, so spi-avmm and sch56xx free it twice. Patch 1 restores the
old behaviour. Patch 2 fixes the mmio context leak on init failure.

Tested with failslab on an Orange Pi 5 (devm mmio regmap): kmemleak
finds the mmio leak, and with patch 2 alone KASAN reports the double
free. With both patches, no reports. spi-avmm and sch56xx were not run.

Developed with Claude (Anthropic), which wrote the code and the commit
messages. I reviewed every change.

---
Arun Iyengar (2):
      regmap: Don't free the bus context when devm init fails
      regmap: mmio: Free the context if regmap init fails

 drivers/base/regmap/regmap-mmio.c | 18 ++++++++++++++----
 drivers/base/regmap/regmap.c      | 20 ++++++++++++--------
 2 files changed, 26 insertions(+), 12 deletions(-)
---
base-commit: 222b61e9c570dac6c7a786d039e4c226624b426d
change-id: 20261129-regmap-devm-ctx-2955bb2c1077

Best regards,
--  
Arun Iyengar <aiyengar1990@gmail.com>


