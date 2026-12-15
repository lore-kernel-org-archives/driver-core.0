Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336045;
	b=RnVefMpIDypY+dvrOlk9bBiTlGFaqH+iG+OTpOjI3qOWDgk/dPNqdCp9wvD/gBSUpokz
	 k5DPTsW9jJMdCb+0qpO2Cz9nNAsRhuGvQ7UZ3ETqOo2O+5vnOc70FJK0SPvtqpKeXXefy
	 0VKdhfFvdjlzxmEvg8Eos3vhysMx2qzHr53A48EI0rnk3lvoEO54cz/Vzi1MCs0JGm0rk
	 grdCUcuY9xIxFOQASYt2Kpt5y/rLmcfMX074GERuTFEydlFDcpUr3rmdz3ee1xzmrTS01
	 b0tmiaWFKupnWL4Y7+woUvnjzCxlcL3h3fFwII/a9A3O3TOzOK0WejKZ4ZDeZEyDEbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=87+bl+wx4SvOsYmG9r/zFdvgprPmwT23UW/7Ac9smtw=;
	b=sP0FKxYeTdowlOZcro7+zmP/Vd7jFN3VDIgXwZT1fg4X7JDQ8cpgYVu8WVVqk7B5PUe1
	 Zy9eC9mQB6y5Ibt+gWpr3W79qzcVkzJ9lZXHklNOxDIgDUKAEhx2kboiAcr05mTYD4md+
	 NP0ksES2+IWcpdMB5BItPnD5Wwj/Ge3zInK1bJHKNx60TgD073GhyFLT0+YcnqjolCw8P
	 CRdBxPHZM+U56h1BJ1VTJXjoL2ugoaTRM4BZGfi6CM+HE1c1TCzC3/zOSnvCvX50eNKW1
	 2bViZOcFmYxwJSm0UYmWFPxIKYQZMvkmSRiOO/ieOjEHhzHxPjWY9L1QNqGfcT1xadQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mrXa0OPI;
	arc=none smtp.remote-ip=209.85.128.71
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com [209.85.128.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F051606A31F
	for <driver-core@lists.linux.dev>; Tue, 15 Dec 2026 12:00:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F051606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mrXa0OPI
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bc2948c6a1so4914585e9.0
        for <driver-core@lists.linux.dev>; Tue, 15 Dec 2026 04:00:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797336044; x=1797940844; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=87+bl+wx4SvOsYmG9r/zFdvgprPmwT23UW/7Ac9smtw=;
        b=mrXa0OPIgI7XGLpGiAN16CTff67a1k6vkZx/liUR/68bN8FJmL/Y2jgixQPDJNZL8u
         yz5mbioe+GWt0mJiBVhQl/tPhOdpNxZr2xnk2+AkPuNQljUN96z+a7j0yL29LQSTUA1e
         U61HyS1IOF41YUhGkVlBqj6K53LkUDaD78XpgoPS/Usi6mvsf4Z/DY6etTk79gN3N7sM
         0IjMZmQUx7xKJmsS3wi1S+iJk/XZBEw5lDDUmCSwNTevucY3Xp0SWARLsx6PQUEBymvd
         CVyJ8jLHv2YjDHYyzqdhX4QcTWizW8/1pzspgEWLk99uz8uvQ4S+R9Sga4GzRaL2hEW4
         ZZzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336044; x=1797940844;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=87+bl+wx4SvOsYmG9r/zFdvgprPmwT23UW/7Ac9smtw=;
        b=kFbd711J6PhlDiO6Bq8gaafceoT3rc22zjJQ3v7n5TUTHdKMUDqAKShWcdupCifgOV
         V4en2eWUOOzM+LeQEbYgoXA2NFxWbXga0/VBsEdw4KEgZpzkgYlQEWzUzw5TZLDJVs7c
         IvtIIiN9wBRPfz4yo3u0OXPA0YUqifXMJnVaLKKJQSUhChRooKfkWw5fi5MGtxBN8GLl
         UiPmH/ogP/YzEptamAqm1uf+TbhW7OVz51QK4gUaIgjpt9hoapn6WFtTSOicdTI79ZfX
         Vwo+418KaNptn/gW9FTT1u4dHqGum2kY4dU0StA8eqIn7zyljQc3/SFiKBYX010v5YE8
         s/pg==
X-Forwarded-Encrypted: i=1; AL+hErFVA725yLv3s5WIm3Y/bZumd4DgnF3bFEe7yZmKVtrZ+Dr9Vo5Rbeb5NZ8IPpa8xGrkGhefLqqnkkf1xQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGWpzc/2wU1JZE4GciSrkqAO4rbKQCfMpHzRG7iHobKQL+Q+sLj
	qPYbloE2AHB7FKAiwN9DfYIfXrzTEbtmK+BsEZd99B1kss4kB+E6flxpd9KBw8HDauZCBIuCKjC
	gXCxhax/PuYm1RhZjhg==
X-Received: from wmgp16.prod.google.com ([2002:a05:600c:2050:b0:4bc:1bca:b9c8])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:8b08:b0:4a2:677:ad8e with SMTP id 5b1f17b1804b1-4bd8c507e26mr35597635e9.34.1797336042441;
 Tue, 15 Dec 2026 04:00:42 -0800 (PST)
Date: Tue, 15 Dec 2026 12:00:41 +0000
In-Reply-To: <20261211-rust-workqueue-v5-0-c9f03cb01d5b@google.com>
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261211-rust-workqueue-v5-0-c9f03cb01d5b@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261215120041.2806444-1-aliceryhl@google.com>
Subject: Re: [PATCH v5 0/5] workqueue: OwnedQueue and ScopedWork
From: Alice Ryhl <aliceryhl@google.com>
To: Tejun Heo <tj@kernel.org>, Lai Jiangshan <jiangshanlai@gmail.com>, 
	Danilo Krummrich <dakr@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	"=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?=" <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, 
	Andreas Hindborg <a.hindborg@kernel.org>, Trevor Gross <tmgross@umich.edu>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, "=?UTF-8?q?Onur=20=C3=96zkan?=" <work@onurozkan.dev>, 
	John Hubbard <jhubbard@nvidia.com>, Philipp Stanner <phasta@kernel.org>, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org, driver-core@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

I sent another version of this to address bot feedback:
https://lore.kernel.org/r/20261215-rust-workqueue-v6-0-9143688862d7@google.com

Alice
