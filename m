Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276352;
	b=YLHwJc+eaEnLrXy8diZpNQrdZkCHS7LsYaKeodD4StLZsNGReNBwiOMn1zuzbwwEanZ/
	 Lhb5Mr7yS1V2iQ6Fp4N2hragN4blidqRgfFfAdSPKbi2/w9JgTOZxyhNlUeQEJ4BhTUcJ
	 ZP72x9FtdGsquTlrbjlGSdNr5b4tASu0mQ0bcQWKzt67ymRTpmFzAO4Iy4UEbQkwgmUcu
	 A2i9Sf9dYBbpQyRCakB9dJUsYYJvGiuiwshf7Eszeo0GCIRDiHpZqMEVlQpL4T1GWfpkU
	 Fhb5lIOmVFyg6lRzuSzjt730d8fp1AUJm4XjTba77W6Mjk4tHV90TIXONs3KELjoZdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7Mc4TwjKA3H/1Nxuk23KpGpTwIKgmtXQ7yU7LAP15Pg=;
	b=Ysjaif+PIYR5YUcejfl/cec+UpGL+AB2kPQbG5EAUKNTsiU+3Sv37tBdyoidEFfYKA/S
	 HtUlh70ElULMo/dQFVmQyCwphrYASGHqIsU/o2WBDYTFijII7JW9B+b2kpwFin+O4T7UD
	 MWhTOx4FAQhm0va0cMZZP1e+/Of//De1R6NkteDVj0LVewihCkDOTMQawZsIhuotHHnTV
	 4gX3B6fGTJ5TtG82xZsAImSAOsc7G0AVrqUNw9Fe6UaDfxvpyLwfsBnqPAwy4F2mI2V51
	 gRUZ3dtrrdWnmxORNvncofyaTWOfUn0E9QBrd1eL2TUYKutmebx7okU2g92+n6EUGzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cPO9ngY1;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1897D606A321
	for <driver-core@lists.linux.dev>; Mon, 14 Dec 2026 19:25:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1897D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cPO9ngY1
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so2447081f8f.0
        for <driver-core@lists.linux.dev>; Mon, 14 Dec 2026 11:25:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276350; x=1797881150; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7Mc4TwjKA3H/1Nxuk23KpGpTwIKgmtXQ7yU7LAP15Pg=;
        b=cPO9ngY1/ERimw57yzgHin3qr+nNfEfYxgj6XORLcV9Z+/eAWJYx10uRfgdrJ00/LX
         Ie+PBOooOTQ89K8ucMCIHxzliznCp0Ea8TSMLGYcdatyKHidgcqzGbw2Lq4KJYOhlJTz
         L7Avp7X+MUOB9UkFk+CHcAAMayEqcotzX9w8XGcixG579xZBlz2TAath6ipKQveoKTuI
         E1D5eR6BlNkL5IoxDpupdIW8lb94KP60PtKDRfNSAwInq9qjafjOUIJ7a9XPJebt2+N5
         TBfb2xrVDrA0m2WigGXoxvVVCIquLJJAQd54oK2SWFXc2c4EVGJnFJEwWkW77rxPNTQK
         DsEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276350; x=1797881150;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7Mc4TwjKA3H/1Nxuk23KpGpTwIKgmtXQ7yU7LAP15Pg=;
        b=KUQ7Vn/cBnXaqAPseHubg4Kkn81+s3GBGc3l75s5oB8mPZENDSbFPCDpz93JShJCWU
         LdsaeFCp4XLCzQ6uLjsUtsNnUma/BtAOOAUZYGZc33aJtXMSQmOT6TB7PGOAUXPua6e5
         HG30yCbPmZYU7DV0xlUG3iYDIyqCEEcTRp3XBrQ2VsdJluKn2A8pnQH6VjStRGTYKfLn
         tlF+r5Xbj3K1yPBMizMBUUi8/jKRBO3Ug3SSCZEgRSd7a0g2eJ1qqMFyYaKmKC00MtzN
         TAqBB4IWm+3B3ehNsH66cLNPWqrx7A0RPDIiXhWtjzWbFhXK94qyEiCN2JSlzU7UOg0l
         erhw==
X-Forwarded-Encrypted: i=1; AL+hErGoUJuuVtUHtChfhZeyylQXOFgXidSsL9v/uoLIRliKsk6nEfCC6wqKixukmCVDOvL3RVYQjI8JWXLtSQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z/cFuXMHce4g3YOPCJoRoLs78p1WXzYQ+WD2HzmX6jdfUHiJHRf
	HnYKRdemwwXG9KJ55NA/3NvZNCOY9Zw6eDdXi9SzJKjclAX8Z9dYa0Or
X-Gm-Gg: AZFdTZf9C9tlNh87JrkSyqCx24XNW2q+2kODPsVeh5x83rcPs5kJXqaJaOIXL2CHMl5
	BJFp3e2OQiwWCkI26Z9Hp6i63a7MZnL5THPPD1yQJ4gH0T/TrdNYUfbgJtL1RMWfhn4pG3OBGPs
	S6EELPSL+XBzn1OPZ7P7jTO0kjcrBYylr1tyF4sNS3WYD3gR+vyA8gfaPZkklakfQ8ZyTH0SUgh
	Bx6vgXFZdYhUtc6fFJ46bY1ZK0abfSQr1bDsgpQP75nWwmF2eoTsrqEasEZB1ntwhr6j5WjdEWn
	ic82v/VY+pci6c3C9+qiuSvHdPe+jpD0Pi/6+BlrKy84k3YF6yygLSk/gmq7ceFBLhThzpUW2+V
	mCEJHjy1RGwBhsBMG9wNF1xGmrptAhNjVYGTQSQnJKaxBOQfEPcq6h1jc45SIe73plDzoUncGDb
	kajJGqI+DeOKZGfMEcuZ3n4INmFh+TrXIA9Xzg6N3v5Rck9qmvI3zPX8if1vsdhi2aB/2BVD++z
	T9N+ECHG3URbR+lEp4e20/0wqLUC4zp9iK58RE7R4flkBHVIP8nqnBRSoyWV3N6AKfwuYElb3KM
	MpY6W2UFzZKW7azRmeIam5mBarqtFbGsS9zYVNYJnZnvkkJQxkfEQFw7uJNHFAsiRY6DV3D+ijK
	YHZzBWUaJysJxc2XykKBJkL2hlduaVomzIbjLuZQ=
X-Received: by 2002:a05:600c:4f83:b0:4bb:6c71:b269 with SMTP id 5b1f17b1804b1-4bc368d900amr122364925e9.28.1797276350183;
        Mon, 14 Dec 2026 11:25:50 -0800 (PST)
Received: from 0-0 (host-82-105-235-134.business.telecomitalia.it. [82.105.235.134])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9cab3sm12004095f8f.36.2026.12.14.11.25.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:25:49 -0800 (PST)
From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: rafael@kernel.org,
	pavel@kernel.org,
	lenb@kernel.org,
	gregkh@linuxfoundation.org,
	dakr@kernel.org,
	johan@kernel.org,
	linux-pm@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	nihal.gupta@oss.qualcomm.com
Subject: Re: [PATCH v2 0/2] PM: clk: Release clocks across runtime suspend
Date: Mon, 14 Dec 2026 20:23:50 +0100
Message-ID: <20261214192356.3931825-1-gollusciolorenzo@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261110-clk-leak-v2-0-d044cf0c3f1d@oss.qualcomm.com>
References: <20261110-clk-leak-v2-0-d044cf0c3f1d@oss.qualcomm.com>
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

Hi Loic,

I tested both patches on a OnePlus Pad 3 (SM8750) with CAMSS using
pm_clk.

I toggled power/control between on and auto eight times. The prepare
and enable counts for cpas_fast_ahb, cpas_ahb and gcc_axi_hf went
to 1 on resume and back to 0 on suspend each time.

I also ran three s2idle cycles with RTC wakeups. I sampled those
three clocks and bi_tcxo at CPU idle entry and exit during each cycle.
All four were unprepared at every sample.

Tested-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>

Thanks,
Lorenzo
