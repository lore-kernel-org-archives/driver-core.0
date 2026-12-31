Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798722734;
	b=XMfFCLGZj+vsc6/yuxRdpTcpHgcDdUMETuBZz2E46yHBSPcTbpqfKYMrw7NP2VuQ9i97
	 hdKA8E1ez18JCJN+4loGTZjCxoRv8M06ZdjeSSc5gTttkwy4sMoYTdqSTJ8rCZWxsqz5v
	 xezkwkid+I26xJwbfDJteWS1NjrTbFKIYNfG+aKREXVuvG7RH8Wj3tTewq+446ZMDp0I2
	 DZYvuvA9TOFJ5VqmUUZz/cbgFyh8kzuu94fbRQWeRMePYJIk60yI1WmUMtP6LwCHNFHu1
	 XkIQTGxxs5pDZC94ZOBuBtDXy3xG+bq13LwXiiGsyY0j+2x9YYmw70kwSMh6AM9/ukg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798722734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wVgB7Lzf/MhojSMjdqy2jiGa5NtqYuIVx1nbc+B7xFs=;
	b=hUvUBne5zfuYUUAxeLxMXdjBE0RzgRzOBdBcMOfltyz3hMo7JRqCEhzYAFzw8gE0ulrp
	 2q1Zk9dwVdRsqgNL2tk9yW/HJ7epviN1tkmzWTaCFbrLoo30wzbaLa70GcSNp7ygWr7Kn
	 VGAZCa/Eh3ReUB7K0ER2OVAGD0k/v5yAcYb01kjC25/MaOn/VEu7/sGzUIpH7FeOOB+Lh
	 w1E+ENEEwetbHRx3AslcaLnZuhj0L7e+Ptbe9Ykej0AwvSx8jaao/1CxblZqIWL9eHb5+
	 M5uuci71FP5tkSkshr7+76kq62xI3ncD1jkcs2ozexcaUhEdCrkXng/Lfr1///6OwTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RbjKmyWV;
	arc=none smtp.remote-ip=74.125.227.133
Received: from mail-pj2-f5.google.com (mail-pj2-f5.google.com [74.125.227.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C313606A31F
	for <driver-core@lists.linux.dev>; Thu, 31 Dec 2026 13:12:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C313606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RbjKmyWV
Received: by mail-pj2-f5.google.com with SMTP id 98e67ed59e1d1-3bcb3fd35bcso1991482a91.0
        for <driver-core@lists.linux.dev>; Thu, 31 Dec 2026 05:12:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798722733; x=1799327533; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wVgB7Lzf/MhojSMjdqy2jiGa5NtqYuIVx1nbc+B7xFs=;
        b=RbjKmyWViodUDWf7ahk7uK7qDnf2vghTx3eRsNgsQmjmB1RtX4m4y7qOK/f4tH9uJS
         wKcV5sjL84w/aSJsgGhl8LE8yPrEcNFFz1ADpCtLiM2qIVl7ps6KAsH2mdEGk4aUsnM/
         aBIL5i4BBvBETdZp2uGzjvj8gdCuZTCR6wctdlt3Ck+onCup4AMCPcEMboPfT4hg//Yh
         qbFTjIwpwuLN/Llbd3h5IsT6DM8PtTSPPS/9QUyEZLdewcg7H0nSKtog9Z2f5ZaVkpzt
         eactayUz7xTMjuYaotQJruaZsgnHk1q070wO9VFcxZiTRK7/STDVnxgQ5ToUjuoCdjXg
         Ar0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798722733; x=1799327533;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wVgB7Lzf/MhojSMjdqy2jiGa5NtqYuIVx1nbc+B7xFs=;
        b=cHzsnsxehbBXII/Cx4lzDhIkp2qeens0D/ng1/UUdEiqOHsxBhz0RSL3yn8WlXJF6l
         HLJdiHgiPjdwEyJUZEEPt0ZFVDKZe7kKA5RGXTMsnlbNwK/a59m81NqUfP6XLJcIvSWE
         rmzhtedCMg49pJ8QE3At0MAJQRlTamyK+3p3REgkm8pDfsadX8LrO7mtHJlB1Zm9AnLq
         NvmRftXd4V3LDHIklWRFfTbMnVBv9cqXbTVPOjKPIFVkfXlr8v56/NYNC3/QYx8Qpv8W
         JBeBy66BzXLQR04G4iERoImtH2vOuhbtpW0PMePMAH9DVd2Y0ZtRR/coyWJL/xHAt1Qu
         b4aQ==
X-Forwarded-Encrypted: i=1; AL+hErG6MBC3bjr1IUYbRuQ5ZtaeahRC6iZEpivU/GI257hLDYXsVTMsB9nxrtG1MWMFc17ZeVbDR9LdDwmf9w==@lists.linux.dev
X-Gm-Message-State: AB4q+uEDDbw1WJSTm30THcfkgLOMAofUZvbeyufD5yku+isJ3I6tiJwy
	HHSAHuqN2PPtpAqP48r9ST73GoMXN5SuMHXukWfRmtZmdBYtT1APzn2Y
X-Gm-Gg: AZFdTZdFdSCMJSkzkuPWY0cwARms1i9SnVzbPPM0CjRPlDVEHKUlO0j0VgsvTYDWpXb
	trq0QXOTCaqzGsX2ByGXzcm5oXeF4chnj6b6EZY2MaNr32/Ehqjjq6dmF1wcwcYL502jg76MBw9
	kQS9C481pe492hITk8v/mT7CkLmydCrmh6hVgf51E6hoaC4uXLexbLvGcE/smXKsCMN9gOelCIU
	LUZeWzUTO0Ga08tTvsyy1MQVbYnEYrJ4cNBjsAS1++A1hJ3gB3AgvHibv/XzJzG5o9Zfuce0vYD
	JJYHloTWI3qrT68f0rJrr4Gghs+FKoODIWz7wqTWHL6S/f7U0/E++Scn/Coxlxz50seyihmwTqI
	KZ0OO+EpDpSwYEGqHit56Il99noWbSZnaKQQLJYxl2rpquLplPZrThd4AO9kVycSt0vbMeOAeDd
	R+ym7qfkL4RkKtpvovZFUgEaHl012KV0doT0wbJOPyCzTjiVkLX3a+Qs6wOeCpD5f01XHhWfRT0
	R8vVSJ7UiriYvFdDl50AcuI/3bHIfQWpEvTteWVZJVtaWZj6oLQjMc/TQLySfd0LcwnXR7GiaYl
	pfhmVSKqumrBJsTpkWgNeXPhd56ZaGw7RLMrc/McHU+PaXQkbQIYnFXw5Q==
X-Received: by 2002:a17:90b:3cc4:b0:3ab:afca:1d79 with SMTP id 98e67ed59e1d1-3bbbb43f71bmr24934059a91.21.1798722733364;
        Thu, 31 Dec 2026 05:12:13 -0800 (PST)
Received: from fedora ([103.120.31.122])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4bffe1d94sm2274737a12.7.2026.12.31.05.12.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 05:12:13 -0800 (PST)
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
Date: Thu, 31 Dec 2026 18:41:51 +0530
Message-ID: <20261231131152.84794-1-ankitkhushwaha.linux@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <2026123100-unfazed-wired-8397@gregkh>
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

On Thu, 31 Dec 2026 13:04:02 +0100 Greg Kroah-Hartman <gregkh@linuxfoundation.org> wrote:

> Why not unwind differently if the memory allocation fails and just abort
> everything as obviously the system is hosed.
> 

what about this apporach
void dev_collect_fw_cache_entries(list_head)
{
	devres_for_each_res(dev, fw_name_devm_release, devm_name_match,
		    &fw_cache, dev_create_fw_entry, &list_head);
}

cache_fw_image_for_each_dev(){
dpm_for_each_dev(&list_head, dev_collect_fw_cache_entries)

/* dpm_list_mtx mutex released */
schedule_fw_cache_entries(&list_head)
}

it first iterates for dpm_list collect firmware cache entry name,
then schedules to create firmware cache entry,
now it doesn't matter whether memory allocation inside 
async_schedule_node_domain() fails or not :)

Thanks
- ankit



Sent using hkml (https://github.com/sjp38/hackermail)
