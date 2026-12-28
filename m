Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798498403;
	b=l+NCrUk9Uk7TmDOiBp+TZav/64ByfVxJf5A8K/0o5hrYgz+lqUTFPosj/hk2qbrQ7tpf
	 GTMvcdgJRwp3qAqkqla/rd5QmnsQKNMQe7Hy2vJb0NmeOU7JN7+c6c2ZwW1lqtyhi6aUC
	 0OOYn2zZusPg8YiUB9p6gVYN3SKWCLk+Df9sau1mYYcbeuuhk33wj21YuZLl3vPlX4qog
	 CWWWEPe0FeR1p5aLqxVyCbQR7qq3MaWpX6yV1dU0QVYkIpzv3naXOUZkLC+WeTDei9ZwQ
	 T4ZXHalBbgVevFBqEfrSi758mq+uBwQ72cHTbXYEU9UIdvR8PYnSfO4SDNnPIs0UtHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=puCsvY6a+n/rBIwNZKHSGOB0BjHaNBARHhR2kQQUVKE=;
	b=YLYe1WvPrjrXLMwe3aI69jznWtjHLWgOIrI7N7QkGjCpVvT64JQXy1EZmxq6DVk2QSjX
	 ANc0spyg1PBWa7GgWhX8ej47woBuk+RcOli6gdv3gQaTZ+osLX8qIiqXScJW0j0ZiTFNd
	 CkzZdzDv7kdCSYgjWTATmHZ0DiLp41nr7hhcqGNh3uPaaBDo/58ykuzcd1lRxjXUecrVX
	 +5McjwzjFfJNl6xG+66j632CpcbW5RUP7WrxIDxrboseiuNc6amgBlOF7nsUR5D2Lq03l
	 FeV4f7VpJqSLTqjqxxCErUK0YbgAeCdKuks7yJAE3lnCeo6UCdeG8QdEl81LX/znhJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yKxJNhT6;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C28D8606A695
	for <driver-core@lists.linux.dev>; Mon, 28 Dec 2026 22:53:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C28D8606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yKxJNhT6
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b589050416so3906214c88.0
        for <driver-core@lists.linux.dev>; Mon, 28 Dec 2026 14:53:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798498402; x=1799103202; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=puCsvY6a+n/rBIwNZKHSGOB0BjHaNBARHhR2kQQUVKE=;
        b=yKxJNhT6hgBH5nRf+IEDkMwZoUuWF5CNh8U8Hf/5YLCiuY4leS5PHK9diwLFtgoYPv
         mt+ZeAidS5AxJtBGaBeHoQ5BjZosqlOmhXx72zbBJ24/OQcdqIBU4JXy0MrP4rqash1R
         ppOW84rqbdXwt++OTz03oqBmRYM4qRTwi2hMDYJITKwl0zmBdpTZl9d9cjeeY31k3mCa
         0a7cwbMPvCvT+uNoqobnrmogMelkletW/GOZgLNr8osPBW4i4wyD/Rgb+XmnJt5+43lH
         s+ShHWLX7C8jzBooVUUlTD2PC5hm+QTKeBQ1Gt9sp8BDlSgJCmDYui/yxIKY7mJGcYOM
         uvSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798498402; x=1799103202;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=puCsvY6a+n/rBIwNZKHSGOB0BjHaNBARHhR2kQQUVKE=;
        b=hjLpnOUiOJXFwTtML8Q9BOZpvJIMNVWUEBI05om7TyMLWQXy2yNIGE3ZOTRwvb/cOh
         5pIdJmrDF1KmQWQwB7GlrOlsADITGmRHPGu7UhHiVRWuj7Xy75LNzRXStBECqVIKsmjB
         lJ3tdHC0nLBzNEbopVQ3UHRbol7JFDNGnKpTOb1kWg51lNZEak9MKIQugauDZS6sjPcx
         BubrEElyU3uJ/Z0nT4RbEnJGQeiDfTCGKlpooW0nR1ZX1b642kBZ7vc907RUkj3qlqSx
         Vc25wMkZSTsO6MjeIHgmQz1htrkTMrsP26afilPrFBjNkN4ynGUef9od09S9c/9Oy4ZB
         UhOw==
X-Forwarded-Encrypted: i=1; AL+hErH9MI14FQzbRK1wY9sCy95JeUEjIUfZUopWEAC+5ilPDyzfj8XIgAD05Xv4zLrcA4B81IIC3AzcxgZD+A==@lists.linux.dev
X-Gm-Message-State: AB4q+uFslUWhbvrxiDPt5lHqXMxpOyKDWXsEsJ0+H4hcfy4vc4lw4WyE
	EYYly7sd/n7h4Bw9/HD20qFKsYwf4xcxHhahXnOyi7FLBXJFtbXPPvn9
X-Gm-Gg: AZFdTZcreuYnZGdfbVnRcdwXgEXjEEOyfjpPVnfflIy2DdgW+suZjf9gH9elmSg6DsZ
	TMv56Dy49ojNv0m5jJqv1I1/GFgzlq/UbnJLFX2FsUhSijFgzNbqQgwMuITLdlzmSPVRxowCFgn
	wkjzJ08BTuW3vPI1wqgEFPdNOxsC/QicBjRG6H16sBhpp+qSHosz9CBKlFki5U+0cag109dodXT
	pJ9MLYr0sXk5lYKe9h7V4zted5dtYCHTc6pdDHAzuDoGHvKnbbA5L20VfH5wORAU0YJ1Ylas3gu
	ryuAho1E0jqiRnWeEw2ewG0wSKUAhrKldinxLbJKwpn3ZbeA7Q8XkgBFdYzo9hSQrXb6JaQA+5s
	9TIEJF5pUwNwwzze523xGuyAQOfniVWkiXqMb/rEaAYasnC0ZhvKHEWh5FFZj8i3E17DCEd7wzz
	9McNz1vz2MnwS8CqcT1f5oOkVaW2bgaaH8nPpkRyNwH/i5hsabhD3JPcpaFnHOAjC7KQpBs243y
	wCkeQnejDMh/TWuU9gvlgVyzQh3y8QJhKtixhhhGgkh+iPhBxU05Kb6U67oO4nPWZsXRs6g9BhG
	prAdVwLF7UJ7IQz7mf5wgJTk8XLjxd3fWvJJw2Zh8QyRq6kTJv7vI6AORDNEOTG97WDwVbqSPTb
	M1s6LaUNqyuXYWk7eZuC8HLlhXYV2DbRFkI5W952elo9yEBzFts80kLGL0ACWyF6+Tcu2i0GWh5
	4S
X-Received: by 2002:a05:701a:8155:20b0:1b7:7abc:76f9 with SMTP id a92af1059eb24-1c9b6b6c45cmr20033720c88.12.1798498401709;
        Mon, 28 Dec 2026 14:53:21 -0800 (PST)
Received: from localhost.localdomain ([177.37.182.76])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm85607251c88.7.2026.12.28.14.53.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:53:21 -0800 (PST)
From: =?UTF-8?q?Paulo=20Jos=C3=A9=20Rolim=20Braga=20Filho?= <paulojjj@gmail.com>
To: Brian Masney <bmasney@redhat.com>,
	Ulf Hansson <ulfh@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Georgi Djakov <djakov@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Russell King <linux@armlinux.org.uk>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Artur =?utf-8?q?=C5=9Awigo=C5=84?= <a.swigon@samsung.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Hans de Goede <johannes.goede@oss.qualcomm.com>,
	Maxime Ripard <mripard@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>
Cc: linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-clk@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	Alexandre Mergnat <amergnat@baylibre.com>,
	Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Xuyang Dong <dongxuyang@eswincomputing.com>,
	linux-sunxi@lists.linux.dev
Subject: Re: [PATCH v4 1/9] clk: implement sync_state support
Date: Mon, 28 Dec 2026 19:53:08 -0300
Message-ID: <20261228225308.14967-1-paulojjj@gmail.com>
X-Mailer: git-send-email 2.54.1
In-Reply-To: <20261206-clk-sync-state-v4-1-5990a685ecc6@redhat.com>
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com> <20261206-clk-sync-state-v4-1-5990a685ecc6@redhat.com>
Content-Type: text/plain; charset="utf-8"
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

Hi Brian,

On Sun, 06 Dec 2026 20:49:34 -0500, Brian Masney wrote:
> - The sync_state callback will be invoked for each clk provider once all
>   consumers have probed.

Thank you for this series. It fixes a boot hang that I can force on my
Radxa Cubie A7Z (Allwinner A733, sunxi-ng clock driver).

earlycon does not hold the clock of its UART. If the UART driver has not
probed when the unused clocks are disabled, that clock goes off while
earlycon is still printing, and the board hangs. To force this, I kept
8250_dw from probing with initcall_blacklist=dw8250_platform_driver_init
and booted with "earlycon keep_bootcon":

  without the series:                      hangs (1 boot)
  without the series, clk_ignore_unused:   boots (1 boot)
  with the series:                         boots (3 boots)

With the series, the clocks of the main clock controller are kept, as
the log shows:

  sun60i-a733-ccu 2002000.clock-controller: sync_state() pending due to 2500000.serial

In a normal boot, one clk_summary capture of each kernel shows the same
hardware state with and without the series, so I saw no unused clock
left on by it. The only differences are mmc0, bus-mmc0 and their parent
ahb-store, which go on and off at run time with the SD card.

The kernel is v7.4 plus Allwinner patches from the lists (the A733 clock
driver among them, now in mainline) and local ones, one of which adds
the CPU PLL clocks to the clock code. Both kernels have the same patches
and configuration, apart from this series. CONFIG_INTERCONNECT is off,
and I did not check the power domain part beyond booting.

The whole series was applied, but this tag is only for the clock path:
patch 1 here, and also patches 4 and 5 if you want to add it there.

Tested-by: Paulo José Rolim Braga Filho <paulojjj@gmail.com> # Radxa Cubie A7Z

Best regards,
Paulo
