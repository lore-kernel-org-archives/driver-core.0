Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796132571;
	b=Tx3WgXC9/ZSFwQX/d0BjucUIuL4qnOxWnlPMYhZPbOv7Epd3rLxzj5fjLWd4nC3MLqLy
	 d3esyopMQXA6vemf21Idx2CD1FaTPaTCPkGtUUhPDEP3mqRT5Mm2ka8SFTSje/rgAaL7J
	 uBLh50RltZ/iV+eupOPsISHpjZxxBiCxWV5Ug6qSpnoEP1Is0DAc0xZRQ6f2z+90WOjgQ
	 M8Amke6/SkroQQ1fMNkvM0xyhSxtll09/7/LeiapzJCvbPIyXCrKEOt2wuLiO5ZLVc8i0
	 vwf+mDVQ3rBSBsJDdUGEgpeUbJF4wYdrvwJq2TzeJKV8XKvd4WO4ZiCYAll7rfT62fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132571;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cZM5+3bweoy3x0T6XC0D94fp9rlQvx6TRY4yz+Vtr1w=;
	b=wqXyRddR8X/8PBYt2GV+oB1dxoPMM0wLzdpPzdr0dGvkgOlBkhtY0uuOBUz2pZGxVeJ0
	 +nEJf1C1hl3K2R+x4UbQLKSPv/ZhhxgT0gAnyQ5k6bNH5hsI4HeSVbUrjuOUdt7mmRzqM
	 CnIuA+LhYPyFg97NKYCJBc2wY+4BoehSNlDo0hPXFxU0Xi+u1uGayIzy3N//XvZ1mDZ9W
	 0DIWR9fLgMWAFSgp1hWYyxpka44fFRG6UNDUFwLRxx4OoFkZ+aL0oW/ysg45R9uXZN22T
	 w6J+VjVmi/hPjhcw9dkgH9VepTaQ//qWFgNgmG5w2zxXalL17xTEK6DQfWcP7UxlN+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Snh2EIEp;
	arc=none smtp.remote-ip=91.218.175.23
Received: from mta0.migadu.com (out-23.mta0.migadu.com [91.218.175.23])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EE4C606A33C
	for <driver-core@lists.linux.dev>; Tue,  1 Dec 2026 13:42:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EE4C606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Snh2EIEp
X-Envelope-To: driver-core@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=lUuLkuE0jQjqiJx9dzztjsLvEFJYoX8EOpB4iHl419g=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796132568; v=1; x=1796737368;
 b=Snh2EIEpPK5IKiG21Upe1rT+CqBe2aE2hCn2VlT9T4I2WxdlfpMLE5bopjg6aB0Y51aW8jFo
 pph0Gc+WO/w13jPSEJ/DxBI26qn99jZ49ukyJDouYSEe2fDuwZXUDuE/8oNguOxnksEE7l9ymD7
 ep434FZUux0A7q0QIAYz1R24=
X-Envelope-To: driver-core@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 455ae7c41d332bef;
	Tue, 01 Dec 2026 13:42:47 +0000
X-Mizu-Trace-ID: 455ae7c41d332bef
X-Migadu-Flow: FLOW_OUT
Date: Tue, 1 Dec 2026 21:42:39 +0800
From: Peng Fan <peng.fan@linux.dev>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: Mark Brown <broonie@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
	Guenter Roeck <linux@roeck-us.net>, linux-hwmon@vger.kernel.org,
	Xu Yilun <yilun.xu@intel.com>
Subject: Re: [PATCH 0/2] regmap: Fix bus context frees on init failure
Message-ID: <aw7Oz_PKMcZFz8wq@fedora>
References: <20261130-regmap-devm-ctx-v1-0-cfabbeaadee8@gmail.com>
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130-regmap-devm-ctx-v1-0-cfabbeaadee8@gmail.com>

On Mon, Nov 30, 2026 at 08:21:20PM +0000, Arun Iyengar wrote:
>Since b1ef855c6260, a failing __devm_regmap_init() can free the bus
>context, so spi-avmm and sch56xx free it twice. Patch 1 restores the
>old behaviour. Patch 2 fixes the mmio context leak on init failure.
>
>Tested with failslab on an Orange Pi 5 (devm mmio regmap): kmemleak
>finds the mmio leak, and with patch 2 alone KASAN reports the double
>free. With both patches, no reports. spi-avmm and sch56xx were not run.
>
>Developed with Claude (Anthropic), which wrote the code and the commit
>messages. I reviewed every change.
>
>---
>Arun Iyengar (2):
>      regmap: Don't free the bus context when devm init fails
>      regmap: mmio: Free the context if regmap init fails
>

Reviewed-by: Peng Fan <peng.fan@nxp.com>
