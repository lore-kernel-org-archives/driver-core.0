Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796504434;
	b=aGKyXMpFhM6giezSUs2RlmGZiXDFhnz1L5iF+VlQFbxfioxh8zO3xfbJhHZs9yuzg2sy
	 vzCMETTNYMMvm7Vdvh6TwFfHCbGw5LzTDc4GRqosKmcVsnlyj0yqveJM1p2j+MMI7G0Zm
	 QLB+seCnTQa6iRf7sRRRfvpJvag8Vs7FtRIWhe2j8RHj/dXQvBibHg0srIGO1AYTVActL
	 PoFIedoMh4W+qFAYwYbBOwkOwdfwIh8toBStrUjnQfv4AfFe9M32XVD3PvJWw++65motD
	 gPGm6i+hR4cEKUnL5Cj6osZb9Al+kT/id7qz9fps6jFc57GnPP3w/oF2LHzFAaHlgSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796504434;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v2SpbL+7T/uiHjQJvC+OHpwBHCXjI11gIc4WUwjU0Q0=;
	b=Yo2AZVhJsrM9TomroDH+iYuVNwpumabG9jD1Vbz/htbOXtE2zhebzH6tf6DBCKSAmLDb
	 ME/dvmJwcU1x07q23zNVB+boJDIzo96psWEndB8deTUJcymYRBnSVLuSU7MEZKAPRVB3f
	 iwYo9D8zf6NcDdy/GLx0D+4sW4bSamcOoet4NVaSWvDkR7kssTQC5U/sOa4+/hhKqOxHX
	 q2hyfZd2KluRiIgUz8sddJ50PDiu46J7ChrR2WbmRF3DzTeDTQBtNLLQW43zC3+QN3Lyq
	 VxYSGOMIv6MKQRnYDHcWZS7s6itwB8jtNFVctugKlQhxgAf6dUTaD8bMiEtUZ6O5UFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SJlyWejZ;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97D8D606A322
	for <driver-core@lists.linux.dev>; Sat,  5 Dec 2026 21:00:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97D8D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SJlyWejZ
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3874cf36e63so3040060eec.0
        for <driver-core@lists.linux.dev>; Sat, 05 Dec 2026 13:00:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796504433; x=1797109233; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v2SpbL+7T/uiHjQJvC+OHpwBHCXjI11gIc4WUwjU0Q0=;
        b=SJlyWejZ3bQ+s9GE42kWwbbgFCZX8tPEr/Js7QDg8i49vKaNTsVRn2YW7Z7WPD3iWS
         4EwI9GLBL0Gzcqhef3tb81LzN2KTuX4CLUgAnwFs6DF+N7zQVqq0i8qPmNuqTft6kbgr
         ffgvoJTM+Yv6DAtIuO2T5uJo3DTvb8pCX+Ds7GY5vpQOlRIuc477Pf6UjgUmZ5Pho4B1
         CkDfzebgmbM1CRI7MeNPZKHLaVTH+/OUXKwc0SO59xV6QMoLOkjbxqr5/csMkDldSrgA
         ThCuJSfSeSAzrKyRtU+kkLBIH6UshdDeVLI1GLPNtxcFmvO2FUw9DoE36A2S0QJR2ShC
         Da3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796504433; x=1797109233;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v2SpbL+7T/uiHjQJvC+OHpwBHCXjI11gIc4WUwjU0Q0=;
        b=wzBGGfAQocDwHJTX0ohNnu+wkEkdV6/oLoiFr7uEXDefdNu2MxdzqgG01SRIc7Y0hI
         9fh7xWvGUg7ISFok8Ut/zh6ktJnFVo7p8W3uAWmceWEqHsvPern04QUHMbXniaEOcq22
         AMuY0tyG0NM7QKnVljSZBYf8gsatv0A+8ud+mVX4HsdDC/DRH/dqeKTLKCtbAhDWpl/k
         7EuuDK2gbacQlPgcEPFTrD4kNV1ZO9UeHzj4lMZ3rcfgYw11HIgJBnJDTRdegLm4CXFU
         K84WFo4tgKAMkotPwvYiKwYBBHkLOzgWv27GWXkE55uKfVxr/WJWnIjyektQT/r1WY7C
         FnIA==
X-Forwarded-Encrypted: i=1; AL+hErG7/zh/5+UAY8b3BBPW/l1/3Olu6UV4jQbzg8BcLu9t52MfNOtwFLS4P0TwZdDiel0klRNr2KlEE1HqTw==@lists.linux.dev
X-Gm-Message-State: AB4q+uH54g4JetarZm1R0OsV6E3TfI2i8B9+cUVS9kIgVuXBMSdAN6PC
	8cRprkeHINzb/B62IpC053R8RO+cgJOS1l8h2HMfh8lJMpb+0pCqM3BO
X-Gm-Gg: AZFdTZeTD0Ith7PJXayc95GTFLmQyBq5wfFQZylkZzZZatpdTXKGO0C4Eqt0vsTa0XG
	p8+HYljYBrGUOCmgFF5f2orrNBFSUKAzerAtlRpNcfSIqOMbiectKJIil8ENSspFooMCdai2I/i
	gfJ+izYTwnxTzt9B9RJxMkh/7cTqUiEy/N0Avn4qTPKdBmhzE7PxRaJasi/B2bC4NoTL76XGiFf
	4W2ocsqqzbQWTUURj/zD3TbERkAeJ4yOEqN+7JpO8OZpd7uasMaizDUjBKUcQTP91ZbwpJWd7NF
	FbfYSyfxs4JtjwDy+QC5l0JtgPmBvDeEveV1qeD2yIhF+V1SdXnvNbNjDNtHojnLnuXh0102D7d
	5x9rKWqjikyoqJ6Ehf3EYyDVz+PNY4PG40R3ulQkTQqM02cXWHkZbfaDFvP8F686IFkrOJcBw84
	gd5z53B3BPN3nD8kxFsqUfiGjFXh9OeWQaB4HX2DX2+jo1HekBbWWx0jOhcVeKbKpkeRRvfQ5o3
	obYFXFjpIZN6lHICIpD8U6/ZH0Wot+RA1jr4ZJ+eMKXQoUaqQ7NFEgzcm4RSEWtRvjlsU/ZnpIM
	ZmnT5CsI53OQSs1HVkNcng==
X-Received: by 2002:a05:7300:104:b0:384:3123:a0cb with SMTP id 5a478bee46e88-3875216a3cbmr5843169eec.27.1796504433278;
        Sat, 05 Dec 2026 13:00:33 -0800 (PST)
Received: from cachybull ([2a09:bac5:49f8:372d::57f:56])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm31438235eec.7.2026.12.05.13.00.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 13:00:32 -0800 (PST)
From: Cesar Cibrian <cesarcibrian.ai@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>
Cc: Johan Hovold <johan@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Daniel Scally <djrscally@gmail.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	driver-core@lists.linux.dev,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/3] driver core: swnode: fix release with shared primary fwnode
Date: Sat,  5 Dec 2026 13:00:24 -0800
Message-ID: <20261205210024.16205-1-cesarcibrian.ai@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202-swnode-shared-primary-fix-v1-0-7ff23caaa1ed@gmail.com>
References: <20261202-swnode-shared-primary-fix-v1-0-7ff23caaa1ed@gmail.com>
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

Hi Dmitry,

Tested on an Intel LPSS / i2c-designware system, with the mfd-core
software node removal reordered after platform_device_unregister() on
top, across 10 intel-lpss + 3 i2c_designware unbind/bind cycles, as
well as the platform-device-swnode, property-entry and
software-node-links KUnit suites. All passed cleanly, with no sysfs
duplicate-filename warnings and no -EBUSY on rebind.

Tested-by: Cesar Cibrian <cesarcibrian.ai@gmail.com>

Thanks,
Cesar
