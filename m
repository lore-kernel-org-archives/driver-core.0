Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798393155;
	b=JosOlHV7Vsb4W1QZLwTKQS4WY8PjAGJ8Wq9lkGI2Q8zrE1LsjwtEeyRegEm2D2GoJhQX
	 oUHJbmMUQymynYe9dk6Nx4vJ/CUHKCbDcKe3CMfXLWtmQSb02LprIYsiNvfj+43fxi/7n
	 fFQwjXZI7ggFg//50Z72YzvNWyEmwEkYHA1h+/ZuJX+2/Gi+ME/RuyR0dOtTEfZmGT2R4
	 T6mQ37Q+HzmJScVpnatQ6dmZzoziXX6k27oEKF66bHRspSNrO2Vy+3E4eNh7WNsuhJjcr
	 9B4SQzwAuffstHCgagQgiyszQlh431SpkmuAtL/WSEdqjr0ru8QE1zsHKfKRRPDXFew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798393155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jP219PTXD/qXKIHuaCHgjv+iTw1Sx13ljmknB/9zAD0=;
	b=KTWjCVY/qVftkAibV1MVc8c8qsW7Bsa5FExstoRb9KyMdzniKp5EIDakBG3z+70aap+B
	 j7w1I0nTg7BCovNryxEJ6Wx6ViJY+2sym2MH1jIqdgGdJ6s0QCJqDpfIMO5gNAcv7MuJq
	 RzG4fskaRi8oTTR7I9iVDXCwfEaIcvtU/eU9HTDQZ70ZZay5RrVkGhjOhLoJlEoNqzZrb
	 Kw5KphHHDqYkQafWC0/+kWf7BUIxOzuy6vTVBtVrKt1RDfovn8Ir9A5uJnKBB4jSE3E18
	 IU/g22/BUnav1HcpWD6nnBrrInLq2lOJfMctoNe0VBeAmLTrMugxgtgohSjwEdcQPRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NFext1cq;
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3513D606A31F
	for <driver-core@lists.linux.dev>; Sun, 27 Dec 2026 17:39:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3513D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NFext1cq
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-56225046fb7so12284551cf.3
        for <driver-core@lists.linux.dev>; Sun, 27 Dec 2026 09:39:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798393154; x=1798997954; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jP219PTXD/qXKIHuaCHgjv+iTw1Sx13ljmknB/9zAD0=;
        b=NFext1cqBwgP3K8XpGLYU3NN5bcNjLsNoM+HNHMjNJpvIAj5CKAC5yioe2doTVxmpv
         CvIvfrnUUJYKN9fhW7jK7k6rP8/fyU4DZJRLkHk2EWPp/Fh6mJ/7WVgFgXOQB8JArx1O
         +PlKn/Ol1tG+q/gKIkKdQkRVp5qYrmXGWUSbN1O4juuldLAxCUi3tAe5KwSV6Gvlsmwa
         pGSAhgCD66B4CD626Dvf3gRNGxFfK1l2xw44XKYpOfDXM0RNgiP6zL6YpmZBol2hk6nb
         E6ekt9vHAp8ao3tUFMf8QX4aJAXlc4czhO/xgwe07VAuDxyF5q0iBJ0mJMFopUgu7W5J
         wPWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798393154; x=1798997954;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jP219PTXD/qXKIHuaCHgjv+iTw1Sx13ljmknB/9zAD0=;
        b=G6zjSjxEeuaEx+FhxSiwDYOw/XSpzQsjmVKNvl2JmdZ30tDuXgWXVNtfgMxcUNrV4q
         7B9KdHMHXUHbyPucVOXYK5HypJASkVVWRilOxqcTkPgFSTfNziypGYODDosC7g0OERPc
         RK2uOkywm1xJ8Cyh7L6U9zvFul3PpftNIB87CZBbxJ3GTn53ToO1EDhI5RXnnNpVsQ2D
         dG/dS9SWPJaGUkdpI27terWY47JjJb5kflMd6t0Y3HY/HWSfJA8VSo9gdgdHtsBeuabL
         y7o2J9h8ADi4wGzFAumMzJPOLwE/djsroQ/PYiKbs/MqdRHPkPt6WUPMoKr2Q01KG2/3
         ae/w==
X-Forwarded-Encrypted: i=1; AL+hErFovkOicfNtnYZsPmHyuXT23BAh3+BMwTMdPoVbelNhSW0AQGJYE6Ogxp5d03vhjLZKDpYBJezshOb5aQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGk60gcvQqz1YydDkssoOp0UrbtfYTYtOtUX4AFxSuMDFwg6PzQ
	sAjp9UV0NUBXGgaYvf6ktbW+ZMB4pTnTKJ34NBqJycSRFgXp5tUQJ+SU
X-Gm-Gg: AZFdTZc8uNt0nE1jbx3D4tWNfkd1gHhaKTnEVaTZfmTgkF9DvV7ZAIB4MObIxvtZpjY
	gQDZahtgKrmf983wnzDrDw9pc1fKWw2HqduKH3CVUg9FrMcEWw8327HoCymSE+gTg5Os6nRGVJc
	FKIukT+AAhlM4jtuY83jobwxxgR6a8gi0FysvhuYk+sLwSADlyE286NTnKmk8zCefQ6fTQwgVbZ
	IoabR8f9KGwwGgcZ6bP4oJyswLyq4IcqJaYpc6JS0XnrKTE+uJONr8Y6tj35YEkIASmZg6h4yoQ
	5Xyf8X8hnzSjO/Zmud5mBBySnF6C3tzrMHhBATLvr7kzg+GXSBLn+9MiW8LgVjDUSpMNZUnYBSK
	6dtFiARN8mTase9aeNVqsyXRVkB9zJVe85VnwiVx6RSRIn8Iys4priMIriutueiRr24aG/eMWZI
	QzcDJVhzWtT1GSCRHwBddHwr5B/01iWFxKnHe0zc40cUChMORYkuPH5IQfNQD41CGd0q35nvuEQ
	b1llEPUrJ4Zng9+oOKfoPXvtpfe/JH0ERCUuVCiB4m9GFfOku4evAhKEUZ3DzubVOb2iLxvNMS9
	iHMy+MbekpLSc0J5oToS2ZTtFp2S4Q2GY4zSTFzTn4qN27EyENuf+dx6OLmtrE0GhEiq6+liklG
	qz8gAyvjtRq3jx1jog4aBYYU3vQzfrGSUYTLA2K0epDqjVHnx8hM=
X-Received: by 2002:a05:622a:3c7:b0:560:6fd1:f75d with SMTP id d75a77b69052e-5608f3d460fmr319619661cf.8.1798393154041;
        Sun, 27 Dec 2026 09:39:14 -0800 (PST)
Received: from localhost.localdomain ([2600:4040:203c:a500:1016:a66c:3ddd:3b5])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607be11020sm177494681cf.10.2026.12.27.09.39.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 09:39:12 -0800 (PST)
From: Pengfei Zhang <zhangfeionline@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>
Cc: sashiko-bot@kernel.org,
	Conor Dooley <conor+dt@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	devicetree@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	zhangpengfei16@xiaomi.com
Subject: Re: [PATCH 1/2] sysfs: add private binary files
Date: Sun, 27 Dec 2026 12:39:10 -0500
Message-ID: <20261227173910.20703-1-zhangfeionline@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <sashiko-outbox-289622@kernel.org>
References: <20261227145312.71222-1-zhangfeionline@gmail.com> <20261227145312.71222-2-zhangfeionline@gmail.com> <sashiko-outbox-289622@kernel.org>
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

On Sun, Dec 27, 2026, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Will sharing a single static lock_class_key in sysfs_create_priv_bin_file()
> cause false lockdep warnings across unrelated callers?

Not with the one user that there is, but yes once there is a second
one. v2 will have the key in struct sysfs_priv_bin_ops, so that every
user has its own class:

	struct sysfs_priv_bin_ops {
		ssize_t (*read)(struct kobject *kobj, void *priv, char *buf,
				loff_t off, size_t count);
		struct lock_class_key key;
	};

> [Severity: Low]
> The @read kernel-doc says it is called like &bin_attribute.read "with the
> object in place of the attribute", which contradicts the signature.

Right, it is @priv that takes the place of the attribute, and there is
no file. Will be fixed in v2 as well.

Thanks,
Pengfei
