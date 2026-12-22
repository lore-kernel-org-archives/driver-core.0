Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797899470;
	b=StMD5G/VVWNTFZKaXtW2Xktt25RsaLDfUp1elXzlFEnYzwBqHfsqu53ESP77/DXMZwbn
	 U7mSds54h+YnPh4zRSMG3Nu8ir5t8+iKJlhJJr+w9AAv6xdX7A0y+rF8xPVDqCRncRtil
	 ej/83IPe/do8pp30YYOiMiyrpQyQXWWtaYAOMcNZjOjOpVbU5g58+DWGYIj2rnUWgwvAY
	 Y3HBQM0DtOGyWU8ni8Ud/MuVZ7jfMkmoPc3z3YV5VCwQy+HFyLrQk9DGZOmFaMkFG+Gr0
	 juy9bBYPVI1RSCIMJh0od8apdDZgRwp7McIEosslUZ1u/U68LjxGhGmD4CmvWoGd0bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797899470;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uVAtTx7Gu7t1xdLqJL0iEun/J4bM7xDTPYoMaRURRw4=;
	b=j2sU1qIO4IgOTkbjAMJZ2lA3ZaHIb5a7XDPvGI7Nhoo2XmE+WzE/SJx8ChXUM+6pYGQ0
	 qaGSX5mSf9KEoyyKbS3l4xxc0rw0NbN3X3uyh36394zuUHoXL2pQj2wk8Au+XYTeJi6zw
	 NSyrff3HrtSHRfL3cFR+PKP0g9B8QlL2CVcQC55ihfKtW+21eL1tN1WKeWKNmMsZDfpt+
	 NuPhICyfj3tKujbn8oKdFxPN8c8TS62hjWcOqdn6C0zrFcV4mR9svNqommLy3Yfuqk2S4
	 ygpwamZ7ucpUQbzk2/VrwkDELOvk2upIFwbsfAylYujtYp7o/+amj52Cfn1v84Sy1aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YQ0iEKgV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08142606A31A;
	Tue, 22 Dec 2026 00:31:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YQ0iEKgV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B0671F000D9;
	Tue, 22 Dec 2026 00:31:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797899469;
	bh=uVAtTx7Gu7t1xdLqJL0iEun/J4bM7xDTPYoMaRURRw4=;
	h=From:To:Cc:Subject:Date;
	b=YQ0iEKgVe2TSGBb25yzfne5iIr895Z0mCy6ngQUKlwBA/FsEev2Wj5uhQInDoMYfp
	 6ooDPe2KAhSiUnq/K8MgCs3r8VOYilEtX2HYifvdhC7MUEg8rIBpVWofjAOT+aS5Lu
	 eBy+c9uvXkz47UpU77DRygoh79gsDffiE0cBDQ0gKAF3ivpD0q1nd8N1U3hWTRzxQR
	 ZrviM9E7oI6V8cWR/J03E+cXY0kf8Lg+MwdU2oUZ9uy7Qdcns9tKz59U3dEhwjYsuk
	 2wr0WfzWY1n49oW++AX8JTBXm6q6BR4vjXmPXXH6+AoFNZFZEuoGIUOUbWR02Y+mpJ
	 hGnDxTicYdqGw==
From: Danilo Krummrich <dakr@kernel.org>
To: apw@canonical.com,
	joe@perches.com
Cc: linux-kernel@vger.kernel.org,
	driver-core@lists.linux.dev,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH v2] checkpatch: don't match attributes as identifier prefixes
Date: Tue, 22 Dec 2026 01:30:42 +0100
Message-ID: <20261222003105.3101675-1-dakr@kernel.org>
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

The $Attribute regex can match an attribute name even when it is only
the prefix of a longer identifier. For example, checkpatch --strict
misses the space after the cast in:

	return (u64) const_ilog2(SZ_4K) << 32;

Group the bare attribute names in $Attribute and require a word boundary
after the group.

Keep __aligned() and __alloc_size() outside the group, as there is no
word boundary between ')' and a following semicolon or whitespace.

Signed-off-by: Danilo Krummrich <dakr@kernel.org>
---
v2: Consider all attributes. (Joe)
---
 scripts/checkpatch.pl | 56 ++++++++++++++++++++++---------------------
 1 file changed, 29 insertions(+), 27 deletions(-)

diff --git a/scripts/checkpatch.pl b/scripts/checkpatch.pl
index 67b0e3c98854..b91ab34c9daa 100755
--- a/scripts/checkpatch.pl
+++ b/scripts/checkpatch.pl
@@ -528,35 +528,37 @@ our $InitAttributeInit = qr{$InitAttributePrefix(?:init\b)};
 our $InitAttribute = qr{$InitAttributeData|$InitAttributeConst|$InitAttributeInit};
 
 # Notes to $Attribute:
-# We need \b after 'init' otherwise 'initconst' will cause a false positive in a check
+# We need \b after bare attribute names to avoid matching identifier prefixes.
 our $Attribute	= qr{
-			const|
-			volatile|
-			__percpu|
-			__nocast|
-			__safe|
-			__bitwise|
-			__packed__|
-			__packed2__|
-			__naked|
-			__maybe_unused|
-			__always_unused|
-			__noreturn|
-			__used|
-			__cold|
-			__pure|
-			__noclone|
-			__deprecated|
-			__read_mostly|
-			__ro_after_init|
-			__kprobes|
-			$InitAttribute|
+			(?:
+				const|
+				volatile|
+				__percpu|
+				__nocast|
+				__safe|
+				__bitwise|
+				__packed__|
+				__packed2__|
+				__naked|
+				__maybe_unused|
+				__always_unused|
+				__noreturn|
+				__used|
+				__cold|
+				__pure|
+				__noclone|
+				__deprecated|
+				__read_mostly|
+				__ro_after_init|
+				__kprobes|
+				$InitAttribute|
+				____cacheline_aligned|
+				____cacheline_aligned_in_smp|
+				____cacheline_internodealigned_in_smp|
+				__weak|
+				__must_init
+			)\b|
 			__aligned\s*\(.*\)|
-			____cacheline_aligned|
-			____cacheline_aligned_in_smp|
-			____cacheline_internodealigned_in_smp|
-			__weak|
-			__must_init|
 			__alloc_size\s*\(\s*\d+\s*(?:,\s*\d+\s*)?\)
 		  }x;
 our $Modifier;

base-commit: 35eaa53af173f9a52366eecf53205906e6e7415c
-- 
2.56.1

