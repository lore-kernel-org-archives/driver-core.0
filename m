Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798128373;
	b=QLKELoWLm5Vjj0g0J1uaEoOscSbvNBDYiP8olxV0l6wkCpXHq0B/GlS6ie4DLwCnpeOi
	 Wkt14EGinxh8NWAkGE4W1D/BCkv6VZBjWQmVvHqYnex/PrOrlM9T8qaUIYiPMPzIdrZNd
	 4vIszMCO7T3zhvnTltZQfD91neWP3OT0QiErPcDdpOrCakKtrA/6URDZO5z40k7X/sxEl
	 LmcG8tX6v9pv117VRa4wsho8RBWtgMhSS+GOrmjzCz0hOAP7u2G9X2wht5yrNYBZwkI/X
	 kR86joVDTHFXvNCuEFb9IQXKov682p44MMd5bfv03j1xunbC731qUiDJYW773Vr2hcw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798128373;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lfOwahoHIbB/cKIjpxu8wYKtv2rptLiiYSKiEPuF1jI=;
	b=JmeTh+/LVL1CgiScbv5BQIXLsVu4EtThaQqpToHZznuLlzNXuFXbCYBHPC5fmSxbWbhw
	 O0U3NidRO1QFj/5N/Tq6Nmb+h/EEqck0xMiyGHdzez9VbHMZ/M6TrjySPoHkXszkFS8mr
	 VdHjVMj0HFalIurOLkpbh9zB9wTo6kUUf3Bc9Pml8BbcwqGRZMcveZ5przZzHDnCghCsg
	 o4RAPeu+ZpQ6TFw+3IWsO5Ej3f5t8pGo7dFB7VeHJJN93HLf3tJxjDc/WimtFSp5U5xGx
	 ZgpeyQO8xRK4AYRAQhkFm1e0JVKXbdFP18Rql1zqqaIVzQdS2Gnm1lgh5DNQqtdGXJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=InzBXcoT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70EBC606A327;
	Thu, 24 Dec 2026 16:06:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=InzBXcoT
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798128373;
	b=x+hG3a7RkEsT8HdRMgMwbQ/Fdnl/NNAlxTdwVNxgYt5fTbgkFRQbzBi7um8xMbkEEZEn
	 Q8jVlMxUi9kcXlRqJVIvYBoqjirQekGOJ4he6i+1EQWr9B0U2n9tcje6O94NNnYRKdVaP
	 78sG+qcuIyqM5QV52RjDZ+nzRrSIaP+7y5GhXRAI7Ku+HyEFJeOEBgZfEy/kescdNDWxr
	 k6AY+A67IzV+IoreuwW4E5fmQsNeprPJiNW3+aJ6StoX8i9hhLN7TiDf4oF1UbzHeoEWf
	 w+Sf8PlFlTWeeeJg1m9L+JoYN52gZ9f3Y8uqathVobLfVtcKQk4cC2i++Z79zBItsVw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798128373;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lfOwahoHIbB/cKIjpxu8wYKtv2rptLiiYSKiEPuF1jI=;
	b=vd6NYQro5AAnYjJCovzr6EHPS4EPZtYrNt6+TAJwvJs4Vlzn5Mrv2PSMddRCxr7IOqtg
	 Meh3PFvvx5owyCf4xEdTvvsPxXAUONcfn8d10pk/sQT6AOezJ4FakjCdONmkyUtyXAacw
	 Xc83saqENV6vNpxW3+1PraXPmQtsdV7JdcogktHlSQgUB2aYVKggmJvlJeM35/hSygxR5
	 A4WsLVw8ERWaXSb/a2TWvUn1aICGOO6DmHECRABZ/vrF0NpMSGyW2iQXE0etidFO6Ya7e
	 ucCjw2JDxDi+wRHh7wHTwjpLQ+7XJwrHeFD6ou1v5V1D+FylEvZPJyEFDIJxVUk0ywg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BA6EE1F000DB;
	Thu, 24 Dec 2026 16:06:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798128373;
	bh=lfOwahoHIbB/cKIjpxu8wYKtv2rptLiiYSKiEPuF1jI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=InzBXcoT+cY3q2jlJCxt8uIADLsOY+/p9mbI8lr+o6/tAmohE/8OjijOGkLdDylEe
	 6vglz1IMxvkDA9LOT4iJe+H3uDuCxDZjdTiJkGA6YY/IzUQjaryLeuxJHTemVJNoFJ
	 KsAx8PkU2dLignBGHkJ1+XWMDjANMzW4LgWE4K5aW/8wg9IfS1c1D6gb9fSrXaC9BV
	 VqxkBI5c18qVchR/P02+UNkE+133uMnbiTj5hMg0qFt5VQywZzPL4a30EMNPvanxpO
	 4vxxxmep/peOORyoomk4FhWeYYMZ8/VowYXtq2ekbnlIYlAqmzXZ5TRCMjvVqIpabg
	 qBHx4ph5fgFog==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4996D575E8;
	Thu, 24 Dec 2026 16:06:12 +0000 (UTC)
From: Ahmed Abdelfattah via B4 Relay <devnull+me.ahmedabdelfattah.dev@kernel.org>
Date: Thu, 24 Dec 2026 18:05:58 +0200
Subject: [PATCH v2 2/5] regmap: Do not split noinc writes at the end of a
 window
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
Message-Id: <20261224-regmap-drop-failed-write-v2-2-aa7db536fabd@ahmedabdelfattah.dev>
References: <20261224-regmap-drop-failed-write-v2-0-aa7db536fabd@ahmedabdelfattah.dev>
In-Reply-To: <20261224-regmap-drop-failed-write-v2-0-aa7db536fabd@ahmedabdelfattah.dev>
To: Mark Brown <broonie@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>
Cc: Johan Hovold <johan@kernel.org>, driver-core@lists.linux.dev, 
 linux-kernel@vger.kernel.org, Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798128370; l=1788;
 i=me@ahmedabdelfattah.dev; s=20261106; h=from:subject:message-id;
 bh=ybB03vdxw+qr+z7OYwzdzSJGMC3e+KVggC5NYfgLOo0=;
 b=czb8ba0zkW6jX0w2FLMFVAwTIoDziozfhF+vgnJsW09G6KxgYOxV3esRq8IsnxZJZWUz1dvaT
 HfhVnI3r651DjjmtexJh47zxUXZP90NX4EIr0ACIDLa5aqTIQkmyUKW
X-Developer-Key: i=me@ahmedabdelfattah.dev; a=ed25519;
 pk=DHEHKU4PddrkJ/iYMZpwyyXsFyIQ6ySjTttKLrt9YqI=
X-Endpoint-Received: by B4 Relay for me@ahmedabdelfattah.dev/20261106 with
 auth_id=1438
X-Original-From: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
Reply-To: me@ahmedabdelfattah.dev
Content-Transfer-Encoding: 7bit

From: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>

_regmap_raw_write_impl() splits a write to a paged register if it goes
beyond the end of the window. It does this for noinc writes too, although
all their values go to the same register. If a noinc write has more values
than there are registers left in the window, the rest is written to the
registers that follow, on the next page. Their cached values are
overwritten as well.

Only split writes that increment the register. _regmap_select_page()
already gets this right since commit 05669b631707 ("regmap: fix page
selection for noinc writes").

Sashiko found this during review. I did not find a driver that uses noinc
writes on paged registers. The KUnit test added later in this series
covers it.

Fixes: cdf6b11daa77 ("regmap: Add regmap_noinc_write API")
Signed-off-by: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
---
 drivers/base/regmap/regmap.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/base/regmap/regmap.c b/drivers/base/regmap/regmap.c
index b6806187fa7f..74bf3b4df2bd 100644
--- a/drivers/base/regmap/regmap.c
+++ b/drivers/base/regmap/regmap.c
@@ -1749,8 +1749,11 @@ static int _regmap_raw_write_impl(struct regmap *map, unsigned int reg,
 		int win_offset = (reg - range->range_min) % range->window_len;
 		int win_residue = range->window_len - win_offset;
 
-		/* If the write goes beyond the end of the window split it */
-		while (val_num > win_residue) {
+		/*
+		 * If the write goes beyond the end of the window split it.
+		 * A noinc write stays at the same register.
+		 */
+		while (!noinc && val_num > win_residue) {
 			dev_dbg(map->dev, "Writing window %d/%zu\n",
 				win_residue, val_len / map->format.val_bytes);
 			ret = _regmap_raw_write_impl(map, reg, val,

-- 
2.55.0


