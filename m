Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850585;
	b=aJxjctS8LoFFuZ0gaQJokL6+suhRh+Vmr+YaWcM3N4ZRZde6tpVmWXh9HVi4hBWvh/qn
	 QN9bpRokeWl4pmDUr00it99J3aDSBcQYhV6piyjrMfQP23nIT4cB+R5kPpjxlohHfKTHH
	 AUdwY21rxSAx+GhFpLY5xbfJ3saz7gz2/eAAD0Db18xoZYRieo5WAiVApDSVjPXBCq8FN
	 wWwQXQdYGUkaWuqp3g4KTAVf+Clv85e3Nrxoj/IzaSgdhZaSXPjzXkYrn2/RmQjxccoWa
	 ZIuDZmK6SbsS0Dbj0JBvJaBYwM+1ttMX7LaT0l9d212OlWIiAsDsxbFhYX5LWeOXPlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=S9Uf3yvfzfR4lRRANEhp9MXZA/DenhstPsC+Jqhy5M4=;
	b=xzepbV2cq+cldk9HTARqP1mJiGlK2OZsJvIEdiQx+SAtYXrbPxiaQrbIQYn+5NzNU+hO
	 Vju6aWgwjZPr9tI6DRRyv89oC2/EBQb0PWgsS8FccikaVrW7Q99e8rjXyXzSe7O0gcJsn
	 LyZW+YQQmA45epk4TitR8Hu+cL3AT1bA+cZEHxgHyK1Y0FsKT9p7k0QEOXW2OY7MU0SAX
	 /tGeA3Tq8GYzJqTcQGskDnTmk3q4W5xUwMbvAroKi3uw64IWdB0Hw/7obc0JrpoxVDKXA
	 AhRDGdkifkAnYilKwXSgfZbrDB4BvJLY42CWLT8LqwTRsTQf99Ccb9j2k2sAUH3kyOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="kdlw6/3y";
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB60E606A332
	for <driver-core@lists.linux.dev>; Mon, 21 Dec 2026 10:56:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB60E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kdlw6/3y
Received: by mail-pj2-f8.google.com with SMTP id d9443c01a7336-2f47db694b9so18800755ad.0
        for <driver-core@lists.linux.dev>; Mon, 21 Dec 2026 02:56:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797850584; x=1798455384; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S9Uf3yvfzfR4lRRANEhp9MXZA/DenhstPsC+Jqhy5M4=;
        b=kdlw6/3yGoh7LgVXy4C3YO+92znKyWJPgW5MKSti2txwi4IqmI+KrVBAdjpY8MYB27
         K7kopLINK8LW42i5CvDrt3Ux6xNlDK1QZ4tPU/krC2tabbsdI8HENSOSxq763O0Et84p
         5d8E4NwDfcRt1YqJOU3+FTEBUpPo8Uf4A/mZH/r7F1+aATwODcE79oP+ZI9LTzB+m2Ws
         weT+8L3rdZPcnHLrl2boHtHOyBGzJTMn/mSQB4Y7aUrTrivxTY1KchcECjeCNP6gX9Tk
         X8VnQYgxo2Xid5k6nJyEIRXDVoMC3FBUn1wTX4qH/eV01QS11JGFuqY9iZVcZkhROcfN
         4GFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797850584; x=1798455384;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S9Uf3yvfzfR4lRRANEhp9MXZA/DenhstPsC+Jqhy5M4=;
        b=WOK378UaPY7QUX2TccXFuCy5kpS4/cAX1ZLzWU0IjU0n+2GDul5QkUH4THMx7vm2MP
         8UlbLhvGJVkBqyQJDFnLPIqqxSf8o0ER8kggfSb/2HVjNQa3f5P5CjNhkc8WHzTlHJra
         I1EaIlw82zzuuf/PqtxQ9Moim21c2BNSfApCE/6M9voLfDtutgcNHvbsNcq+5a90ZzyY
         aRJsT08DPIW4n+nLczbnTDbu7sL1H/QdTAroYP8DvvB4osBU938cyp62pkNw7iaqtJKU
         n+fnaM4uAByn+44pDj9g2p9KeINdMzInxsk7D25Zq1an07ff5mJMHmaLMxEfZe07CXCq
         LIIQ==
X-Forwarded-Encrypted: i=1; AL+hErGkaGJAdd93lO0oZlxbNbN4ycpnWotQJlOccZxgNsd6uH+g+KNOuzQqniFByasMAgxBJAV8mCZgOvextQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uENgULRVkrYul7xtewWK/zUaBpShVlNzzWkKBwzMq4lOG8MbSGQ
	KrCytBVCbOiU0i/nUNmQhADp9P/vNCKHS3R8Q8WdqahGtcFBJ1LFfhd2
X-Gm-Gg: AZFdTZeB5efOY8rjRC5oq1YE524mddgi5/WlOkMxxvrHt+A0Qdbjj4bazXQ6rnDUwgO
	WSHoKwPUpua+SI6UtG31QajT+CUNqsppWysg9Zci5iwtYyjIiBX+u4mCnNCobfePMR6GNfx7Z+7
	rW1Slwb/935SKnOm/8s+XNmrbE2Hba2KIPIfXr1iaPyyk7aWPkS3kY5YWgscDj9FAqzlGf/31dg
	roFkDZ+EwKEEevjKFQTjCMh9P7eopmHLfXvDmPfD8Si74R43boUa3UASUOq3a8TwfVlCls4lE97
	70AsRmOaRCWWde95MlRAReC5JZ2q6VeShyj25vrcLlCFZSgxhgtSUEhzYdE16lcOXYZciBMJ6cU
	ZGXiNQ0aGPMYCsWX7jbhSkoYUlJcSU5NB401AtoTnUfbkeF1Kj6UkhMn//Q/BUWmz+DQtaLtj03
	EyufP8NXYDPx7evccrcoJ3u+EwWaDiaQRMRmgMHrF2YLzS8mLMTulq/PT8EwA7zG+S5NGiXb3Co
	45B9If+tI8W5QcWQ36TdCXLfdgv0o/+LWrpf3mji9r6kvfirkUrOXbSBTB323q5eWmHzjYwzVf6
	lOi71QaZL7At1s5QFAPSSt8MFqRgWwGUFDLm4L6Tvbtmw8+T6GkyvlsxJIl51Q==
X-Received: by 2002:a17:903:1b44:b0:2f0:313b:3f99 with SMTP id d9443c01a7336-2f58ccd6f18mr50388245ad.46.1797850584062;
        Mon, 21 Dec 2026 02:56:24 -0800 (PST)
Received: from [198.18.0.1] ([2001:49f0:d142:0:1fa4::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75afd35cfsm5394135ad.51.2026.12.21.02.56.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 02:56:23 -0800 (PST)
Message-ID: <eb0dd38d-b3b4-4131-bf40-7045c8b447c2@gmail.com>
Date: Mon, 21 Dec 2026 18:56:12 +0800
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 0/9] gpiolib / reset: resolve GPIO references via
 gpiolib
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
 Linus Walleij <linusw@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 "Rafael J . Wysocki" <rafael@kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Sakari Ailus <sakari.ailus@linux.intel.com>, Doug Berger
 <opendmb@gmail.com>, Florian Fainelli <florian.fainelli@broadcom.com>,
 Vladimir Zapolskiy <vz@mleia.com>, Yixun Lan <dlan@kernel.org>,
 Matthias Brugger <matthias.bgg@gmail.com>, linux-gpio@vger.kernel.org,
 driver-core@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261220101410.70485-1-cyan2254650260@gmail.com>
 <92ad2e1432ed562377e51ea76abefda3@gmail.com>
Content-Language: en-US
From: Pufan Jin <cyan2254650260@gmail.com>
In-Reply-To: <92ad2e1432ed562377e51ea76abefda3@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/21/26 2:24 PM, Dmitry Torokhov wrote:
> Hi Pufan,
>
> On Sun, Dec 20, 2026 at 06:14:01PM +0800, Pufan Jin wrote:
>> This series moves fwnode GPIO reference parsing and translation for
>> reset-gpios into gpiolib and adds explicit bank ID support for
>> multi-bank controllers sharing a single firmware node:
> ...
>> Changes since v3:
>> - Rebased onto gpio/for-next (7744d7b5ca3e).
>> - Replaced v3 Patch 2 with explicit bank ID support on gpio_chip and
>>    gpio_device plus 3-cell software-node references as suggested by
>>    Dmitry Torokhov (Patches 1 to 4).
> Thanks for picking up the bank ID approach. I left some comments on the
> individual patches.
>
> FWIW, I also worked through the bank ID, software-node, and multi-bank
> gpiolib-shared pieces locally while checking the corner cases. If you
> and Bartosz would like to split that part out into a prep series so this
> series can stay focused on gpio_device_find_by_reference() and
> reset-gpio, or if you just want to see it for reference, I am happy to
> post it.
>
> Thanks.

Hi Dmitry,

Yes, please go ahead and post the prep series.

I'll rebase on top of it for v5 and drop the bank ID and multi-bank
changes from this series.

Thanks,
Pufan

