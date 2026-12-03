Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325939;
	b=sqX3pZJAFh2epjgqLrdzJfQTXx44v810t8W4XEvmbqf17ZwxviboCamTdsFNgJBYsvjW
	 LMvyT3z/P/HdtbVwg7AgNQJnHKvtZaayC4cIQ0fA9y+RvJKCQ23a/Sum40wMGLqQnbnIg
	 Ox/w0kLL32OxrKLNSO6OhaXSEGwNkF/eg8IwjEJ50UNghpTi4vCsy4G+4zOsD9uZ7+K2f
	 MMcEyM66pin++ivNMDI5AuoF78Mo19qCGq/rtiWuc9ywmEmNe+HFgHderLuwDRR8OimkU
	 vvJ/MvEC2kPx2FnvuKiAal8RsW7HOJxZ38okANbxz+PYeWqVvHtPQ0wCH/T+xnDR/Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325939;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=FDbT64lgTjOiYr8wQav/L3G4wAMNAxfFb8tIsyVpY5g=;
	b=N28EW/MkDoJeyrKIH6AtrdRdkLow8iElJTFq2xuhaV0kLGq2RlQdbNWFIQXjAF1GD87T
	 0jFnTCB13esR+smxVTtGKn1YFIksxB20BsE/QJDtfALNX08Dr5xyRDUaMg9IJqMzQDiJX
	 G8+5Qvfsn7Xkfo2Bf3oGc4ezPDSMDwAebs5xaOYWUGYu6/flu+AR1e2lcla7d5w10rBss
	 u0h8j8wvvVcdKbtcnN3tKksdBZ0jJQPIgPH8Rx5/d2u/3W0YHFZaPemr1+6VYQLxJh/rJ
	 d2i87+1qyKQUoOp/TApjpw1qDTfVsts1p84pVtS9v7yCMkse+7C4V+6VsiOvLQERHkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PXb8j8sF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45E0A606A686;
	Thu,  3 Dec 2026 19:25:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PXb8j8sF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2EB31F00931;
	Thu,  3 Dec 2026 19:25:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796325938;
	bh=FDbT64lgTjOiYr8wQav/L3G4wAMNAxfFb8tIsyVpY5g=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=PXb8j8sFVkKSa8OVZMyb77r7+BYPsSCeE2D949/z9OjNcyeNDSVeS8zdMAMI+BcoZ
	 DV/pVvO9jTLM7WA3Jznuk1Jfm613vXPguTWnOygD3o8tfm3nvNYcNSthEXWCGL2CgP
	 1mCGcC4QGTmS1CpjM/Sb4nEv7dk9E1DLN1byrXXzVn+9Jr5NYj5FyMrjzS3v+iExJG
	 A8yVJz3JCA7+HuqoZm3hYZLbLNvIbdzvpFPptEF/0pFsURwCDPjqVOC6nnGNjVRuWv
	 pUeqxeJ5j+Hzh2YHIzQ7fz+PuQkDqqxZ9mZ/WIW2+cAvAVQY397FKCjPWj/j8xIDlZ
	 FU2BfXC1NdtFw==
From: Mark Brown <broonie@kernel.org>
To: Sebastian Reichel <sebastian.reichel@collabora.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Johan Hovold <johan@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 driver-core@lists.linux.dev, kernel@collabora.com
In-Reply-To: <20261127-regmap-atomic-shutdown-v1-1-1a0122144df6@collabora.com>
References: <20261127-regmap-atomic-shutdown-v1-1-1a0122144df6@collabora.com>
Subject: Re: [PATCH] regmap: Support mutex-locked maps during atomic
 shutdown
Message-Id: <179631951632.72655.353715807920083966.b4-ty@b4>
Date: Thu, 03 Dec 2026 17:38:36 +0000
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
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1137; i=broonie@kernel.org;
 h=from:subject:message-id; bh=fV6TWHEYxfAuUF+5ON+wMKHpi98XixNg31+95cGFCVA=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIFD+m/26+wQ6XNSXH9kjdxxvKGs1unsB1TLEs+m147p
 /3vxaTgjlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAExEvJrhnwm/Tsa3vXM/Xc6r
 PN3noi7i9mXuskPMiT82FjatcZTorGVk2HlzUUXylZ0rr8vs/bn7Qv/V9/3zPRfyBqre1TLbwpn
 EzgIA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Fri, 27 Nov 2026 13:26:06 +0100, Sebastian Reichel wrote:
> regmap: Support mutex-locked maps during atomic shutdown

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/regmap.git for-7.5

Thanks!

[1/1] regmap: Support mutex-locked maps during atomic shutdown
      https://git.kernel.org/broonie/regmap/c/e882421357bd

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent to Linus during
the next merge window (or sooner if it is a bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

Thanks,
Mark

