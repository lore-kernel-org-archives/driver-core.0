Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727386;
	b=EsbGCMl1423VU3tIGE6vuil5gMgEZRfayU7RAaHQpkhVm2PnyjKRqBtkTq1xEV0YMb5J
	 GoacNKJ2tDCN+grC4t4Fd4r0NrNhmhUvmlFjmbbX5fypIxqWfkxDKS3A8q5iGVgguW9MI
	 /cOC1USsuDff0wsemWfWq+5iTGvb/CUpw91tGnERMadZHv2KruRpDhfzMiej1/zbZPr8e
	 mBUMcvucoFvFqypTMl8xZUvEdlLdVT4KM2a2/SsTXdroz9ot9i4uGQxOjwT+TtSQBtUcg
	 1hINzVWt37U/ek4P+Tohby+bg24hHQtI2KGZzGmcgl7um45UF49ggN2FBRA75s4mvQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=a6hKRgarnJqSANGE9ZeZ9jzIKkUWiBLv/STB1eRbL98=;
	b=F1kICU+nRH+WfkMJS8AB4y2CSx5+W66HBMOhHQ4cet7PL2nDT+yO4DFfTmm13arewhGg
	 nQUK7SKrJ5DRD6DfuhjoYmGB8COy/R1keyMtMhnTtnBwnJBBhUgulzvtmk2wpW7AQXzLq
	 Wi/bAIhx96cpqOssJ7DOAsG9l3q7dKbwxv0+JaJQyX0pJQxbtNWQEt5HeOhHkkvXdXCzV
	 B3TFg6U6GlMvHfbbkUCRxwUuKCRd2F2+OQGyOUl9is6F8Qh+x8BxaA0Xk60B64tAN8hxF
	 eFykri6XFuMrkVoGThm6sziims2tAX8pKNL+V+o1RZkn8sNThVJNh3UKipJYgrSp+bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AL1KZgOT;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C06D606A681
	for <driver-core@lists.linux.dev>; Sun, 20 Dec 2026 00:43:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C06D606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AL1KZgOT
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce3ea79807fso2521242a12.2
        for <driver-core@lists.linux.dev>; Sat, 19 Dec 2026 16:43:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797727386; x=1798332186; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a6hKRgarnJqSANGE9ZeZ9jzIKkUWiBLv/STB1eRbL98=;
        b=AL1KZgOTqzIjXxfYCXUUaKGzNTOWJCnEeRcGAvZa+OQJJIMESiznopqvlDkr0lIRfM
         Q4psSHHk9cfzojGyfJIpxTB+Znyretfr1Ii9lUviOFx5tcFujNAx5buf7rnNGemJdDgo
         VxunCgTU4HQhuMWgY9vHuiI4yvn0FZ2bDcZkm1RhKusI0y9P/hkaCcx8NBGKHy/vhyGT
         5gXlZQQFdKIUf4dIjO2i4DJkwtbjnDgFX7+eZhtkLuif/NE52LMEduFv0gRmgH83OSVU
         EUvaUVrxEp3kWZ7heIjNfBAH0BGI4p48ScrInHqQPfT5qprNtgQzsWvSznXHVzsuSDQK
         RunQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797727386; x=1798332186;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a6hKRgarnJqSANGE9ZeZ9jzIKkUWiBLv/STB1eRbL98=;
        b=1WahleZEFsQ3EDSe86Vjumat7WWvKrc/NfUGgIQPE5b4uIQ/WW4OBHGaLdj3Y2iVdz
         T0RN4jrCDJ92gwXbNwM0ocmmr4mWxXmoDsrcoPzQ+pHl8i8lJ9XPmI4xLagE1M5+4SLP
         89nNjeHpof0FTmelD5zvwfBwKQgMp50QcaGWz7BbyrvU9lAzUT1NhfplRIUmUzjvt7a3
         Umkiae8xYP8GNY/Ze/k6hQMxdlIeyDC1doQ9Z0a0e69nX+cnHNHWTfXxFEqrDOUJC6Is
         5bMQxhSN5XffnE/7loRNComdSxpkXSQJ51VyKVCmVjeCsBYi8lIKA/Ig2pXeyvMSF6mK
         d7hA==
X-Forwarded-Encrypted: i=1; AL+hErFgtPDHd0nwlVmIt4i+ndp0TGagm50q0qdKIFuqyy7NQf8orEN3nvr/4qGcCwWthJlxFG2GWDViEMU95w==@lists.linux.dev
X-Gm-Message-State: AB4q+uEzvyEz9AncS2HDakJOXzyeq3tBCwXGBDI5dAUw62tTwIkRw6kL
	3NbKkcd9Oo+FMlpUCzqUgTe4n4M024KhV0u53DE5tetC8gQ5oSjgi13l
X-Gm-Gg: AZFdTZc4op7796CEcB/Gu4LnZMoaJq46PKwWZMC5CNqHF6T6aws+/NOsTVtV+lz6QXa
	JKQ4sTujK2SYl02FgAYsyNUvnWgWBj0VvzZyFAmcwuYf9UT+CJm3aSKUrzzBOH+1G2MnUxctoNn
	QSCQqFfVRGtMAEwdKlPnt0qYqtOaUhzgvZPzaMGsGaSK5gw9xjT15fDE74cM09xyhASNTo7Ge1T
	IMiQKKu2QQhK8h/xPHJqEeh9Xa49ts9I8wcQOdPIX4F36fqikwjefrG/wLex3tW1K7DXUsv76mA
	GkZ6w8HmHtNsMNz36GYsmpTzea4lrrEikg/mCanaDcCw/M+uT4PF4QYBXk+7fuLw+eAAso9nazk
	FChGxpAhnuoOp+wXB3YZ277kUiqFM+FZv8WPBjV9oO8lHqnUtd8aso/+JzuJJTqx9RQNPgPK4Ts
	gZDdN5NjS9rLXNL08upKKB4v1s+0KtJu2rTDOcBKkvz3iwP9bGGTYgiBeCzwN45NiUW0Y1Trv7r
	LE7Ja3nuzxfEh2zJI2jHO3HkiljyqSv08ZB1ByowJzLiIpIZQWnDKpHodn22eD8V2T924y/eS/2
	/JBJi9adYVt2+93yukpg4Q5C3l5AQg2FkKfzhA7/U/TiieGB9PQ42a6ziRiVihVgd298D9TjGxF
	EqPZXJGvwna0rX4Q+XCB7XvtwOX2u9rmAxEkBI9KPEGWUZQxUj/ETOM8x6RSOP9/1wltXwNoOdU
	xDYvs9WkOkLRzYIVd8R6wGbep2bmbFk/ubZbl1iLLQmOcIooZbJjYubJGQc//+Qj3VH5fmcQ09Q
	5nx7Ur9Q7Q=
X-Received: by 2002:a05:6372:45b3:b0:3de:8ee8:8323 with SMTP id adf61e73a8af0-42cb679ab5amr2889888637.29.1797727385820;
        Sat, 19 Dec 2026 16:43:05 -0800 (PST)
Received: from localhost (c-76-105-152-216.hsd1.or.comcast.net. [76.105.152.216])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4264993fcsm529386a12.28.2026.12.19.16.43.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 16:43:05 -0800 (PST)
From: Bruce Robertson <brucer42@gmail.com>
To: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Igor Korotin <igor.korotin@linux.dev>,
	Danilo Krummrich <dakr@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andi Shyti <andi.shyti@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Mark Brown <broonie@kernel.org>,
	Joshua Crofts <crofts@kernel.org>,
	Markus Probst <markus.probst@posteo.de>,
	Shuai Liu <847807867@qq.com>,
	linux-iio@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Bruce Robertson <brucer42@gmail.com>
Subject: Re: [RFC PATCH v8 2/4] i2c: rust: implement SMBus access via IoBackend
Date: Sat, 19 Dec 2026 16:43:01 -0800
Message-ID: <20261220004301.57285-1-brucer42@gmail.com>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <20261201165508.39336-3-muchamadcoirulanwar@gmail.com>
References: <20261201165508.39336-3-muchamadcoirulanwar@gmail.com>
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

On Tue, Dec 01, 2026 at 23:55:06 +0700, Muchamad Coirul Anwar wrote:
> Implement fallible SMBus byte and word access for bound I2C clients
> using the generic I/O backend infrastructure.

Back in July I offered to rebase my SMB347 charger port [1] onto this
series and report back, since unlike the AS5600 it writes. Sorry for
the delay; here is the report.

I applied patches 1/4 and 2/4 of v8 on their base (v7.4-rc4,
b6a9fa34ce41) and moved the SMB347 driver from my own SMBus helpers
to smbus_io(). Built for x86_64 with gcc, then bound against i2c-stub
in a virtme-ng guest:

 - try_read8(): the three power-supply properties (status, online,
   charge type) read back the values seeded into the stub.

 - try_update(): the config-unlock path does a read-modify-write of
   command register A. With the register seeded to 0x02, it reads
   0x82 after probe: the allow-write bit is set and the neighbouring
   bit is preserved.

So the write side works for a second driver.

The driver also needs the new Sync impl for I2cClient<Bound>: it
keeps a &I2cClient<Bound> in its driver data for the property
callbacks, and with that impl removed the build fails with E0277,
since Data must be Send.

Not covered: word access, a real adapter, and error paths (i2c-stub
does not NACK).

For patches 1/4 and 2/4:

Tested-by: Bruce Robertson <brucer42@gmail.com>

Bruce

[1] https://lore.kernel.org/all/20260708214738.25008-1-brucer42@gmail.com/
