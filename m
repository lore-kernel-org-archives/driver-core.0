Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797948650;
	b=gmSvBML1VcOeYWRhg/xaq27ZbYlqkGalNSassdvrSIzr8A1sXHMiNuWcBx4VOpCwz4Cr
	 za8jNyFD+vwmPFDiE8gR7Q03jThTxSUvF+LbxcZVFgl/NAur2Sidxkl4a7LmeXx6sagYQ
	 5Az30xBBsh/R7eCfPhqid0ymAl6lqFVR1eLqcCYUL/4DmzKE9Tq2EW1lLYUvERJAidSDf
	 VRYG6FABlj/H94CCEnOD/3NkwbPAHB/OUKxKYAgLzNdIwdnlnIwJ/kQuGwtkhNJw14LQw
	 Lo5dHmzBBdVJy6a/w0MDVbxTJAiiFb0YJRRU95uwim1DM+i3qfJRiqDc0ycD1SJBSdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797948650;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=ULKNzbtmQCA/XbGwIaQO8EAHcUfS68W/ArdgorO1o3s=;
	b=19gRx2MtalmcfCpsfafS9iFL0fS5866hyUyvQieatZjCLfJfgms6pEFMzjgvMa9M56YA
	 NWQo9VcFu7jAfuuKM//AkmZ9kp4WiBTIBSt6i8GiJLLQnKHa08w9KpZmpV6skhABuy7dx
	 ojexiVJ5PZ9XtJX/CITy4Lq6rYoB4auxiRWZKt7E/6QDfkISDlj6KEgK/Bq+lKpbOJKZ5
	 m2AY7vV245jZsStKyVAlOVxF1lXyAm8UTG+tX0citdCkhbXd3K8LnmiODtIHXVAceMf/q
	 k+zig/6tb7LKssNb3pMS6yaT7TKF56kintkPQdygGD2dDfTmD27gwV8C5aAL+OVF+/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TKvdYNht;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE0FB606A31A;
	Tue, 22 Dec 2026 14:10:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TKvdYNht
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797948650;
	b=VrwyCsYYnrL1RPynlQl8gfLmNTSECjshDBEFXXOxxeduCK65UD3rjzGJaqJ9wifA/A43
	 yN+AoK9TBKOFQ4f+Cq3jR68aYtZC1/IjQ1YhC25F/NKCRB3ZRfwmX0VlGIfInfYKVBet8
	 rq5n+hlZV3K7XiILpX2hdSl2eDWD2CDmZWL2vs9iUecb0crcSxJ+UQcp1MSLAm8s7lzk2
	 Y6G+D7RJ0te7/YunBJq6DZP8BNRP/0onNJ4Cm45dOwUVOXl/vG/DrvDsfKvBdwD/xksCv
	 JhidWig4Ze6Be18yCJ6K/8UqoUhsVEg0ZLcu6jQ94N7ynPwvlD7QRUzTyJ6klIa/XJg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797948650;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=ULKNzbtmQCA/XbGwIaQO8EAHcUfS68W/ArdgorO1o3s=;
	b=0AJAnjg8eQbFZpdGlelW0xPwQsHBAh5avwKFM8oyWbNE+bjgQFXnt01iXzNHmvAOcqcZ
	 Nc6rxqiS3cw8kb99aXU2zzxb/BbpgLalCf5Q0g5WWgnXLGvBfahf3HQhj1X1GW3qrn6/R
	 SEnLUsPwmyRsZ8W2O7K0cR4NgBWJtG8sUIszTw38aJjUXAdxZHZP+g0ob7rUKP0aUn8dy
	 332cvBHdKIj08lemNIVMyi14H4axcDoE+1NVsbhaR871UQ2cxfph5YCDy5wK/Zq9VbuHj
	 wZo3qG+fYWEZ6XBODpGo8mUpyvG0558YMU0ZpauYIQRLmfEU/8KyRFBnPbeziRH2X/Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2B0531F000D9;
	Tue, 22 Dec 2026 14:10:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797948650;
	bh=ULKNzbtmQCA/XbGwIaQO8EAHcUfS68W/ArdgorO1o3s=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=TKvdYNhtZqagY7odGehsVgJ1jBesS1/CHCA34uqj/BHGMprzWd8+cMTenyI2QCpOB
	 ZAfT/9taJpSTCFKP/EDzo9nmbD8OlD0BUZd4PrzYAPyW2WcXXyf/WsKvXyMng+oOBw
	 KO9DHMGwoUoKAKCJPesu2Ab1rvV5v0o945B416rZ2jDZzZgfbDr8KVu3EQiZtALZuT
	 hZPdJFQ+Cxfn4dOAk9onFBirT2o2VPYiD8+z0GXZ9naq20vMu3rN3RvzFMFrdGdv92
	 lkAJFHnWqSwCOuqIGGLIvTdjKwDAwG7VAsaA38o/Y4dZ3mcvKsXGC1eEH3qFPzzXTj
	 Su3FIrYxV5XwQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id ABB8D5682E;
	Tue, 22 Dec 2026 14:10:49 +0000 (UTC)
From: Ahmed Abdelfattah via B4 Relay <devnull+me.ahmedabdelfattah.dev@kernel.org>
Subject: [PATCH 0/3] regmap: Fix the cache after failed raw writes
Date: Tue, 22 Dec 2026 16:10:40 +0200
Message-Id: <20261222-regmap-drop-failed-write-v1-0-7a0782c6d469@ahmedabdelfattah.dev>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQqDMBBA4avIrDvQTImBXkW6iMmoU6qGif0B8
 e6NuvwW762QWYUz3KsVlD+SZZ4KzKWCMPipZ5RYDHSl2hARKvejTxh1Tth5eXHEr8rCGO2tts4
 525oAJU/KnfyOdfM4nd/tk8Oy/2Db/uQDMVR8AAAA
X-Change-ID: 20261222-regmap-drop-failed-write-d53657775b1c
To: Mark Brown <broonie@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>
Cc: Johan Hovold <johan@kernel.org>, driver-core@lists.linux.dev, 
 linux-kernel@vger.kernel.org, Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797948649; l=1872;
 i=me@ahmedabdelfattah.dev; s=20261106; h=from:subject:message-id;
 bh=U5ZNaflA7iunkpa7gl78DCCVIH9VzDp4vGIaztCLr/Y=;
 b=1ZQUlfCnK0VPzW0UY6c7yFKWqOveByrUEzmG7JKFDX6oLlwTKJizryO0D0a9g+2wCzga7/jB9
 XSr5m6F3SdHC6eWCiF09N5MDYEAFAjUoZPF4yS4Ty+urCv5Yqq9kUQL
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

Patch 1 fixes the range, patch 2 the error paths that did not drop
anything, and patch 3 adds KUnit tests for both.

The new tests fail without the fixes and pass with them. All regmap KUnit
tests pass on UML, and on x86_64 with KASAN and lockdep.

Asynchronous writes have the same problem and are not changed here.

---
Ahmed Abdelfattah (3):
      regmap: Drop the right registers when a raw write fails
      regmap: Drop failed raw writes from the cache on all error paths
      regmap: kunit: Test the cache after failed raw writes

 drivers/base/regmap/internal.h       |   5 ++
 drivers/base/regmap/regmap-kunit.c   | 134 +++++++++++++++++++++++++++++++++++
 drivers/base/regmap/regmap-raw-ram.c |  25 +++++--
 drivers/base/regmap/regmap.c         |  47 +++++++++---
 4 files changed, 195 insertions(+), 16 deletions(-)
---
base-commit: 91c93871bc4f958ad8b2d930d70d08c2fcc5c920
change-id: 20261222-regmap-drop-failed-write-d53657775b1c

Best regards,
--  
Ahmed Abdelfattah <me@ahmedabdelfattah.dev>


