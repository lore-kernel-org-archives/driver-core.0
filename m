Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798914262;
	b=t+jO01KUsiAuk3Wc7nfAWzcGSYZHK+LgxXAfff8nBkR2PlHxBdM55zUEUnZ7oEalSY75
	 8b9HamDMbZR7DVktu4q4OR14qNGRHrwA57FGzznnEZSzsrtaV9LzDK/5i/9A+mfu9fIEr
	 kcRgTJJq3YeVcxhHyWPYHLquvBSaDvMXtlbQz2Nd+oC3He3qgRksvq1LlCywuLHUsWZNR
	 POJWPm+n3UsvsWpOf7ZS29u7aHgzFrEEvFC2qnF1UPS2AbQxRExE8kkBhkt0n9ZeQwnqh
	 4eAofl8bZrqipyFB4PQc3kzCGvzrEljfyrdKFM59+qqLCAIL2tek9QHoqiR+25dg+Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798914262;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fR5T4cRm1aMRUtCCk2vuutVO7E+JH8gaQ/SsIAC58Us=;
	b=42T8j3K91diKX03/TCWj2brHkNyqLgj+npgFbGf5O07LhfjxJ3IcNSjnTD6t7AWChUSj
	 Thp16LBy4TuX9JrL1ljBCSW/Gybt6rbSBYW1yBPwiQaPpZz8mQYpejHxV6sANp3usC3WV
	 FlAsUwnSM6wo2Qvjs3wRo4c2mK6WGU6sjNZH0c/7H3kYwMZ2JXamO7CKfKwx8+QmWi859
	 baVessowVwG/9LHDsDhdibmlhHC2+kviywmcNbcsq2JYykjQldQgtkkhPdqa0CQ7kdm1q
	 Q8Kg1c9zSkSAHJH73o+PLJhRKOBaDbNyjwz+/2gR2OPxVqOV+aoqXNIPhp12LyFEl7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N7wygaLX;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20BA9606A31F
	for <driver-core@lists.linux.dev>; Sat,  2 Jan 2027 18:24:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20BA9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N7wygaLX
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-38d75e27ae4so1516129eec.1
        for <driver-core@lists.linux.dev>; Sat, 02 Jan 2027 10:24:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798914261; x=1799519061; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fR5T4cRm1aMRUtCCk2vuutVO7E+JH8gaQ/SsIAC58Us=;
        b=N7wygaLXGV9CC6AlkAEdVEPd6X4aJGZ3Ag9IUVUG2HcCSEmrXmcGVkPNUFhI7IgLJ/
         dR/xMw0oqXpJQZ/w8Pj8JKRvu9mMXiRo9rrc63kBRRKTMhXbcMwagn8+xUCGSuwHsIpq
         qnqttTDGXwofPOML8HOCbPehXeauZrQivsjgLr4pS8G/TPKlORKpedAt58Xg37X1o418
         4Vduc9jexQY9fy0JwhvlXkUho5n3q8o61bvC/v3f23aCBP0wcsN+HfDa+dulFUJLlttE
         oLNo8ZkfDyysVRLRvlXigklPjrCaHowsRduloqLxV7OP8JDdA5kkDPr4uBm9jAHI+4oV
         RgRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798914261; x=1799519061;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fR5T4cRm1aMRUtCCk2vuutVO7E+JH8gaQ/SsIAC58Us=;
        b=XR0yLHfDqQimsYp+ODD2h48qPcMfE/GH/xm8vqh/CuYLhPVw4obNICNzM8AEQFM+pI
         U/p/zECNj+uxF1iEhyMiD0TQ7GqGVqH5EbMePTC85imqOfdOiq59cvwRshymRRcnVmY+
         /AJhY1neqs+tPtOiffQL/3gThBfxeLjwETjVuNcpyhJudOlX+HsMbXjzHPDj7DFsKHQT
         ZcYVtR4dozDXsrer1YL7/+vZL2jh2r0pKUQf7vdPsvTCf3kG4+x628+GjruFeWkKi9QN
         mNqNllD/8qmFKjJZLCv1dg62OKRRMGaUjyZd50bxWIzUDYhyyx2Rl1R8kVZKfTe5d9bt
         r9Tw==
X-Forwarded-Encrypted: i=1; AL+hErF4HteuBuBU1QDlc1afdDtOuLo7e11QXDigebE0h6UwOtF00669Hfq4V7dw3unkYyn4Glhy+dEBPxEm4g==@lists.linux.dev
X-Gm-Message-State: AB4q+uFLXAMGs2rkCnyavMT/LF6B3y/suVNWDW869lq3t6CSKHWibjGH
	pywOLj9YJBOjzjr2vPdOAJRkLbU0HnmYjnJxGg0VNFo9lOpEY9fHSy6c
X-Gm-Gg: AZFdTZe5kobHZq/NkOI9n06pe5VVW/6xg+OIAod1Vpbr1ZfWtfkEzq+vHRlfr0Y5f45
	PeTcqTQZTI9EkrGEL3dnvWKic6RymY17zxuFqtGKE4bk685XfEcKaAgv8MiOrUV3OJf+RGc4A+d
	Y41RJ/UKQLBYHIVrI8zR9mmlNgq5wdageSXIlmbmM46Xd181Ikk7I8iVjnhj0/2iQaJPIYPq3Qg
	cKe2wpS9fy3iTBpIKO7ib9gqLhmcvAqom1DaYwx0Ada67v4zwcELbEGDcd4XrG1cQPhcb4fX7pQ
	N8lUDNduRstmikg3jI+lTjXzo+hZ5mcMceahHm11fsKZHE0mS/Cy1ry8avaGCZWX0rUPWJdbMyP
	42yG8khAnx+MhGXWgJr9qHgnrsQAGSES682nq4Kl1ldEqK8AbUCVlo2Of4Qfka7Baq0v6BaAkJb
	/gRkGvmTahfSIeIlFpwGJFoG8rjJcmyNULyJdhx7Flyah8UpaDcJtIjos/KSBdrYBp16NdxwqhY
	rYjqr2tVFOyCuJTTa/AszoVhnQ40/DPQXbWNuxDGolN9Si0PttQcwqfBil2umXWn3F5pXyEUf91
	zkcd0hhgmnoEUwJzr+E3IUUlzYIcrAMV6hOF+J0bALVyHXmRUqpdLawEcQ==
X-Received: by 2002:a05:7300:818d:b0:369:5583:bf4c with SMTP id 5a478bee46e88-38b278fca2fmr60783910eec.28.1798914260818;
        Sat, 02 Jan 2027 10:24:20 -0800 (PST)
Received: from fedora ([103.120.31.122])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d372e570esm79426170eec.21.2027.01.02.10.24.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 10:24:20 -0800 (PST)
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
Date: Sat,  2 Jan 2027 23:54:03 +0530
Message-ID: <20270102182404.184194-1-ankitkhushwaha.linux@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <2026123148-copy-musky-4d8e@gregkh>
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
On Thu, 31 Dec 2026 14:16:54 +0100 Greg Kroah-Hartman <gregkh@linuxfoundation.org> wrote:

> On Thu, Dec 31, 2026 at 06:41:51PM +0530, Ankit Khushwaha wrote:
> > Hi Greg,
> > 
> > what about this apporach
> > void dev_collect_fw_cache_entries(list_head)
> > {
> > 	devres_for_each_res(dev, fw_name_devm_release, devm_name_match,
> > 		    &fw_cache, dev_create_fw_entry, &list_head);
> > }
> > 
> > cache_fw_image_for_each_dev(){
> > dpm_for_each_dev(&list_head, dev_collect_fw_cache_entries)
> > 
> > /* dpm_list_mtx mutex released */
> > schedule_fw_cache_entries(&list_head)
> > }
> > 
> 
> Test it and see!
> 
I have tested the changes. I think it fixes the bug.
I have send a v2 patch[1] also, considering your earlier suggestions.

[1] - https://lore.kernel.org/driver-core/20270101051837.150966-1-ankitkhushwaha.linux@gmail.com/

thanks,

- ankit
