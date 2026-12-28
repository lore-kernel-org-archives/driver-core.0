Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798441014;
	b=3QOb6VQCxjAJ/JfcUY1mtHH6TkLxTXjV4q2mRTiSrCpQ/32QV0V1WGZUHqVneCvyojwo
	 HgmVf0KZNrsQ2HD1T5om+RtAfeb/gGSaU4UGBs6CBjJ6nOcCxmBSfeyRMR2eZff4rPNmf
	 Bh/w8KYNvm2jMsbJHMJhgXfQRA53q/EkNtRAPlAO5T7owT2iA2G8CnIjgTIaAEIIx0UJ4
	 hS/jvVkj40mo+F488djQh/lKe66Xsuvod+lAp6G1kamNFPG9Y3hUGhbBUgnVcAFoFPvyF
	 v+OR4z2C1i7HVPj1rDq4sVVcZMerGMaSCGdOhcdP42BqQx7dsRXbBIDj8jXT7GD+m3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798441014;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hdrcrwsCvVNd3slohF0CsAyJNox/46Ih/CMot6CbceY=;
	b=mf01GYEFI4sBIPvzQrD7gX1j341agGbnzfC5vJgSB52fa+VYmOAh6gIaREKRQYgor+Of
	 aC1WY0N1t00bLCTB+55sL7qaXMOvpplfoCRgqixbpz3Ti9/IO9Y7+XFAxruhqpQSDHIPP
	 9GpgkZM7YE/aZvvHtr7BFvGJOBwvn/aA7WeUZyexOqKTgpdyPqOOsfbhMvwRprlExh8Un
	 mYX67XVhUfsMmU9UVQ6ZOJzCK0g5Q1+7/+xgMjftYAzSbec87JMLOk/IqsL+/4qdjyay9
	 gxVrjH5i1+OKyaHOVUNHVBpsFAShbysAHagHaVjstgBzgtSRdcx55aIpWGrwFdk6qBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mDJ+M3oS;
	arc=none smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4190606A31F
	for <driver-core@lists.linux.dev>; Mon, 28 Dec 2026 06:56:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4190606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mDJ+M3oS
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-681ead3b7d8so4253972d50.3
        for <driver-core@lists.linux.dev>; Sun, 27 Dec 2026 22:56:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798441013; x=1799045813; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hdrcrwsCvVNd3slohF0CsAyJNox/46Ih/CMot6CbceY=;
        b=mDJ+M3oSLTa1lhuuPjoX+7xzP0EY8Zj42bdRoWKX9ny+fqrzyj3wKf4T/xvQfUa1e7
         pG8Fj8EjzYHeKEkzkvvfCcqQQJ4MoXLltRGsgo8dp7ezO9GomlXWdh/Kxb74klsNRn1Z
         C0VfXr9FUDuxSH9bpK7sE8ws0DKblA3ls7ADHLNH1DCfXi4mICbI/89XBVwkLw3OKj3X
         C/0Gj2X7ItyXybsNn2eliMHFZyWsTHe9KVmND73nnK3BovLqSbPV+y07PQpn9rLaga16
         CUx13Z26nQZqkdyo0L3D+UcUb585SrtZeg3brT4/RX0zhYKYWUl83fxzy53BwQnPKcMy
         HKlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798441013; x=1799045813;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hdrcrwsCvVNd3slohF0CsAyJNox/46Ih/CMot6CbceY=;
        b=cs+yBzhx/pQ6gL9PIJ5Kkt6bg7Hcy1+1xI23co3xyn61mJ7Tw/C+losXEssCtacpXq
         sT2yBkBCZ9Qbe/WP4QPa5JOA3diu2/UmjNflzfD53yigbEBfceiKUuaspGPGwusqLi9X
         0k7Q67v+jNEoagaWgRywIBXdwEvPkkRnfckVBLQ66P630s+nZIEqYQQGCGh9gBGlD71n
         ues4ySeZEnEUeKfCM4Jf9i2zHNpxpf/R7okh1geH5K18NROW/1V9DQqPXKi9JjCMguf4
         BJMEU52NtNb+3iMqphsp8LxSAbyBGfSxYU7DtSH+capbZlw57yhXKYj4peBBlkdqcQ8q
         3wWg==
X-Forwarded-Encrypted: i=1; AL+hErEuQMF1hJBrEQ0fTmMKxc5LySqCA4ZIl5ljHibytZoFPe87BONNS0VnathTj2X4VG77R3F72NhFrZHi6Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uHQzMnP9Lzw960ss+INbfrYTbo9UV4jG6URUm1JLcxKQJq0a8J+
	qSGoVF0yDLRcWXdz1DV9RmT5Xb1M3du/CKbR06c3uYAMm7SG+6sV98c0
X-Gm-Gg: AZFdTZcvrb8DAij/XUZJ2FJzIaKaWYWLlb8FvSqNHhG125AaJ6+Fs8sgJuUVWODI1d6
	Cll3/cnQx5wAqxrEL0yNbAWVxtl+XkT7IEdxf3HXGaDEjzagzSvk/te8KueHNKxzSuvxGb3ihFZ
	tdjH5+djR5f6HTnx0HJxBDXRbsfSJl9Db4B0qA2txraG/TDo0tT/Q54JVI1SABA4X9QGcKm2y4R
	BguyXi8lItxanUtZZEYW/zXka6cylJM42/PNWiffxSkJuFlASaaxVBBHfA12l2zgLgdEtMsMDr+
	vm8kNtVTlBMadpxmulZkugnWtldIMoBFpLcxVOKeJBNCYy8A+4v9Hc2MTYQygDNFXnLtaxMyam3
	S3cyCbtoWWdQOlB5d7ZzslFj5zl8AdIhHNkvv0j9r03Bii+mJJJjrH3ZP1iqclma9is+hvWmxm6
	0bT+9vjn1+01OhT5bZHFsRRcETa6ls5jV1klqWprA0H8e96C9Dh0V3A51YtJvGQasurPQoP2R1k
	9Z8EvT4m2Chy8q93PchdW7TIpiwFu0hQ4CnX+fA4l2K0LOLs+onT1N02cFRXVWmecCM8off/HGK
	QOkdzVrOPaIWd0pCSh5JzsN9wGzlBBAeiy3suNVLGdhgxlMJlPmDRTH8
X-Received: by 2002:a05:690e:1448:b0:682:2ee:6d54 with SMTP id 956f58d0204a3-6820eb6daa5mr5118957d50.89.1798441012752;
        Sun, 27 Dec 2026 22:56:52 -0800 (PST)
Received: from jdoh-CompSec.. ([141.223.124.60])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94bdc0bsm11672780d50.13.2026.12.27.22.56.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:56:51 -0800 (PST)
From: Junwoong Doh <jdoh.kernel@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>
Cc: Jeff Layton <jlayton@kernel.org>,
	Christian Brauner <brauner@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	NeilBrown <neil@brown.name>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Junwoong Doh <jdoh.kernel@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] debugfs: fix refcount leak of parent dentry in debugfs_change_name()
Date: Mon, 28 Dec 2026 15:55:36 +0900
Message-Id: <20261228065536.3742713-1-jdoh.kernel@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Before calling lookup_noperm_unlocked(), debugfs_change_name() holds two
resources: new_name allocated by kvasprintf_const() and rd.old_parent, a
reference of the parent dentry obtained by dget_parent(). So, they should
be released if lookup_noperm_unlocked() fails. However, commit d412ff9e26eb
("debugfs: Fix memleak in debugfs_change_name().") only frees new_name,
which leaves a refcount leak of the parent dentry unchanged.

Fix this by rearranging the cleanup routine. Move dput(rd.old_parent) after
out_free to release the reference of the parent dentry if
lookup_noperm_unlocked() fails.

Cc: stable@vger.kernel.org
Fixes: 833d2b3a072f ("Add start_renaming_two_dentries()")
Signed-off-by: Junwoong Doh <jdoh.kernel@gmail.com>
---
 fs/debugfs/inode.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/debugfs/inode.c b/fs/debugfs/inode.c
index d66a92d8e72a..c719d5371332 100644
--- a/fs/debugfs/inode.c
+++ b/fs/debugfs/inode.c
@@ -875,9 +875,9 @@ int __printf(2, 3) debugfs_change_name(struct dentry *dentry, const char *fmt, .
 	release_dentry_name_snapshot(&old_name);
 	end_renaming(&rd);
 out:
-	dput(rd.old_parent);
 	dput(target);
 out_free:
+	dput(rd.old_parent);
 	kfree_const(new_name);
 	return error;
 }
-- 
2.34.1

