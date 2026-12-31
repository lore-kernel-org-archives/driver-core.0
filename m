Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798713416;
	b=CLc5hvwY2OFWQXIW/QFGQELXzKQ3e3nDHaDw0PTEbVwZQxtSMTVWDOF7nWv82DKj8OSZ
	 3F4CwidD6SU/4vGqPDWs//8scXx9iIpM6ZkG2MM3SOAfz4BTUBqxrgashS8m1nzFsPJc6
	 XtWerP3PTTpRTRGRW412idbXqfJgoQBDzbuwPxiqh2gv1050gDgSUXXbhD48z3YtPzgv7
	 CQFWD7cgoQEYe45khgzYZ20WPFTJUBNpTrgobfGp4gGLHhdaPne81w7ARn+mN7Wyp3GM3
	 7gAQ2AN7VsTjWLk8wGLS6SPPzhKLaisW+KMWZBBakgKKiIKllFGPJGBZYq2grLdVszA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798713416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B12f9mY7sT27kJVWLzaXhYs1+ukB4b7YkeUr44a79As=;
	b=nXbzwmLUxflRxGkdIjWuLJU/HfFSX7HGUIgB+Tr0trZYAIiB5LK9bJuWuaErpzH1adcZ
	 vkiSwQkX3Nph1KrFvFY6xfsxSsK6S2qkDF8zEbfkOOlOqszAThLg0VljE67IXxyK0DOoZ
	 0ADJbu83/m/iMkg6CLn+2Tv1FfYux30AjlhoH5OI324UFonTHiPb1PMf6rxH+wJ8Hfn/n
	 99R7qB25E1bXFSRvKmYDCo3C5qrUlHCSUFcGqFJUgzYgbT+mAepg/QCFOvvByIl0ztmkP
	 qCw+Thunr6Q8yh61R61ts89eGXdb9lpy74mVBZlp38bv4qFnnw+aOScMOk25YLPjeqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XXKuC5MW;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24BFD606A31F
	for <driver-core@lists.linux.dev>; Thu, 31 Dec 2026 10:36:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24BFD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XXKuC5MW
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-38aa1aaadeaso1869985eec.1
        for <driver-core@lists.linux.dev>; Thu, 31 Dec 2026 02:36:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798713415; x=1799318215; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B12f9mY7sT27kJVWLzaXhYs1+ukB4b7YkeUr44a79As=;
        b=XXKuC5MW29uMtsaXJwNEqhnqpHRnzRAVALtoozRnAcuwHKMnEVZSH7PbqBqdZoO8Ct
         bah0TtqNm0lbdo6fVg6ArgBU8TkbiVCA0lygs2zuc7UTFukBSnQkKH3JfWQjSKpkuCXD
         jxSslpo1BphL0TdnX5sknnhMOjWqkwPEIzLJeQzAaRm73YAw/iJb56eV5Rd6ie1ieQJJ
         ugnMVWyhluVqftH6oC0bW676hiCtMjVicudHxPgpkg0f8LN4uhMUo55ZKjCYLKVpQfK6
         AhXXL3jhx52GccUBbJYAGviiGNJsP/xyG1GXkIBwfUAL7ObSwkzhLoNprX7m6MgqMf/H
         H/SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798713415; x=1799318215;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B12f9mY7sT27kJVWLzaXhYs1+ukB4b7YkeUr44a79As=;
        b=D17oScFbAorJvY8kkoe/+ZyUvfOfsV4iMu2Ia4msiDq/DgN9tQBc6f5lM+3NQZXIws
         JQikjg3bCUf84BFH16gxQM2C4pJUy698CLk94LTyh2wiOTku1LJ+DFqCKvv/G5dikrjv
         Qhfg1JsHC2UNDojXWLMKv86DuG9JG9afZrC80wB9YabBXX7rJyRiWMuaaB4ueFVdhHwt
         RnCZzPHH5tiEgNYNma0rbQKqEB/obey67LwkQ8TfuHjucLHWx86VpCxnFoS927D2VmgI
         qLamp1NsKJ0MJpDYQ8TUCgIvtc847TM+BNEkeyz+dFtHmMoOzYwKo8OJdypX3TwTpZOz
         FzoQ==
X-Forwarded-Encrypted: i=1; AL+hErEsUW4uOjU+9rouZwTTF25+p/YNXIg9YRO4zIG41k9BPtJFdu9qI7qLaPw/+dq5dtEZ0XY0XmXJneekfw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGnGK32YLuRGihueULw8ii6BCMqSJnBgeaOvg9tIQuaqQoZGRAl
	hnODYVkFt2mj45B3PWQwDk82J1OdfvLXqOUrLY8SZJVmlmXkJiE28OWR
X-Gm-Gg: AZFdTZdOXRBwMQ42CPbJcVfBh2MvVnhR0o7oRcD1O4t4HbVjVXalYTENoamSdd73+G7
	SNDpEDPBp+IF+Hdj5O9XbetrgX6pa1Tr/IOk2aAl2C/guRoT/aTA+IuI/H0eaqN9Tke1NJwXNgb
	njbN37JY9Qm3B86OoQy74A9fzM/TAjzhNwaobCi5YoJSah86yk2HqUxp0mBdWBLmohSjg515UJj
	SavkTOSQrwN3MOmt53CZcfybembqUfdyf3GCcIlmVCUWO2Pqhb8kyhIKdXpsDnnBn/+31q2prEe
	65xYfvuQEJRiNBDdCU6Toxj+VjdjOMmnSiCjmpWwgHRRONpXThyuUHp9chVWART32z0DYIKtz5t
	u7OSm4FyMFmDweTuhPuwYGpVMm7dCv0nytdUDVb2GmVzgdjywhlsv/0rXYckB06G2f0bUlz8doz
	Rhw99Xz7kEl/eLcPsj62nVe8lbpIbfjRq8R0gibUva7d8LyvAAM0YoQSl0W2qUkiJMB/0LdAVLn
	bdbCgNfH8gnRJC23Mbd6r8ioJxdQAbe+vCI7a8Qc5ssAk5mQ8JdGVFnPn37PA+/i7WAjsDHYzEd
	6sB5bs/WTJxfveob7azpkzrbeJgJ7rxj6eUQ7JoSmpqFNKg9NRHwMl9Fvw==
X-Received: by 2002:a05:7300:f60b:b0:387:4916:5f2c with SMTP id 5a478bee46e88-38b27958d57mr40216654eec.31.1798713414882;
        Thu, 31 Dec 2026 02:36:54 -0800 (PST)
Received: from fedora ([103.120.31.122])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm96117283eec.15.2026.12.31.02.36.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:36:54 -0800 (PST)
From: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>,
	Luis Chamberlain <mcgrof@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Ming Lei <ming.lei@canonical.com>,
	driver-core@lists.linux.dev,
	syzbot+e13826b05132a2315fc4@syzkaller.appspotmail.com
Subject: Re: [PATCH 2/2] firmware_loader: Fix recursive lock in dev_cache_fw_image()
Date: Thu, 31 Dec 2026 16:06:28 +0530
Message-ID: <20261231103633.53197-1-ankitkhushwaha.linux@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <2026123150-dehydrate-litigator-ed08@gregkh>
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

Hi Greg,
On Thu, 31 Dec 2026 09:54:03 +0100 Greg Kroah-Hartman <gregkh@linuxfoundation.org> wrote:

> 
> Is that a real use case?  Or a pathalogical one caused only by
> misbehaving root?

this bug triggers when memory allocation inside async_schedule_node_domain
fails, and then it does firmware caching in caller's context instead of
scheduling asynchronously, causing deadlock.

>
> > diff --git a/drivers/base/firmware_loader/main.c b/drivers/base/firmware_loader/main.c
> > index 7b4fc4587492..f11a14e9f4ec 100644
> > --- a/drivers/base/firmware_loader/main.c
> > +++ b/drivers/base/firmware_loader/main.c
> > @@ -43,6 +43,7 @@
> >  #include "../base.h"
> >  #include "firmware.h"
> >  #include "fallback.h"
> > +#include "../power/power.h"
> 
> This feels wrong, right?

extern reference of dpm_list is defined in "power/power.h"
header, this is the only thing we need inside
dev_collect_fw_cache_entries.

> >   *
> >   * So use it without `dpm_list_mtx` mutex held.
> >   */
> > -static void dev_cache_fw_image(struct device *dev, void *data)
> > +static void __maybe_unused dev_cache_fw_image(struct device *dev, void *data)
> 
> Why this change?
> 

device_cache_fw_images() is only caller of this function.
which i replaced with cache_fw_image_for_each_dev().

this is dead code now, but we may use it to create firmware cache entry
for single device.

> > 
> > +static void dev_collect_fw_cache_entries(struct fw_cache_entry *fce)
> > +{
> > +	struct device *dev;
> > +
> > +	device_pm_lock();
> > +	list_for_each_entry(dev, &dpm_list, power.entry)
> > +		devres_for_each_res(dev, fw_name_devm_release, devm_name_match,
> > +				    &fw_cache, dev_create_fw_entry, &fce->list);
> > +	device_pm_unlock();
> 
> This feels wrong, why must you do this during the list walk?
>

device_cache_fw_images() was calling dpm_for_each_dev(), which
iterates the devices from dpm_list inside device_pm_lock,unlock().

basically cache_fw_image_for_each_dev() spilting dev_cache_fw_image()
first collect firmware name entries from each dev, then schedule
firmware caching after dpm_list_mtx mutex is released.

even better, we can do something like this

cache_fw_image_for_each_dev(){
dpm_for_each_dev(&list_head, dev_collect_fw_cache_entries)
schedule_fw_cache_entries(&list_head)
}

in this case we dont need "power.h" header to include.

Thanks
- ankit

