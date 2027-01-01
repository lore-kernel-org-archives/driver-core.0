Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798781923;
	b=fXadwXUoygREBjh/JYknbIkQ5MBRPRhN2GhQAFnofhU5xr2ar2ngfS+4aUCRyPVIYoNR
	 YAyJUEOBgVEVN/eLE9evBvfqoXxLPN+hOW4LolaZLon7SozF4gX6RuSllqe3EZSPLbNqP
	 eg0GVFeta3EB+m50JUq/3JokpVRBX46jEWL4MfUDJ41QcZ0rxO9OO6CSWoZZs8UzTR3yz
	 aqz7eJbWneZJ3EG1OnbQRt9oGGrR17lMlJspx75RZj1+hyGAOYa1KKZm6uEXAuuFxPcTR
	 ZwxmKB+BTdvlafuzLs/ii+b6izc+iGpfEsMttN7XXX7p8ZB61LC/JimTeZVl5NckOlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798781923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NwrSVqommuncJY4PQCdjfSvwpVhNtqiNw1R5UR9qSGA=;
	b=MfVfeodj0jxn+FpJPEojIEU0yVSmARTMtOTAAOFQXl7nxOFoG4yOz9VM7mKSCb1Zjoj7
	 zz1JjUSrHhDSxOa/oBWRc9OU9jbnEihv7bKRTgzoEPRQyl/7tBDm/Q6g+HX51LhWZRhzq
	 2UyQiH+VsT0jpaLh51lYWWMKqBNcIOw/BwYnS3bMz4deJItxSWD/dcz5hvmVvFPJr5We+
	 9zglrFtATISOFshRVTxhSA+TwLTwXictBXZuepQ80GcP1488ED3fwFEXtCrIHZ8JhMKsv
	 iVcDrQReN/dsx6YRA42PDe8L+Dnr2PLyZoQRGkNV+hO4lbWpQGeGyJ8dLo844A0WlJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=modtQqI3;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FF79606A31F
	for <driver-core@lists.linux.dev>; Fri,  1 Jan 2027 05:38:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FF79606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=modtQqI3
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-38aa1aaadeaso2073970eec.1
        for <driver-core@lists.linux.dev>; Thu, 31 Dec 2026 21:38:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798781921; x=1799386721; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NwrSVqommuncJY4PQCdjfSvwpVhNtqiNw1R5UR9qSGA=;
        b=modtQqI3tciwkqYsyApeh34bPscP7J+3uNmlESEyG/MHGp754yI05pEH9fw6uu3qAt
         /UOmCeMeHIf3PV9vx17ol+CtbW1UwBkx8rqoubSNaAus+33WoPRaYioK3ImSaCZulcV4
         hHVYSWiwBRf6/u1PtVBFnP4Y+iLIq9h8yjJhKghRUUs6WZnfKMi7lHihorSIDrkY+I8I
         OTivO9oLZeJZDi5sB+wNZC7phsdW4rhX7YFnQuTj0rZEFSmckQQJ7uNbVAXa/wBGromW
         aFOEtv60C09W1QJ/z5Rj5c8rDYoVFXE2EB0fjwEiDh3AUmH+XH213vFDudeEvF/LI0dD
         Ojdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798781921; x=1799386721;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NwrSVqommuncJY4PQCdjfSvwpVhNtqiNw1R5UR9qSGA=;
        b=L/9rXgMnN0ALV25FW6pPUEcBCz66P0AyR0yAN0b0ESIlhPjm7Ihk004e+0oivIP8yo
         zs9otefa+lfbP1zKq3+hIca1gHvkxoglmSb9pNYMXFZMZ+dJ47CIhiKpLJwBDIQgoWU2
         77VUbOeJyotcdff38zLRPfVJxwQ5MYdm8DXfQpcpRWwnnN8r2KUSTxNBElq/1MN7Ph/B
         PaI0ZSgaIOO8Wtv/IjMuKAByg5oEFp+UbV4qwTl+DI10myxaAcv495mlRHe5T4lDSdGQ
         N2XmyxG5jFSu1P+Yjw1w0TjWs/ti5sz+ZXuq/CInZkE920N025/gBn0kqgjjVij9LrCm
         Awag==
X-Forwarded-Encrypted: i=1; AL+hErGp0J98dQrzxoW5Ef1EGNRdVO3uQkkpwIqiVPtVjIVZt4CZ/GtHLWNeNEdWiEFVx+3u6v9mNEgFKF/WVA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHAUjJ73jc2EZViYioEVF18pFbeqGJ/9+fgLn0hE2f4h3314VYT
	lptX3us+Cs1VgbJzE3t7mt07DLZRWcStnDJgv7x1nzcWjSmbRS/mZUqf
X-Gm-Gg: AZFdTZeKz+Hf7IkDGMw0eAL4mVgE5L9c2Gj+4jro7JtdSOxMFXbEVy/zv/zmvH3ft+b
	7WzXUaUtB/3Urem6UUjbiFNBt88pU9SWweo8ReXJ787diGEWvxZVE4SOHKVnomxUI4wjF3+11G8
	BUfOMEABFzHFxTV4wuyHy0xL5cxn+GB1R0GfCLSzQY1HUasuIdoJjoheYNfW7pb1gtUJOQaIMfN
	0ZJNJccQPi6HUJYCShmaiHqHBCO+fFN9CDlSfb3/CYNKEqBSwzEtai8Bkb7PLPwX13mzPssQD3z
	/SUBvzdgaD/c94Nrs7m2JC4wjk3UML6l5BuM4kVBYo6NpKFhlzVcd68cP08kNYtBUOZDZKKyQ/+
	VkPEvxhXvE7MZMTnK8qGnOtdph7pmSqlTN0OGkOema1wJ6EsTFbmKSYi1ul92sPyeGzoH1AvSYc
	NoFYVgfjsGkiL1Qa6OnLvo44EppINw9APVMP0jl3F3Bouh5doccs2cP44pq52IXACWKEjdcdMPe
	9ikAh/LS54xSwILypD1NfcQhmHUmZ6U7u2JAGnOl6CsMHUUIb3U2W/EOVe6E9WU78dIniN5fsdX
	p2dRA2pKpzMbJh6Iuf5Bt8Y7RQHO7ySRMgSqY5pHOaCwg057kXc+15QarA==
X-Received: by 2002:a05:7022:b186:10b0:1a4:4194:fc04 with SMTP id a92af1059eb24-1c9b96c9116mr29276920c88.28.1798781921033;
        Thu, 31 Dec 2026 21:38:41 -0800 (PST)
Received: from fedora ([103.120.31.122])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18c351sm109161772c88.3.2026.12.31.21.38.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 21:38:40 -0800 (PST)
From: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
To: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
Cc: Luis Chamberlain <mcgrof@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	zhoumin <teczm@foxmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Arjan van de Ven <arjan@linux.intel.com>,
	Ming Lei <ming.lei@canonical.com>,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] firmware_loader: Fix recursive lock in dev_cache_fw_image()
Date: Fri,  1 Jan 2027 11:08:22 +0530
Message-ID: <20270101053824.156781-1-ankitkhushwaha.linux@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270101051837.150966-1-ankitkhushwaha.linux@gmail.com>
References: 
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

Oops!
i forgot to add changelog

changes in v2:
- let dev_cache_fw_image() to fail firmware caching, if system is hosed. (as suggested by greg) 
Link to v1: https://lore.kernel.org/driver-core/20261231084423.35096-1-ankitkhushwaha.linux@gmail.com

On Fri,  1 Jan 2027 10:48:35 +0530 Ankit Khushwaha <ankitkhushwaha.linux@gmail.com> wrote:

> 
> Ankit Khushwaha (2):
>   async: Introduce async_schedule_domain_nocall()
>   firmware_loader: Fix recursive lock in dev_cache_fw_image()
> 
>  drivers/base/firmware_loader/main.c | 12 ++++++++----
>  include/linux/async.h               |  2 ++
>  kernel/async.c                      | 28 ++++++++++++++++++++++++++++
>  3 files changed, 38 insertions(+), 4 deletions(-)
> 

Thanks
- ankit

