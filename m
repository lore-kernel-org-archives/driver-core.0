Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798423134;
	b=MOQbfwIdIukPUSHsecEB9wLN6tpiSPbZjJ3i7dsJ0YVAhsL9U9kudrwYEWXoSdFjXpE0
	 YTMu6O964l+g49FNNrzNJmtUjiuDUWlA1SzBJ3Tm4E1wjsp0RR0zeldRJPuY8N/hw5DGH
	 /kXO0rwxHkq5J5846bJaWqslXuCqkveJNaNxUwRhyqyugap/Q7YTuvjPG/WUhRVfTrDed
	 3jw3mBEoxrJ8aiRtciQXf5I3EA9tbQWwSeqgHTmWfc0InmNWcMw2STGYoJqYNsfaWg2fu
	 Xd32mvNHbY33LBMzH27+QOSCXpWwATlb99Dn7UXiYIqY2dO4dD81byfJedyoA6Mhg6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798423134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ecdB4gCyqlKecVFtQqwH7undzxnHVE/IIR/Sms0EXQU=;
	b=42INDOHXUZP4tUDY+uvKt+4ELDbjnmMbQm+MqbAoQmY4wYhn/0wKGNhAFMBiGbMS0xqU
	 r6qtWWTuMo3J7LO37xBsPR69k4PSnq2ZjWb2G30XIp5+KA9VSpn3mMR9G1ZgnRfFVuLr8
	 bBFQcsQRPz0q7WosX8cQ+7W1KgsZIc+EAhRk9fmGVxxir0pFKWOm1OG3vM1Zu5zxJJ66i
	 XsTGhQ7eGmQvkq/wV4++LJ/M97nOJ2TqX7rVV/4c89K0y/Anewh4n8lIhm5V+wf5g4M3O
	 kILHrUVEsinioUdtwoMYClvThmTE/BzlBcx6ibBIm0OH4SHNY7s0j9Uy9WhZDy39WJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IEy90kr1;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AC1C606A32D
	for <driver-core@lists.linux.dev>; Mon, 28 Dec 2026 01:58:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AC1C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IEy90kr1
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-5608e3fb864so56930221cf.3
        for <driver-core@lists.linux.dev>; Sun, 27 Dec 2026 17:58:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798423133; x=1799027933; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ecdB4gCyqlKecVFtQqwH7undzxnHVE/IIR/Sms0EXQU=;
        b=IEy90kr1R02fIOB+qOPJqzzjnVPUcV86McTt4D2098dooxaBtoqYkY0ltaYdVGYR7b
         I3YM3cxzBi+BOwdNOE7AP78zBRFvSGHM1C6zM/aJOYRb3uauS0bbjU6QubiUNzuMAFy9
         rf4e4lLFk2N5p4gki7D2umPWIOL9U1gpu+Qfmgvum9dyWoAlxuXhNpc9wxEk0wNEQ7s3
         HVVymnkkhe5kjWRu4VDHHaOlcpfDxPlSFOz/DGlZsT5nVjkXNgoABw0J2YQzpCgrhowA
         6RmIK1rSxCqBVyhzXtcGfpmSQNH2Pt0dXNcYqCRVklkf6bKaGSv8vnxj3iB48unvw1LE
         RNsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798423133; x=1799027933;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ecdB4gCyqlKecVFtQqwH7undzxnHVE/IIR/Sms0EXQU=;
        b=DwXxoT2CyCh2Zbh+IzboorKNYuA6DR24J1SDzXAiyza0AdJk5KWQAPtD4af/nuWtqD
         XCg1EFyPW3lEEP5pCXIpU5LFNa1AFtFMeh5owJdLCzxuhYCFFR2Bu7fVhXYSMkDx62lZ
         R1o3KXlWKVy30KYvAayUnAVIQiWxfk9LMbZLM1QeJjVjRQuVvDCxvyg9hcWZaGKtt4Fd
         TY7NvmfLMVpi72SGo70ts1asDMCaONEGA361yK7EwcJ98qP/+e4rzd7tcZbu1/Me53Kh
         Oe7NLEJP07sk6kVJP1u3ze2EQC5iL1yo4eEu8xiPzodUrzteJVMhL6wUgMK6F+2JZWky
         22Kg==
X-Forwarded-Encrypted: i=1; AL+hErH2PVGGX5yr/Sd3zqhu52wHQvhyZpc5zvKwpgq7MSt+hYZ+HzmZ1ysAKwyWoAKyhJkuwb1crNGeuW4qQw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGslRYJC0OA6Exlt0CiplJilut35JlnpuCMIhcvncJ6IXR8RlTz
	xJbBiA2lIMLRJUyXBcwdHbBaT+33Z6k5bxSrt/eoGvhWTFVjrJhT4uli
X-Gm-Gg: AZFdTZeV/uUdJ+LhNXQ4Tl/X9hhCowU3SngmCmqaMDWdE3qf+z4jR3k3AUs8Y9MFkQD
	I4LdzwR+T1tEY4o2ye/275T4hbrjpX63k/s9oopUtWgmhS6AZ+wGuuacqiBByysO3HmzrvHcy4h
	pTG+4bAh5bjygL1ooF9vfN0Ww5v11NulD5PzO6XcsVX7ky4Gqaf7eiEsaonHETa3tuLp451wm6T
	8XcvQDVH3AANBQq9p95TSUNvg/Q5tHfbeoxu2jsuIRqlCKAKVMv34NF+3BIzt3mru6V1rpoGdbh
	wPUKPHbb/JbSXbkCFDkiinc9WEzsFme3LQLV+edrRiDcQj8bdGuoyORtbjEpHvGgB/BUUxHBKuE
	GZZAptgBONliZ/XdAnrEUEOMB96x/yX4aAXDgc03mtX6zsWb7+lu/svnQSzLJYNnCZHYuBPyJAv
	xaK6t1qPw0sIn4+jZlHk6s7biDfiEIwC/kh79eWD6WW0mV9rlFxGX/10Ak8xXdXZmnWkf9TwO1l
	lCbHucl2PmLLU85eik1FG0ndTVa07lGEHgWKmzeLEog/7QQWCCwKx4EuOg3mJmb0KSU2cyAlhtE
	X4PgFV9PTgo/Hi7Vo+uBPK4FlikFUqY6VrDBC6sGtiNMe4Nuq3ilR/faetuK/9cF95DVLNkxSXa
	izDcHuysrU3zXpzWWHGBOSfGrOcAUvYis1XnFjWcA0L5jLVuoGsI=
X-Received: by 2002:a05:622a:4c85:b0:560:8fd8:9375 with SMTP id d75a77b69052e-5608fd8a026mr295044911cf.41.1798423133271;
        Sun, 27 Dec 2026 17:58:53 -0800 (PST)
Received: from localhost.localdomain ([2600:4040:203c:a500:1016:a66c:3ddd:3b5])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a63cc22sm215812641cf.9.2026.12.27.17.58.51
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 17:58:52 -0800 (PST)
From: Pengfei Zhang <zhangfeionline@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Tejun Heo <tj@kernel.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>
Cc: sashiko-bot@kernel.org,
	Johan Hovold <johan@kernel.org>,
	devicetree@vger.kernel.org,
	driver-core@lists.linux.dev,
	selinux@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	zhangpengfei16@xiaomi.com
Subject: Re: [RFC PATCH 0/4] of: Create the sysfs files of properties on demand
Date: Sun, 27 Dec 2026 20:58:50 -0500
Message-ID: <20261228015850.64081-1-zhangfeionline@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261227145429.71634-1-zhangfeionline@gmail.com>
References: <20261227145429.71634-1-zhangfeionline@gmail.com>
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

Sashiko has commented on all four patches [1]. Most of it is right.
One answer for all of them, since some points come up for several
patches. What I changed will be in v2.

1. readdir calls populate() again for every getdents() and for every
   later listing (patches 1, 2, 3)

True. KERNFS_LAZY_DIR now means that the directory may lack files.
sysfs clears it when populate() has created all of them, and
kernfs_invalidate_lazy_dir() sets it again. A directory that has
been listed once is then listed, and looked up in, without the
callbacks and without the mutex. The biggest node of the tree of a
phone, __symbols__ with 1540 properties, on a kernel without debug
options:

              listing it again   lookup of a name that is not there
  mainline         116 us                  1.4 us
  this RFC         695 us                  4.7 us
  with that        126 us                  1.4 us

The first listing, which creates the files, takes 538 us, 198 us
without the series.

2. A concurrent readdir can see KERNFS_LAZY_DIR before kobj->sd
   (patches 1, 2, 4)

I could not trigger it, but nothing orders the two stores for a
reader that tests the flag without a lock. sysfs_create_dir_ns() now
sets the flag with the mutex held that the callbacks take.
sysfs_remove_dir() clears kobj->sd with WRITE_ONCE(), for the
READ_ONCE() in sysfs_create_lazy_priv_bin_file().

3. Lookup and readdir change the times of the directory, and
   kernfs_invalidate_lazy_dir() does not (patch 1)

True for a directory that has iattrs. The times now follow the files
of the owner and not their kernfs_nodes: kernfs_invalidate_lazy_dir()
updates them, and creating a file in a lazy directory does not. With
that mtime changes exactly when it does on mainline, for lookups,
listings and for properties that are added, updated and removed.

4. KCSAN and kn->flags (patch 1)

kernfs_lockdep() and kernfs_ns_enabled() read the flags without a
lock today, and __kernfs_remove() sets KERNFS_REMOVING with
WRITE_ONCE() on a node that is in use, so I think that this is not
new. I can mark the two readers if that is wanted.

5. A lookup miss takes a global mutex and walks the properties, and
   the mutex is held while kernfs_remove() waits (patches 2, 3)

With 1., only for a directory that may lack files: one that was not
listed since its last change, or that has a property hidden by a child
node. And a miss leaves a negative dentry. The wait in kernfs_remove()
is for readers of that one file, and kernfs holds the active reference
only around ->read(), which is a memcpy() here; it copies to user
space afterwards.

6. An update that only changes the case of the name on SPARC skips
   the warning about a hidden property (patch 3)

Right, it has to go through __of_add_property_sysfs().

7. The locking contract of the callbacks (patch 2)

Right: "needs no lock of its own" was wrong. The kernel-doc now says
that the callbacks must not take a lock that is held around
sysfs_update_priv_bin_file(), and that what they pass as priv must
stay valid until that has returned.

Tested again as described in the cover letter: the OF unittest, 55
million changes in 5 minutes against readers with KASAN, lockdep and
kmemleak, failslab, lookups racing with the addition of a property
(0 of 3000 miss), W=1 builds for arm64, powerpc and sparc64, sparse.
No reports.

[1] https://sashiko.dev/#/patchset/20261227145429.71634-1-zhangfeionline@gmail.com

Thanks,
Pengfei
