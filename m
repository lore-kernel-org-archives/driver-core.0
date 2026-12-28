Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798440660;
	b=21GVoXK6WfQ81QyTeX+2XuD05fU0/bOTP02rN/H9LsaiWzRAD8M9SUOX4Urb61kAb5sv
	 l9aCjFjchodbq5JWj1Ze+Or2OYjvIV6mlNZAJzRWYfy2JbZS665Zu+nxEqSICzZw+3nE0
	 p8RrNWWBsUlt4Hmr8VrbSoV8eCrAXPFhfK5z7bFthfpOTMsQfBPbfyyYiT37j50OIjy18
	 RO7am01YVNmyD203n75pZ3uGhrid7wYY0ztgscZDkqsW1Bg7KV8XeBqhhmQy7Z69ZzNJI
	 9v+a81h0vLSpEdtNIw6b16GULAVsVbaahzTPmK3vq97cQkMf2iOI6OSnEOf4ZF9nN1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798440660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=GR7DYffMDPgN/OdeJog1hDVnuwyCEZmqGO7edYtnCJ4=;
	b=Vqn3zQN4m4wKSy4JpNsIcjNsfFkg1oncIsBhIybzcdDVOP8BAjTtUJi+P+SrT0R4vn8q
	 /31jMzvoprdEewzyhA7JDB8pWXWrEVbiBzpxA9dbUMivj5dP+7iDcD7R62EzCEqrJkzHN
	 +yDa/QbHU9yiN66O2Ayn+VT+nZjRgrjAnDq6UX8bSUXAYn7A5HHAL1di9SrnzUH771ecZ
	 UiirT7+tK9RPWl6Emg7S12TGysGxRBu/Hyysbmp1VWiNUbwdmSTBCMJcLJg4us8MksfZu
	 nbX22q3/G/dvvAQUX53ZDlv1LoBQpEHndF42/x+cUzPXOIWYQh9JPBECV7IJKk4An7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="oO/D6EzJ";
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42B2A606A31F
	for <driver-core@lists.linux.dev>; Mon, 28 Dec 2026 06:51:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42B2A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=oO/D6EzJ
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f7607efdb3so43934885ad.3
        for <driver-core@lists.linux.dev>; Sun, 27 Dec 2026 22:51:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798440659; x=1799045459; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GR7DYffMDPgN/OdeJog1hDVnuwyCEZmqGO7edYtnCJ4=;
        b=oO/D6EzJbvG4eCjUxUC/CSUW9qkTMRQzRAJOwhnVCCxVhUJNfc8km6sT4pqtuml1Rw
         CGcfzS+n3dvMUObiq6eit8Pd8qM2tJy3t/ioTgIlnI0CQTZlOjhVhC4AZ5vb8QT2PSz6
         3AXv4oTz2q32DFrtaMDNk+S4pOpccYXmlWZB9KYJACjyeCMcpuQVj2ReCGYycaaawoeO
         8ekLZZ9y34X98jzgbUBTeJKDMUDwzCk4o3EFA33z5QHAYjQHfLhMiuk6TihIpojxaX4Z
         6Csfmeumus85PONtN6ajpbGYsqeG/r5l4aypzXuHT+4AmnKprcZGdmPMCHTBln0GOrQ6
         FdGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798440659; x=1799045459;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GR7DYffMDPgN/OdeJog1hDVnuwyCEZmqGO7edYtnCJ4=;
        b=If+mNDaDEOZ8JZjIkQYj+ynPhEM7BjluXl9QDnq6288KYU7Nd/72CEMIx6ewkT0ULD
         rL7G2QZ4XgUFXLJDieuL5q/v5AORlgHAz5SFAxXus6Zl2FsGLCvDgDMqSubI4KzATSP8
         3bJsl4JKtISGQtKQDtF6gEeHnhAjSebbg2wbuXbkVwy3rQkLaTlq9L43AWfWcxVIbr1p
         kLH5qmI94KhT25zAkeAkkajPUG/U9p7pvOhhq15LjCg7ku67XRHvqCd+9fY7chuyFOS3
         GRlT6lkFnlok5kjV4StzQPZF+g6/ETtOY7OfaGN15KKS89D3LP9VKrBrlD511oIyDCFW
         7ueA==
X-Forwarded-Encrypted: i=1; AL+hErFlj1pry8IQdX62sEWqm0svn/0RwU3aSzigyK7lMcKI5anJk6Wtt9WF3vy1TjP7RUZVRgd7CR6lI17Oag==@lists.linux.dev
X-Gm-Message-State: AB4q+uFWRaqXOsHGjGzyEWiKiS4Y9nx9v9ce+h3mvocZlH0uskMVSost
	QyoW2ULa39Z6fZoLH089vlltjMArqX+ZsDxaBy/DcDvsqjOtA6OGVZFpA9K9Xd3ZuII=
X-Gm-Gg: AZFdTZf3tz7QWU8e3zoCkDgbGW4n41NLAeF8NiAYI6mrfqi5vwpN+o47CWIx35nr5Om
	5d8HZa5BxWc4RcIu+PF7QPvgwQpeci9d9P98IKAxN9NjNcYJjDpERAyGyTYoIJI7KT5P6q2ym1f
	127B/Lhingk/b4MH7fBCT3dpvotkhNCUWTg+wRSinYLtzN1/yX34b5KzbU8aq26VlwUFbQmCZBb
	lGG03Y1afANog1ryIgVXPWL1VFkH1OekVtE8iOo5g4HRjaYfXgHShizuChrJ4zT09wZesq0i7TR
	6ZOkgK2AbmW3zX7x3F4Oeyll4B4ITNeQOd3GZLgzzW4/f2nXMxaK4XdQAzR+4ViHNsJF1I4W7gA
	OqXZw40dd3o5+RhhZirZbQ2YqFYT6S79V9N0pZa1zgQNzIUFmJ5E27fVj++IjtxJOvKTAZvaEDp
	NML/2TABoQ+sLgRI39i8IQnYgYDm2a2m26O7Wdy4QW0k3aXZ0QlCjLSZsCSZcqoJaKbp15s2oqQ
	TxFkC3/0YwAfxj83ADomEVR7+mUByhMp163TuFj0FoQ9h0W2SoJZqvY3lyIA+w5klpWEchFhknS
	gt1kkT/yfCN/ZsGIxm0Mn3HKJuCOaEqXL9r9hbZ0kL5iuuHN280=
X-Received: by 2002:a17:903:3d10:b0:2e9:5829:9b48 with SMTP id d9443c01a7336-2f7722fccf3mr162267665ad.20.1798440659178;
        Sun, 27 Dec 2026 22:50:59 -0800 (PST)
Received: from localhost ([122.172.87.76])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7fcc0bb6esm35499335ad.4.2026.12.27.22.50.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:50:58 -0800 (PST)
Date: Mon, 28 Dec 2026 12:20:55 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Ananthu C V <ananthu.cv@oss.qualcomm.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
	Pierre Gondois <pierre.gondois@arm.com>,
	Jie Zhan <zhanjie9@hisilicon.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
	Lifeng Zheng <zhenglifeng1@huawei.com>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
	driver-core@lists.linux.dev, Oleg Keri <okerixx@gmail.com>,
	Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>,
	Christian Loehle <christian.loehle@arm.com>
Subject: Re: [PATCH v6 0/3] sched/cpufreq: fix schedutil's boost frequency
 handling
Message-ID: <azIGzyfdtjXxbIgA@vireshk-B250M-D3H>
References: <20261224-schedutil-boost-frequency-handling-v6-0-25e79e59ffb1@oss.qualcomm.com>
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261224-schedutil-boost-frequency-handling-v6-0-25e79e59ffb1@oss.qualcomm.com>

On 24-12-26, 14:33, Ananthu C V wrote:
> Ananthu C V (3):
>       cpufreq: fix policy max not returning to non-boost freq on boost disable

Please send this separately going forward, so Rafael can pick this one
right away. Bug fixes should be sent separately.

-- 
viresh
