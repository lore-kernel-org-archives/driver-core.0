Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797790037;
	b=djSVLbEw/YfcM2Bk2I4c+/sJuSMgqarQzASZKXjp+grzsrRGzndFAsJAhPdKsk0wFIPx
	 ybHIRLtGQEQ/tWYFNKHJSX+2M56b+8Eaxl6yrZ9Y1w82J6SwT113TtS9oLrN4891x/+AD
	 Fga6poJ7z5Qfyomp4dDdaiESDrRg09rmTvAbeLFgHZ2LhNpCCMiY89WrEU33cl+LAF027
	 XMPxdgz50+tU9nJXek5bN5VzbdDcL73op0aMf0wvVKpfXk/NpQHvY5e12fjdJzleoH4uF
	 4tYepTBJOjWuWAOt1ypRbxjlm6Js/Ni5CXlyAIoXViYdgtl5EkxYogov2+M2cr+GhLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797790037;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+D2Sef/BzMGNj4qt8957FKgquO3nr+CbAyzKJpDYinQ=;
	b=UAqoZrAqL+4J+hPzCTARS/Z1ZZXnxZ5hLE/+VGEYxttYOvskZSS1foLN38qJ85AOjcrK
	 Kj3HyDlDY10i1/fmB4Nw3djrbxG7gwhG/NDORX+FSwJLb2KHMN/BhTHZpmDFVHaduY0Aa
	 k+9I9dVXhn8AQbDxij2bmJtSZNNWokeroLCp2A9/2oP7g9NewRPLul7RBzvFIzTaxGx3T
	 OxrSu2TLtONCj5PO1qAPiGtKG3tKeXWeJ6tPyrJLUfAvWB3ItKCy6seuOXKH3IGkJqvrF
	 MZafMUh50d86TOHXy0ayGaS/ZUuONK4IGG6ZhwIkeXBMqvaRlYO/0oyV01zj2MdgThg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QsvmTkcy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD3DD606A332;
	Sun, 20 Dec 2026 18:07:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QsvmTkcy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F6A91F000D9;
	Sun, 20 Dec 2026 18:07:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797790037;
	bh=+D2Sef/BzMGNj4qt8957FKgquO3nr+CbAyzKJpDYinQ=;
	h=From:To:Cc:Subject:Date;
	b=QsvmTkcyJp20MH03GYy4UIB8XpAKL8X2OqTSATiwWAswGzaK4P4a0ybG6euN5ihG+
	 poMuZ5X/bQpI2+cpoU9qtiVBucvHT5EYsowjAfXPy2txDrp6fu2OixmG/C0yIZwU/X
	 cf2diW0OHpW2z38ehKNWlW0L5abRJbpKI3vy4KJ3EaPWf0M6xBjwYJgtU/As9m9bfT
	 WkApectPWztPTbsPZxH/4iLzK3qNMNCQH2UEUpdRlZzD+QtugEcMTIirw/TdoyMfKu
	 O4Vv0/cdKD4tfc7rUVhilXSDixlZogmbiRqujtJTSB8uv1r9RzItEgOj8cHS6AH5Kz
	 by5lC1FwjE04Q==
From: Danilo Krummrich <dakr@kernel.org>
To: apw@canonical.com,
	joe@perches.com
Cc: linux-kernel@vger.kernel.org,
	driver-core@lists.linux.dev,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH] checkpatch: don't match __must_init as an identifier prefix
Date: Sun, 20 Dec 2026 19:04:51 +0100
Message-ID: <20261220180712.1586392-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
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

checkpatch treats __must_init as an attribute even when it's only the
prefix of a longer identifier.

For example, checkpatch --strict misses the space after the cast in:

	return (int) __must_init_foo();

Require a word boundary after __must_init in $Attribute, as for __init.

Fixes: 4a5312eee1d5 ("checkpatch: Recognize __must_init as a type attribute")
Signed-off-by: Danilo Krummrich <dakr@kernel.org>
---
Andy, Joe, please let me know if you'd like me to take this one through the
driver-core tree as well. I plan to send a -fixes PR to Linus before -rc1.
---
 scripts/checkpatch.pl | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/scripts/checkpatch.pl b/scripts/checkpatch.pl
index 67b0e3c98854..0d291e3030af 100755
--- a/scripts/checkpatch.pl
+++ b/scripts/checkpatch.pl
@@ -556,7 +556,7 @@ our $Attribute	= qr{
 			____cacheline_aligned_in_smp|
 			____cacheline_internodealigned_in_smp|
 			__weak|
-			__must_init|
+			__must_init\b|
 			__alloc_size\s*\(\s*\d+\s*(?:,\s*\d+\s*)?\)
 		  }x;
 our $Modifier;

base-commit: 35eaa53af173f9a52366eecf53205906e6e7415c
-- 
2.56.1

