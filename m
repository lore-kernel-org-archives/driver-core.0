Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798128372;
	b=cr7ebaYRX9OhZMnZmA3HvlcB/oVwqtFZLzOghLO3PvdUTfII6HjHecKkOf5w7iGwXBu7
	 Jvvol5AqqpoBamEo6mZVSn2pJScwLPMZErhF6oTyrCjpiRqpVbLN6O6hyH6R2COkzcaWh
	 ZfYN9Rcks1i3kmRshIWIbWgNewvOWEAwv2VzCuqJ2x8/LgiJC8Ms7XoeyHxHJ6TU2P2Qp
	 JqMMYjTYahh7XlugTytU8SV4QUDPi2lu+4duB0+NLwi60QPlPw+Ejo/vBC26+cxd83vAJ
	 LXy7BfuoAKIm7b/zkEPVDnO2RdIeY9ysl+Gk2k30eODYldlGPyWet7E1GX0wPHHlzJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798128372;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=QzmayHQuHu9zVBETgO0Lg2GTQy1OXX8SEgwFdVdq1f0=;
	b=hNZ81JIqzLms7uh/iPXVITgDcIn+atozGgMbi1LT7FvBB6Uf3KC/ciJCTAH9PgD4BppR
	 DjJNx7WAe2LRJV/ywchzM62NXpDX+l5AU9idV0t7krLB/69f7SKUVZpHWwdF8GFyLF5Tj
	 nsh0CDaazeVk4qJr69FaoMbLXg5Rpwhcd5fcY8UNXv8oKLIf/oSQCAW5xsK9JRXUo6sB0
	 iivAOxU/8oDwEGtBGni08d75gcz+dMX0bwlW5hflkTyDJZrtnaXdTvXB0IrFcpfW4t4S8
	 yeAm8VrX1F+iiuciiISUCWOeME4QXazYe2T9uyRyaZ6di6mXhWVq44LlQR7VaC+ugbA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AamAgzf4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF04D606A31A;
	Thu, 24 Dec 2026 16:06:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AamAgzf4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798128372;
	b=nguHbHAXdJMBZzIO4weOfBlsIimfzgHV5EJtES5cFPRdiVfLcx4LIFfhIajlQgA0z15I
	 cnDGNqDPM8TN0Rqm+0FVCLDbRVnCSNIZhYKq1rYv1TVTqM6thGC8SDS6kON09nEYbL4jl
	 rps8JuQE3SnOaO+S68Hzc085+WWJz9dTmuUkZ7akX/XrMfarl7mzHQ/KY0eUjoOM8HwPZ
	 DWEzG9ADzz2V59TZbui1K00dc2bmts3HNAlQ5+gDoFw6mZhe9l6Xbc9WJ6/Ju4gsZpixQ
	 fRTLZMCFsW4qmbZAeXIypXVfw84lGuHG2/BoKk+J4Uy8O2+L8YfoU9rO7XM8CjapXWA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798128372;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=QzmayHQuHu9zVBETgO0Lg2GTQy1OXX8SEgwFdVdq1f0=;
	b=iJVwFwrQ/JEgvcP9U6m2kAxf8UUbDsFDCS/+6kcI1V122nFzyU9EAgPDNwbfeNcDcMkC
	 NZd1d2Ba1EuZBdcF6RldM6gRh6gWco4iydxrh+2fwKeXDFzjqsKiKw+T8G/GuaxomUrhz
	 qxUz4qCeGwfc9v785R9mVmwfX/wW2l6syjNIGpDYp1UtSi7afyofJyhqpCLM+KQe2em42
	 XNDVKVdxM6vqGHb6D4EbUFUrkRDEwMftTJf+DrqUWeyEdOOlndq8bl+1X9CMiMDslI3VA
	 LglSCEGnJlalZKQgk3eMLkdDlsWlD/WZjENFxuf8JFMxcNG7AyQbo22+jDl6CIhQ8yw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B168F1F000D9;
	Thu, 24 Dec 2026 16:06:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798128372;
	bh=QzmayHQuHu9zVBETgO0Lg2GTQy1OXX8SEgwFdVdq1f0=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=AamAgzf4SFZOWC2n8U0DmYb2CSY3M6UcxkDhKujcIe+12/qyA9GFPACJet6UMJRul
	 5K1qlbJ/o+ujRypp4E5brbiwXtK7aMMMuOLevsEJJaixRuZ+V3C+CsExvmN+TekNyJ
	 ytTsaHjbAi5aPAa8Y8x0NC9IvwK02yUpaDmlSznQ5OroVFGDclrkvgva5HD+QZRxiT
	 2aj1Fid03VKcDh5CO7MdR5H5cqGG3ydy7JzkwQyPj8t8f+xl1XzknxneqhleBGsOUo
	 zYVWHk/y0rU9ZZ4dbDm5chdtqhPtZlk59BqNCW67OHy9eO4LHyqEO6TX3zefYYX0cI
	 4GRmc4kQTrHkg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 07F20575E4;
	Thu, 24 Dec 2026 16:06:11 +0000 (UTC)
From: Ahmed Abdelfattah via B4 Relay <devnull+me.ahmedabdelfattah.dev@kernel.org>
Subject: [PATCH v2 0/5] regmap: Fix the cache after failed raw writes
Date: Thu, 24 Dec 2026 18:05:56 +0200
Message-Id: <20261224-regmap-drop-failed-write-v2-0-aa7db536fabd@ahmedabdelfattah.dev>
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42NQQ6CMBBFr0K6dgxUadWV9zAshnagYxBIW6uGc
 HcBL+DyJe+/P4lAnimISzYJT4kDD/0CcpcJ47BvCdguLGQuVSGlBE/tA0ewfhihQe7IwstzJLD
 lQZVa67IujFjmo6eG31v6Vv04POs7mbj2VsNxiIP/bN+pWL0/blIBOWjM9UkaZY/qfEX3IIu1p
 a7BGNHtLSVRzfP8BXv/4qfdAAAA
X-Change-ID: 20261222-regmap-drop-failed-write-d53657775b1c
To: Mark Brown <broonie@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>
Cc: Johan Hovold <johan@kernel.org>, driver-core@lists.linux.dev, 
 linux-kernel@vger.kernel.org, Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798128370; l=3161;
 i=me@ahmedabdelfattah.dev; s=20261106; h=from:subject:message-id;
 bh=a/JHsxRT1hBxn5HuP2btBlSWeUxZUIkCcNoraVlhAO8=;
 b=HmzWaWmVwL95/R8IxZykgubCpVuTLKX6nTN7QRH7IDpvb3uFv58ti85EG1O1Q6wVcDAhRQRqv
 IWHMoVWvV3TD4wf3mqlLXeVQGwHf0mMIgjgBQHf0tcHIwJW1evyUHlU
X-Developer-Key: i=me@ahmedabdelfattah.dev; a=ed25519;
 pk=DHEHKU4PddrkJ/iYMZpwyyXsFyIQ6ySjTttKLrt9YqI=
X-Endpoint-Received: by B4 Relay for me@ahmedabdelfattah.dev/20261106 with
 auth_id=1438
X-Original-From: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
Reply-To: me@ahmedabdelfattah.dev

When a raw write to the device fails, regmap drops the registers from the
cache, so that the next read asks the device. It drops the wrong ones, and
on some error paths none at all. The cache then holds values that the
device never got, and a good value of a neighbouring register can get
lost.

I found this with a small module that lets the bus write fail. This is
the cache of registers 0 to 7 with a maple cache on 6.18, after a failed
write of register 2 (it held 12) and then a failed bulk write of a2 to a5
to registers 2 to 5 (-- is not cached):

                              0  1  2  3  4  5  6  7
  before                     10 11 12 13 14 15 16 17
  write fails                10 11 -- -- 14 15 16 17
  bulk write fails           10 11 -- -- a4 a5 16 17
  same, without gather       10 11 a2 a3 a4 a5 16 17

Patch 3 fixes the range, patch 4 the error paths that did not drop
anything. Patches 1 and 2 fix two older bugs in the same code that came
up in the review of v1: allocations with GFP_KERNEL under a spinlock,
and noinc writes that are split at the end of a window. Patch 5 adds KUnit
tests.

The new tests fail without the fixes and pass with them. The exception is
patch 1: without it the tests pass, but the kernel log has a "sleeping
function called from invalid context". All regmap KUnit tests pass on UML,
and on x86_64 with KASAN, lockdep and DEBUG_ATOMIC_SLEEP, with no warnings
in the kernel log. The error paths of asynchronous writes in patch 4 are
not covered by a test.

Asynchronous writes that are scheduled but fail later have the same
problem and are not changed here.

---
Changes in v2:
- New patch 1: do not allocate with GFP_KERNEL while a fast_io map holds its
  spinlock. The new raw_write_error test triggered this with
  REGCACHE_FLAT_S. My test run for v1 had logged the warning too, but I only
  looked at the test results (Sashiko, Mark)
- New patch 2: do not split noinc writes at the end of a window (Sashiko)
- Patch 4: also drop the registers if an asynchronous write cannot be
  scheduled, and correct the commit message about asynchronous writes
  (Sashiko)
- Patch 5: add a test for noinc writes in a window
- Link to v1: https://patch.msgid.link/20261222-regmap-drop-failed-write-v1-0-7a0782c6d469@ahmedabdelfattah.dev

---
Ahmed Abdelfattah (5):
      regmap: Use the map's allocation flags when writing registers
      regmap: Do not split noinc writes at the end of a window
      regmap: Drop the right registers when a raw write fails
      regmap: Drop failed raw writes from the cache on all error paths
      regmap: kunit: Test the cache after failed raw writes

 drivers/base/regmap/internal.h       |   5 +
 drivers/base/regmap/regmap-kunit.c   | 206 +++++++++++++++++++++++++++++++++++
 drivers/base/regmap/regmap-raw-ram.c |  25 ++++-
 drivers/base/regmap/regmap.c         |  72 ++++++++----
 4 files changed, 283 insertions(+), 25 deletions(-)
---
base-commit: 91c93871bc4f958ad8b2d930d70d08c2fcc5c920
change-id: 20261222-regmap-drop-failed-write-d53657775b1c

Best regards,
--  
Ahmed Abdelfattah <me@ahmedabdelfattah.dev>


