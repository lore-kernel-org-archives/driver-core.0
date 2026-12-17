Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521757;
	b=Yr3fqraUfZJYAA10k7uZ6KJlpyUQtLu6TNJKLkRgdrhhwPi58SqYh2JvMYLQOBC2dI6g
	 K/X8R6wBDB0KQy/Z+JuuR7HaGbZZW7dsAElwo5AHTCLEqu5cBj6KK1eINbK6Se2gDv+gg
	 nZMMmmkZimGR4G9+wBtPjOhhR0MUU40HNPItUB417Am8Xj3CAifirsE8YvR7pyxWaTmv8
	 B9g35ipu+XPnfGMiKT8FflKkUJ2D6hRxFDH2eEzC1RI9thhzJQjiFZ9SGlG5oHD9d6z/5
	 39Th4cWPZ+sU8QELijMzThgBIHgGX3Ql9Pp9iZXf+WMmIZDzrHaesWFaa4wYqRIdJBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521757;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:X-Change-ID:X-Mailer:
	 Content-Transfer-Encoding;
	bh=T5OxZQudG3Mxv//YaoadNJdI4y111P0bhUrC6OnESic=;
	b=UWk2oaih0vF6FMDNbXnKvk8gpw7Rh7plDza8MyUfW/RHXBXV9ooindjyUwhkwEcXAJUT
	 Pu6sMcm3iC+mrjw2oiknFavyi2kqr3siES/z8FSnAolxm3g6rpLyZqyu+M02N6Ci9c/aG
	 puaVhon3MZPgkF3PxC9Z/8es5jG4Umnrx1CxkuQKgFmUaUosb8+jOOQAGwNV7qQFyS3b2
	 HmZEflnIhFY6qucEAylM/NfRxL1QgvzeLNXUNYFgfOCYpjTsquEZj7P9Eb7gywX6oa2xv
	 B/boYGNnzFIwRSclMw0eDQ2d09A6EWfDPRzizd89ZTi1yrrOsudtDHXKJM1W3fj045w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D+ICAzDk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DBEC606A31D;
	Thu, 17 Dec 2026 15:35:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D+ICAzDk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48C431F000D9;
	Thu, 17 Dec 2026 15:35:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797521757;
	bh=T5OxZQudG3Mxv//YaoadNJdI4y111P0bhUrC6OnESic=;
	h=From:To:Cc:Subject:Date;
	b=D+ICAzDkJ7dKBDe0Gan9r4laWBWmI6m+WsH++FgifBOdhQr08dZmoia+RmgGypIY6
	 2oHrnTgp6GstZR9ZKRqkpXmpIlxfYvectEIb4kRT6f3k1RNRtDj5xjqaOkmyDLoILF
	 pRToEmlp8mQHq9cKw5zA6TXfBmD2ouRoPOZpUGynwsrF2kDQxgM3N9NvhmMAqYjSO8
	 cLdOybBzOvAae44CPVdoFlAu+GGkL9zjtjHZoPSjhadiyu+R4aNgS6Aqb++eBtlwY6
	 50vxAUtHvU9uAM8wWfloGzSao8wNQCoWeDF6Qv7O5hkcmizop9XEB8AoLjZPWdA+HV
	 Bjj4k3QLKKxmQ==
From: Leon Romanovsky <leon@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@suse.de>,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] driver core: Add a compatibility API for manual driver attachment
Date: Thu, 17 Dec 2026 17:35:48 +0200
Message-ID: <20261217-driver-attach-legacy-v1-0-64c90fd93600@nvidia.com>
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
Content-Type: text/plain; charset="utf-8"
X-Change-ID: 20261217-driver-attach-legacy-cd1d64f17bf5
X-Mailer: b4 0.17-dev-d2b70
Content-Transfer-Encoding: 8bit

This series contains two patches from the USB fixes series [1], with
additional protection against accidental new users through a dedicated
export namespace and an extra CFLAG.

Based on the usb-testing branch.

Thanks

[1] https://lore.kernel.org/all/20261216-usb-fixes-v2-0-a9e33604eecc@nvidia.com/

Signed-off-by: Leon Romanovsky <leonro@nvidia.com>
---
Leon Romanovsky (2):
      driver core: Report deferred probes through sysfs drivers_probe
      driver core: Add a compatibility API for manual driver attachment

 Documentation/ABI/testing/sysfs-bus-drivers-probe |  14 +++
 MAINTAINERS                                       |   1 +
 drivers/base/Makefile                             |   1 +
 drivers/base/base.h                               |   3 +
 drivers/base/bus.c                                |   9 +-
 drivers/base/core.c                               |  32 ++++--
 drivers/base/dd.c                                 | 119 +++++++++++++++++++---
 include/linux/device.h                            |   4 +
 8 files changed, 161 insertions(+), 22 deletions(-)
---
base-commit: e8dd639d785edbf75dab9c0e9c84c164310f0eb6
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/gregkh/usb.git usb-testing
change-id: 20261217-driver-attach-legacy-cd1d64f17bf5

Best regards,
--  
Leon Romanovsky <leonro@nvidia.com>

