Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643524;
	b=DWKjLOvaSIFivWE6X85CFrRQs5S+tz1LGfCJaYqIckhFP7fn/a3vz5X3f197OvqlZ9aD
	 yAuajmaSDKOiRmpQ85ITTzBt8aP4stuW8V5abaa83TfZuFW00VyIuTjAjy3SuoQOzACFP
	 HP1rSHAYgQQI+Pw3mISzbdCb2vdg0yV+CUGYmlwt3l//43Km04TIUgOlrKG1zxyj6V+M/
	 DcHX3v0AfOs0jrwLNfw8QtZlStwezyS1rQnGZEiLgil/W8z36qFFaccFOL7xFGR4FK4Mt
	 q10s1x/kwsOFuYncCbMVt29927mO5AXoOg6+mv9AIEMRParfDHwQ/Eo4mbQILHiBetQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LN/lCHQwAe7Ya/1df0Rr56Nw2xhTWbNdc2Kd5d/YQEw=;
	b=Abvd1idD5oe0ASJLJyGZp9zMOmXAmacY1sknVugaLdEMphgtb9YiSKU5r6ueVdrnWQrs
	 1WER6URlE3RzwidZStqkJ8UMKP3B9Mi3hZDPCkzx3Hw4qpTmUgqYqElH2fzYqNo7GSY82
	 wxUuyxtshTY9iOTrcORx3WJFUjVj4yT4HctaIUp/g57ucKqNkAPaVbY8cKVkGzAxPKZLE
	 RLpesxPbXNzo6MrBRe6IX2eQXfYR8YayV35KDHTYyeIUl2DgTtCKfcLygo5XUGSb1/VS4
	 nB3m1SKtGlWWNi1rMtpBcQH40cuY0WyACD1xC+9clIMYaI7sUXN6hZ7dAVaOD+8YHFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MLZhbAOS;
	arc=none smtp.remote-ip=209.85.222.50
Received: from mail-ua1-f50.google.com (mail-ua1-f50.google.com [209.85.222.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45DDA606A685
	for <driver-core@lists.linux.dev>; Wed, 30 Dec 2026 15:12:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45DDA606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MLZhbAOS
Received: by mail-ua1-f50.google.com with SMTP id a1e0cc1a2514c-9a3aee48916so2725109241.3
        for <driver-core@lists.linux.dev>; Wed, 30 Dec 2026 07:12:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798643523; x=1799248323; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LN/lCHQwAe7Ya/1df0Rr56Nw2xhTWbNdc2Kd5d/YQEw=;
        b=MLZhbAOSY8Ijhqy/MESAFjI1gIsnwAxGb28XI7XYTIl7092rbCxUZlJHnKV8VK9wU/
         y3O2na5cZ3NwxAsU1X+q7nHJ5QAwRKsxZ4lt46xE5MwCXt3Qgd9fjU5pcuKm8qXIKox8
         NCXmKd5T5VK4JnmOAq1t3pF3xzG+a6TPRHl/QPaeYZVoHKt0uLem8q/tp8EBMhKWcsl/
         1JEu6+DCMHp0EcEAEYV1UtMBZjW9a/vQdl9p4GSSxIyVJwFbjOE6s6pXGWoJockj2NXy
         7oD98xll+5S7zamHdjZ6FxhqeqopRGk8QxZGqPaZPlB1ILU7xwuDo7eG7dWAKN6YdOc/
         Hz7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798643523; x=1799248323;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LN/lCHQwAe7Ya/1df0Rr56Nw2xhTWbNdc2Kd5d/YQEw=;
        b=zp9IKN3Lvk1M5/6NmLyqNGiw/a3l+4E2+kNNwDIFyuF4HrnB6d4ophtwYUpgknA8Ko
         FkEDKtYgINZZqgqAdpYYjaUVQSoxFcA9Wf8URL+x8p59bLeZMZ5VyfoFfuUH/ETsnned
         g32PlDkHOXSzj6KWXE5osVNos0PoUzHf6xVStV0Jg3R0EglsyaT6jrY1WyIGUOzIdKHG
         pkEBt60PmzS1MNhgy5VXb6j2Zt2Rlnc/e6k6hv6B/Z+V9zJ7zweSBSQ24K8XxhypveWd
         Vr/rO4Tdf8hqduYbVNFX8l4n76tIVNTNvEmIVcm5WdYKK+lz0aflPAXIUoV7CVEQv91p
         JZKw==
X-Forwarded-Encrypted: i=1; AL+hErFt5PZglAN2yNZcNH3gyTIM1p50vV2xqoyKJFU9JaGI8pcerwNVQr4ekjvbYLgh++tCifiMWHXSltVB2g==@lists.linux.dev
X-Gm-Message-State: AB4q+uH3HckcuJlalur7JFn0G2tUHIXa7sFVyxJ32k5DzSVrHA2eX/fS
	K9yEJ+PiKvuKRqv4rhyrJA/C7WaSaUX9KJqqV3B0wlzLh/aYiPrZVmpo
X-Gm-Gg: AZFdTZea3nvB3mlhw3n8MWgYC6ZbowmQefSHVNbDeVx9lYFzY3Gr4ULRP5xm+OBgbnm
	pdiOjR/RdoLspeNRnRy8nV+lMTPgHknqOII4HOyysNJeq+Gjb8BiJqrVXi1og0GM11wMjVc6AZs
	p21+Zw7M2byADIg24xLLUnKketR0X1+Exp4nPDoBS2sNThtOuZ+8mEH+oTmodkPkxOhhgZ8rC/8
	DyCp/SkwFqm4tw2jursvdkv4StZaTFlQMwlCjakNVa7dog4zLjjYwziCi/SnScyWsqEU4b+C+1w
	cpP5Hm8cryoKcg5A406JOjOGJQRpXhB+OWCAhRfy0bUdN7mxKC4Liy/qMFuQCREtP3pTBxrZcY9
	TZBPfZdppALN7cUQUEOWMhxM+XJ7BJ+WvIPfC81Vu/aWeVB1phIdAu1aAy2v7Cmp0+3wy2iEXBk
	Gyx93mwrMsWma4Q3Fmf2yGEWyX6CGBV1rZaF9p7W680xxKfR7/u91wTgIGuoHhn0PHWWyfbxWKK
	TdqiKonf40kNI3ZEyRVM8qAp4o+AVNCpx4ZstxmhnJe6UVM9Xie5/PBVcuefjBeCT++/aaEYsQ3
	nciozvOHVvLjkTfT1FcziMlbuLvfIgsEdmuz8FtGf8GRfyyV6xnNzHYf+hYz/73j4tbAmuYi8/e
	EcxhnQ+LoD9GX02E5S5k/5S3WWHQmOie7JRHQIO/FGRr9fbIkY2A=
X-Received: by 2002:a05:6102:3912:b0:7dd:7b87:2140 with SMTP id ada2fe7eead31-7ddc010e2c9mr8308127137.37.1798643523062;
        Wed, 30 Dec 2026 07:12:03 -0800 (PST)
Received: from localhost.localdomain ([2600:4040:203c:a500:398d:593f:430:db23])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9249faef6c8sm221010476d6.2.2026.12.30.07.12.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 07:12:02 -0800 (PST)
From: Pengfei Zhang <zhangfeionline@gmail.com>
To: Rob Herring <robh@kernel.org>
Cc: Saravana Kannan <saravanak@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	devicetree@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	zhangpengfei16@xiaomi.com
Subject: Re: [PATCH 2/2] of: Drop the bin_attribute from struct property
Date: Wed, 30 Dec 2026 10:12:01 -0500
Message-ID: <20261230151201.75107-1-zhangfeionline@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261229225313.GA3522784-robh@kernel.org>
References: <20261227145312.71222-1-zhangfeionline@gmail.com> <20261227145312.71222-3-zhangfeionline@gmail.com> <20261229225313.GA3522784-robh@kernel.org>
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

Thanks for the review. I am sending a v2 right after this mail.

On Tue, Dec 29, 2026 at 04:53:13PM -0600, Rob Herring wrote:
> I'd like to get rid of all users of 'name' and make them store it
> themselves if they need it [...]
> We also store 'name' as a property. We could probably just get rid
> of that

That would save a good deal more. It touches many users, so I would
keep it out of this series, but I can look at it afterwards.

> It has never been clear to me when we would ever need more than one
> try...

The loop over the names is gone in v2. I left safe_name() itself as it
is for the nodes.

> And we should probably modify the node names rather than modifying
> property names.

Agreed. v2 has a new first patch that creates the files with the names
of the properties, and only nodes are renamed.

One case is left: a property is added at run time to a node that
already has a child node of that name. Renaming the child then would
change a path that may be in use, so I print a warning and create no
file for the property. I compiled the 4369 devicetree sources in
mainline and found no property with the name of a child node, except
for the one that the unittest has on purpose. Is that fine with you?
