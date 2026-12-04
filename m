Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796344803;
	b=Vgznp9mb/mkJlf4UtIFQ4+bc9gEnKZqqpLYTYX5mjWWxA1UlDKgOZ/yBbw9n34HAhTtf
	 WnDOwPb5b+GG4mZcGDZl38BprSlX6HM2V3OXQ86GljBM9+SVI1h7C3UNuAZbKT74HaPMQ
	 TBeIJshFXKT4olUXUm73gKZWptAESm2QCy64DXjWfRzOxnsLr9ECnlQMiwaE9hfpBqXlu
	 /uiSq+YMQwqtXybOECXNcbvi21lOFFDxQbeJDHN9kEAuyriaaIcYAo4zcnJWZrZYncilL
	 qzMG/E614eCXSouTwThFOFEYQ2rvaf0fojPML3z7cvNmgU/uuvav0U79sOGQVO0SiGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796344803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3SLG5zFNM8SmxM+tGYV2Evukw1SLFWmK4mTMAb1+ayg=;
	b=SMIdbIniagp3NcbnTyQ18mpPuBdBTc/6mwsebqpEtcNwPC3oj5IrJSg/8uP57/gjfclR
	 WynXh3RAN+BisW6flmoRnd9DMpHkCem7C8rYS0T+KuhTPcuNL56sXkuNxE+qTWr4b7Rvw
	 LyeBNcJEVwfCRc5u7DSCjzgzUcF0I/09fvJAetDbpxGKDuEN4Srhn4pFgjzPYXrE0hVmX
	 fBoGZdM/1KoxDpslkYArahTabjGVNihtjS4rBQTQeSjHmYSLBlAxAthoaVaF7yKpm8HOM
	 ijTV7XtBbu9ZeqZSX/VdNh1nzGdvBYjMTtkHRF0BB6rE0yDGr/DjwOkuNjNGKCE/9xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hRjU8BSO;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFFF7606A32C
	for <driver-core@lists.linux.dev>; Fri,  4 Dec 2026 00:40:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFFF7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hRjU8BSO
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b567ae3c66so208055a91.0
        for <driver-core@lists.linux.dev>; Thu, 03 Dec 2026 16:40:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796344802; x=1796949602; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3SLG5zFNM8SmxM+tGYV2Evukw1SLFWmK4mTMAb1+ayg=;
        b=hRjU8BSOTO3v/eV642SaPw9MtWCQnUWTCV7nqSwSh21qSMx11Q9YGpnC2F7YmoqYVK
         UhIUtJ4hx/mv9fY0Y7TtPlvTvQGMmkMkNQZouKhupbmXqpmEpeifgFSxMGWSF3AFkyl6
         xRM6sCanhN6AGZ66HxsohdxnXW7jY7Il1815Nz7r3Qe6XpMN6YRa8J3IqUMpAPbbWRgM
         qBJTKncJKVxq7pa2gQ5KqlOXTl8FyJpH8UgkJi0y0bzdVU/PKZcWCNPwyWjVqGTZnR/M
         pVlDhvKjvUVuwsOB7/ILp+Rld1j41O5KfC0wtZ62oTpK9jDIwXItZsyu+64weQcUAQJA
         EKWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796344802; x=1796949602;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3SLG5zFNM8SmxM+tGYV2Evukw1SLFWmK4mTMAb1+ayg=;
        b=G5acB4in2t7ft6WJCiAwELPYU1VCn3C6MkVu92G5yGbFpFd2AZwYP6Md4IbT2KeIRo
         OCEJnuSwrgGFwDEnYmJnvQfxW1PWlOmLyCOz+KAUzcK/UbcbNDNG3yAGyy+3EZOCdhed
         YceHGwNm6n1+aoHrS2/E3BuA0HSmsRrlDlYuxMi7iZyVek9KvkgiGj2J/StJaKYhqPUI
         rGBL747AIl+qRd6fHWxVWh9piUiu3sttdFEuM9H995Wjg/zNFIEfV4SWTL03c7KD5sFT
         DcWd79ve6WpDxPMyg7r8nTzWPRxB99HMcQyxj4sp+FWVYu5jfb+k6A4NqRksolhv37G3
         aD8Q==
X-Forwarded-Encrypted: i=1; AL+hErG9ypVgHo7SuriD/gvgG5HIJLpn4HIhsqVbnyQ5zeTaCJqMHRA0wrUniBz0hp83XoyrCG+OvujQzJ/yWQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z+q0p0JFKSCoS8W2vCRZpbDLodrgDnrK5j6pU6d+/IZ+3rQaPci
	ariry+nXyc3mXBnVxeRf1barwqpFRbzHTZkPxmhzVQvHe3bOxPfrbiLo
X-Gm-Gg: AZFdTZeJmQ5mwpZFVFB+cGCBI7ZIauhhji9BluQqHiFcxT8P2u7mRI7ZHmUi7mjtcKP
	+nATi/OEEQOAGgh4oOl1FxjFhHV6UaGd0yOeQ43ytFBfRZrHn1r3+he0NzhgMfL+58IO8QFlak/
	8F+OkNzeQ/56nFqfpAOnnnIrAxggqvNofwQmNZbZlTNW936twc0noubpcHW2/zQFXsIC2bfaZ0w
	+JbmrTkhOWiBmK2iUpD5/tF+spZpNG4AijhzlLkgl8/fLPlVJqkx7siybrdMAIw9wX3e+gMkXmp
	MswdXyASnb5LEQCg8n9WPdx9s0FQAEh9d0CjvJfrg+IkmgzgSqZhB43/fpKDrwzd0vnpIE0VCoP
	xVI/FFrraDBXyV0jW/xGFd1pUXe4qCf4osk+wx0IaJBVbhUXcZuV6unn/96mlo3jQkKWU7ZkavB
	RlAoR9Uc1/xUjC90KvEIh3LRXaS+2egosjsfn0amsoJ65F0ttBcsYcEynJMP8zrl9ai5oNVuzrM
	dJsfZCyhSUoR6SgwV4VAO9CYov0G5O5W8AYOl8liXLme1T7gQXVP9UFKcGst/AgPoiyOEs1wPoh
	okwWWw/SYOGHF5spY86e5JSAFSjOWHLQy742fDbNHw4xcVqFKeEzBYpjDngbTu9CEksufw==
X-Received: by 2002:a17:90b:56cd:b0:3b5:3606:f7a with SMTP id 98e67ed59e1d1-3b5e054cc77mr237039a91.1.1796344802038;
        Thu, 03 Dec 2026 16:40:02 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d2cec5sm6641634a91.4.2026.12.03.16.39.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 16:40:01 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] devres: update node debug info on in-place devm_krealloc()
Date: Fri,  4 Dec 2026 08:39:19 +0800
Message-ID: <20261204003919.2280818-1-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <axFVq1Fy8RH4T9wt@ashevche-desk.local>
References: <20261203005704.3066960-1-ericyunlinchiang@gmail.com> <axFVq1Fy8RH4T9wt@ashevche-desk.local>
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

On Thu, Dec 03, 2026 at 01:42:35PM +0200, Andy Shevchenko wrote:
> Do we really support shrinking for realloc() in kernel?
> I am under the impression that we don't, so in such a case info should
> not be updated. Please, check this and confirm.

devm_krealloc() accepts a smaller size and returns the same pointer,
like krealloc() does, but no memory is given back. My changelog said
"shrunk", which made it sound otherwise.

The patch only changes the size recorded in the node's debug info, so
on its own it only changes debug output, which is not much of a reason.
I wrote it as groundwork for letting KASAN check devres allocations
against the requested size rather than the rounded-up bucket, and I
should not have sent it without that context. Please consider this one
withdrawn. I will come back with the KASAN part as one RFC series,
together with a concrete case it catches.

Thanks,
Eric
