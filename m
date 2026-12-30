Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643901;
	b=K9Qqe+2W9r9vPlIYs5ArUKuHPcNQ7x91SXG4OtT+20/TpXFyuCki4z1FjYQkklqP8k2U
	 4WIYFtpyiEJOEBr6geupLTwz3BnN800BS72L7zB60NCkaGAq9NN0GkPfDRbFHDcOTXHn2
	 U09MSz6hXOmHaDjo4OERp2L/nmyeof9GQ/SzPwJjizWu7Lb4vQGg3cXenxsNh1z7P/EoX
	 w1JeeZ9YjQh+Ia/DtiyB/RCZzxN0ruGxoPVSyqN02f3ji/cZJswCqSyv9Ajgt0Sjo1oe6
	 31h88on9hgEifrgNQH+6m8HyuuFBhMaE8pEMchqvJVFRzWMewwQkmdacdBWJHoPw9GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cIFdQMvOOadADhfGGRT4CXI1TL/vPnNpXvypP+doI4g=;
	b=ep0WPTQlgIoVFgEsJKVBtGqp2+7rv6lnocQ4gg9NNoQGTKmzcR6Hx1qrPBJtFsh8YVfH
	 2FnITKtHvp2tMiGKaPjEipIGNl90dKYe6I33FoTiA7kmaWqavm1P114Q2uUFe/1Sccz1l
	 ALngWwQtw6RB7WK75unqGCKpdCcYy3LSX0q6ZtvYgbofEfMaTeNpnAv0z8pG50U3/YGcq
	 qZY5ahStXytvBQoY7wdnP9SvmEwF3ClTkTiKBl3VNB/DuK1IDiHprxGHMJ511uEXIIlRw
	 2ol5ZBa9s1iORLqss/nYxxW8tevcnVW72n1a0cjWfUKTPbXdPpLk71V7zRQhQloJEhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Lcf6/SZR";
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A483E606A68C
	for <driver-core@lists.linux.dev>; Wed, 30 Dec 2026 15:18:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A483E606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lcf6/SZR
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-953962ef897so695536085a.2
        for <driver-core@lists.linux.dev>; Wed, 30 Dec 2026 07:18:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798643900; x=1799248700; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cIFdQMvOOadADhfGGRT4CXI1TL/vPnNpXvypP+doI4g=;
        b=Lcf6/SZRb944HgqSUDCIzSiNv7oPzfGwrdCUoeL9J3JG047wiDt4CdzczMBwgziMZJ
         Q4NZTegVsn5PwfThbCbj+zMxdn7Zv82wYOxD+lM6sTlBI8AtO1qNjIItXHcMtLwbT3A/
         VI29hjRzLB/c5lP7gnWxxAXJ/4hjsTfnKMMFzv63ovrFRS44hoAQ++GH54Q9KCd6anAO
         T4PtA9eDsPyBezLNs8Eb/CXQQ65PdYXyUqSlVV3n4e8CKduLHd6xKMRqmFQodt9ZnXrl
         o6KKDQN8Oc4Dk0vqOWhRENnb7tGVmQFnoE+R6pJzGF+ANgctCOCMoF3vHYJuE7tdHpif
         nQYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798643900; x=1799248700;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cIFdQMvOOadADhfGGRT4CXI1TL/vPnNpXvypP+doI4g=;
        b=mIw7bm7R+/VRe5KW0LfHmll96256Gr9GEsIP83xewIEqwQNsm3wNVzjTs95lrCNljb
         gF/Ra7SE7LVDI+99ejShrqZkOgH16/pb3hJHmAnHLbnLwziDrpNo/ipHoVYTUN8o/Gww
         Q5Y4CTryZ+mpq+JPUzGxlq2TwCpSmzReW5/XjpBbfpwUP+UNL49Jg6/0CgR5T7PXrgAa
         RxOwQVvY0eUNHUPUHEWOw+TkTmE2WkCy5xpsCOSHX6tEqhy3262ldSl7+UZLspZGNa2J
         N+fiXGAT9j6lEMmtXm8qwEHkVkUoyQJJiMnK+m4bKlVU+pItDSrB6ncQbii9CmK56AqL
         J8yQ==
X-Forwarded-Encrypted: i=1; AL+hErHdKoPVipTBx53Eqk1jLLsZ0DLVLBqsGd8LUKw+oNrXmEURahY4lPugzT80hN1H95c5AKel+YrBIobTrA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGJZ/u+/hTzL5VpwaiFtVTV5aJ/+vf3GcgqJ8j7nMDmhrDrhaFY
	4RpD8yauT7MLqxO2Egv2hWJlEcswd6O5ypWsm+kGRCWd8Pe7eM2nAjuWzalXC8k8yXo=
X-Gm-Gg: AZFdTZeZTkr8pddZ8BKAYwqRakFOPJN0Ma75cYwsinPxCuRTY6UU4uMb7HDWeiGpq56
	HLOfv+FvBm/6Ktu4xpWAewu97YkR41YO5CKHey/Z6AXOHQ09DmZNbFAJnwEkAPiGZWrGlNtVCdO
	aZF8Gc9NfMyT/0HS3g6UW9q95JW62hQjG8Ijz5Jk4fm9OtfTKCJZ8PMQZ32zKs8jB2unZ3QvQY/
	dMtVEGY+tmES+5bHKA74ZwbTl/YLFdN+VA6mFW6uPlndOryqxirjllzc4vQ5xhD6MLnAKX71vR5
	3aoDZtDKBR3PoNNN0MYQwgxo1fV/4kQ/X07TFj83aW89/UJcdtk6CFYhUEB9+CsR3F9X47CJmcZ
	Kp90lFyl32IJGGrTR8i9bh/sISKZ1wYt93YmSWFvUjRoZTuiO09JFTP5Df08B6rlaQlcgntt+Pa
	0nxmkkca60mdc8HVCtqPjQtzy9fcAyr8BjilZBiBlJ0mquCuf4ckyL+lIGDJ/XClAzgZFQDJZYt
	ifP4C9ZuVEyj42Vsm92RY4MkKWkJIJmKvy7MlLV8/q1i0f3R9ktTSZvJ+H8VwVnzopUMYS9RmPH
	vLE65u1mlFvrsC2xfqC0u8wZKi4pEuqvZ/idgT1JW8/M0z6XC1dUiOtUjbqD24sZ/idVAWSReBC
	woTlOUssCxpRWTs45F/SclIVO+7XbpaGgO/Pl+VecAkOZ5zOdfL3PhT5w9yl7Zff1NJsb1+JB
X-Received: by 2002:a05:620a:c41:b0:94f:9842:1cfc with SMTP id af79cd13be357-95627d16173mr4837947485a.8.1798643899531;
        Wed, 30 Dec 2026 07:18:19 -0800 (PST)
Received: from localhost.localdomain ([2600:4040:203c:a500:398d:593f:430:db23])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-95323cac1a0sm2442645785a.37.2026.12.30.07.18.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 07:18:19 -0800 (PST)
From: "Pengfei Zhang (Xiaomi)" <zhangfeionline@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>
Cc: Johan Hovold <johan@kernel.org>,
	devicetree@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	zhangpengfei16@xiaomi.com
Subject: [PATCH v2 1/3] of: Do not rename the sysfs files of properties
Date: Wed, 30 Dec 2026 10:18:14 -0500
Message-ID: <20261230151816.77175-2-zhangfeionline@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261230151816.77175-1-zhangfeionline@gmail.com>
References: <20261230151816.77175-1-zhangfeionline@gmail.com>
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

The sysfs file of a property gets the name that safe_name() returns:
the name of the property, or "name#1" and so on if the node has
something of that name in sysfs already. Every property keeps a copy of
that name for nothing but the removal of the file.

The files of a node are created before its child nodes are added to
sysfs, so if a property and a child node have the same name, it is the
child node that is renamed. A property is only renamed if it is added
to a node that has a child node of that name already, or if a node has
two properties of the same name.

Create the file with the name of the property, and do not create one
if the name is taken. That is reported with a warning, as the renaming
was. Such a property was "name#1" in /sys/firmware/devicetree and is
not there now; nothing changes for the kernel.

The name is looked up first because sysfs_create_bin_file() dumps the
stack if it is taken, and the WARN() for a failed creation would follow.
A devicetree with such a name should not do that, least of all with
panic_on_warn.

Of the 4369 devicetree sources in the tree, only those of the unittest
have a property with the name of a child node, to test the renaming of
the node.

With the devicetree of an SM8550 phone (3591 nodes, 17351 properties)
the copies of the names took about 280 KiB of kmalloc memory.

safe_name() stays for the nodes.

Suggested-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Pengfei Zhang (Xiaomi) <zhangfeionline@gmail.com>
---
 drivers/of/kobj.c | 21 ++++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/drivers/of/kobj.c b/drivers/of/kobj.c
index 7042d2b9f..42a0356c9 100644
--- a/drivers/of/kobj.c
+++ b/drivers/of/kobj.c
@@ -67,6 +67,7 @@ static const char *safe_name(const struct kobject *kobj, const char *orig_name)
 
 int __of_add_property_sysfs(struct device_node *np, struct property *pp)
 {
+	struct kernfs_node *kn;
 	int rc;
 
 	/* Important: Don't leak passwords */
@@ -78,15 +79,26 @@ int __of_add_property_sysfs(struct device_node *np, struct property *pp)
 	if (!of_kset || !of_node_is_attached(np))
 		return 0;
 
+	/* Without a name there is no file to remove */
+	pp->attr.attr.name = NULL;
+
+	kn = sysfs_get_dirent(np->kobj.sd, pp->name);
+	if (kn) {
+		sysfs_put(kn);
+		pr_warn("%pOF: no sysfs file for property %s, the name is taken\n",
+			np, pp->name);
+		return 0;
+	}
+
 	sysfs_bin_attr_init(&pp->attr);
-	pp->attr.attr.name = safe_name(&np->kobj, pp->name);
-	if (!pp->attr.attr.name)
-		return -ENOMEM;
+	pp->attr.attr.name = pp->name;
 	pp->attr.attr.mode = secure ? 0400 : 0444;
 	pp->attr.size = secure ? 0 : pp->length;
 	pp->attr.read = of_node_property_read;
 
 	rc = sysfs_create_bin_file(&np->kobj, &pp->attr);
+	if (rc)
+		pp->attr.attr.name = NULL;
 	WARN(rc, "error adding attribute %s to node %pOF\n", pp->name, np);
 	return rc;
 }
@@ -96,12 +108,11 @@ void __of_sysfs_remove_bin_file(struct device_node *np, const struct property *p
 	if (!IS_ENABLED(CONFIG_SYSFS))
 		return;
 
-	/* safe_name() failed, there is no file */
+	/* The name was taken or the file could not be created */
 	if (!prop->attr.attr.name)
 		return;
 
 	sysfs_remove_bin_file(&np->kobj, &prop->attr);
-	kfree(prop->attr.attr.name);
 }
 
 void __of_remove_property_sysfs(struct device_node *np, const struct property *prop)
-- 
2.47.3

