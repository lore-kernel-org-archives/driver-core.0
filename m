Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796261749;
	b=iXpWzVFYTCR8OcrtlJp5CfW6aFJa6EFE5Y9HnWnb1gev3wVE54BaNF/sF6eXM7/2ii2d
	 0bYbs9lS45eINFuO8Il2BdCMxEhCsBUJfqUEYrb4m9CJwgLFlTAsA/XK8DCu+0PVGpjMv
	 dM+EW3OQ3zq1GUbQR1zkbNR+ksj+3qHMvr9Kqac0T05zw8yTNnj9HDOeBJ/ZifVJ3D0Xy
	 N9jxlYqkrgDLnqLBYcWIR2fc6odXoIqYYBeQ6Xy+OlPWPQYJgEbKtnFbpG4P//DaaRy6r
	 vy+hcy77vWzf9p1uYpmaL2XDTcxfH2dU8oSAYi+5VqmEInJcgnTCA6ZMiO+Q2igpxJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796261749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=uye8W+9sirzXkvZvJ3KQiN7nW2zmuq0BxWQIX77KVpM=;
	b=zVUOXqiwHjsPNP4wh+6Y0fyRWhsbQDvxccK1BJi7HpgVQqSmnVZHeU3KAIKUufco3IAe
	 rhCm0IAv9WSkKWbKROVy9zuTDHWZbIBxZgmeMNSkUWEmQXTqKEZNidr4I/tAfZlWTJhCL
	 zXi3c2b6d3qN+GTEEB/HSJOSe4j6j3Q/QdD1oPR713ede1rW4D1mbMyPjzlxThGkMDBCq
	 L0QYB1P/Tx0o4IBRLrn6CD+vheAfPIiaU9+xF1i4TXFRqYc//QKPiKaTgah3wAYegsEro
	 aNye3byg4J25GclhjOx3FSkqFczx58O3a+mgOktUMv3Wq/Ur46ukckUlFbW1X+NWhMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fXc3BXTX;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1164606A33E
	for <driver-core@lists.linux.dev>; Thu,  3 Dec 2026 01:35:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1164606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fXc3BXTX
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-380c28f9e35so440152eec.1
        for <driver-core@lists.linux.dev>; Wed, 02 Dec 2026 17:35:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796261748; x=1796866548; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uye8W+9sirzXkvZvJ3KQiN7nW2zmuq0BxWQIX77KVpM=;
        b=fXc3BXTX86WeVFZZgZZKrozleiyBEue4tXJ3tElc6PdViFoXcjHq6olIGIxZZ8hOMv
         cn0QW7cvH1S2fVFGCmPBrSuMJDOOvoiuZlNu0X1Ipq5NXeF0f8Q2Iq9zurZMF47btR1G
         QvvP2OWrvgi12AYKf3a2oHFlVO7+Phw5oLp8PQhcfpLiID1llhDRgBLrC7c1+xpWusTE
         SnaZoiLFsNCO7ic0scPTSt662ogVQpTI0mDNmfMNMwgCoUBxvjxuglEFnGgsK6m/sIqx
         nm3eNU9DO6xqGHhqRHFy3AYyZRJFY6jIADQMKpI2GK015W8aj3GxVIW299GnN5gqnwif
         6iaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796261748; x=1796866548;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uye8W+9sirzXkvZvJ3KQiN7nW2zmuq0BxWQIX77KVpM=;
        b=jYO8rLqJUFvjscuRRoUiySSZVHIDrcFaU5e4kO6r5Uk9U1Zb5nZNBk3bwzLqVqfcZl
         wxgl4caRL3AOmXimyB0yeqRPLRECsCQgQQWpeNw1mpj3pKj/rmX/jSB/uJQNwVsVTLsw
         KOpXjPPHOasr/HYXZEl6bmYVy3Tg0sd+E4ZUN185svs6XIbHt/NhjLK2MXy9mQDFbkDx
         RE4gZwuQP3zI+KWtOxgxGwNmn3F/XJPPr86p8Z5YCNiQdr5ovIAL5RCY0DH6dz0MjZDD
         mleyf4WGcluaS9IW54io7/B6o0ruzwdyFkmtRC+0pD4YzMZPAUmnzyfBGeVQ/U59XB+m
         XqVQ==
X-Forwarded-Encrypted: i=1; AL+hErH+cTrEu2BjdUGOKvl6YGv+qxAxNQlyY4Kbki62UTbPv8TOwVh61C6aBSio3s1gWHgLqXX9AO1NX2hYdQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z+6ezp7fjJKdBkdhVLHD0tkppSLBFCUt/nAkrXFTqzDtuMSEF9J
	KhJS+NbQJibfZ/C3C+w38POSoJBFMcOuuRoO2cwfY9qhwh4aR/KqFWUF
X-Gm-Gg: AZFdTZe1FByQJwKDBXA8aGORvkG1Cn61ZVst1o7fKFYs+oN3ffjnPHKmVyZig2SXXu1
	QE2Uh7yo1w3iVzhXT5v79vucCLgjVDjj+CpOysBtkveYx4zCyxzoYJ4gLGTMMbgqPB6Ibyp0HtH
	PCJTYm3LpKsJVo0zYrzMvZoX3IhoqVP27bDIsFgIF/IIFwHgwnfylO+dizyFJ4o9FFv/X75a4qG
	OCIejw8Hild4xEJ+jSmtwpx1hebXWKBHOuTPMzq4T/Ki/Y4mqGO+hko2DvRrAg35RV7moRnK5DJ
	ptw3+KdSBWbXBlGFGhSrclwAow2GNVPlSaR48klRHdWKxEw3uNeX6mAaA0+5qG046qQjXDF59Ik
	CeQVWo+ZRUsq6xxsR2lgW26wzphpTcig/pQhfDDpQpwzjHwTuLdmPU4DEloeYOU9VnfWxZRsa5Y
	rptVcECDJ4XNDqMorfCBoQD91oYgjNfMIlb730O2IvZnrEpvTpOxvm6YSbpKXNv8WDtLOH7UTHI
	joqC0Qx1sowvgWkBBECFGP/2iu+556CrITU5DdHeq0wmDt09F4w1ZmDH98tn92+dPADN1EG9PCq
	fijT384klbFQuJ3R7zPENSQoiXdJAJxf3qO4otp3O0L0n9+5QCMZ3+WVi8NXWjsIK+u3BJ73uYv
	/ZOCJBcfsf/BhKe2W
X-Received: by 2002:a05:7300:81:b0:386:b4f1:dab0 with SMTP id 5a478bee46e88-38742bbf464mr578002eec.1.1796261747411;
        Wed, 02 Dec 2026 17:35:47 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:5b9e:6509:7a57:220])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm155432860eec.11.2026.12.02.17.35.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 17:35:46 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Wed, 02 Dec 2026 17:34:51 -0800
Subject: [PATCH 3/3] driver core: platform: tests: add shared primary
 fwnode swnode tests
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
Message-Id: <20261202-swnode-shared-primary-fix-v1-3-7ff23caaa1ed@gmail.com>
References: <20261202-swnode-shared-primary-fix-v1-0-7ff23caaa1ed@gmail.com>
In-Reply-To: <20261202-swnode-shared-primary-fix-v1-0-7ff23caaa1ed@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>
Cc: Johan Hovold <johan@kernel.org>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Daniel Scally <djrscally@gmail.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Bartosz Golaszewski <brgl@kernel.org>, driver-core@lists.linux.dev, 
 linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev

Add KUnit regression tests covering child platform devices that share a
parent's primary firmware node with a secondary software node, including
both unmanaged and managed software nodes, detachment via
set_primary_fwnode() before release, child-owned secondary software
nodes on a shared primary node, release of unregistered devices with a
managed software node, and removal via device_remove_software_node() on
a registered managed device.

Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/base/test/platform-device-test.c | 328 +++++++++++++++++++++++++++++++
 1 file changed, 328 insertions(+)

diff --git a/drivers/base/test/platform-device-test.c b/drivers/base/test/platform-device-test.c
index b0cc37d166ff..fd4f0e449089 100644
--- a/drivers/base/test/platform-device-test.c
+++ b/drivers/base/test/platform-device-test.c
@@ -421,10 +421,338 @@ static void platform_device_two_swnodes(struct kunit *test)
 			    "Expected errno == -EINVAL, got: %pe", pdev);
 }
 
+/*
+ * Check that unregistering a child platform device sharing its parent's
+ * primary firmware node leaves the parent's secondary software node intact
+ * and its reference count balanced.
+ */
+static void platform_device_swnode_shared_primary(struct kunit *test)
+{
+	struct platform_device_info parent_info, child_info;
+	struct platform_device *parent, *child;
+	struct fwnode_handle *fwnode, *swnode;
+
+	fwnode = kunit_kzalloc(test, sizeof(*fwnode), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, fwnode);
+	fwnode_init(fwnode, NULL);
+
+	parent_info = (struct platform_device_info){
+		.name = DEVICE_NAME,
+		.id = 0,
+		.fwnode = fwnode,
+		.swnode = &platform_device_test_swnode,
+	};
+
+	parent = kunit_platform_device_register_full(test, &parent_info);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, parent);
+
+	swnode = software_node_fwnode(&platform_device_test_swnode);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, swnode);
+	KUNIT_EXPECT_PTR_EQ(test, fwnode->secondary, swnode);
+
+	child_info = (struct platform_device_info){
+		.parent = &parent->dev,
+		.name = DEVICE_NAME,
+		.id = 1,
+		.fwnode = fwnode,
+	};
+
+	child = kunit_platform_device_register_full(test, &child_info);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, child);
+
+	kunit_platform_device_unregister(test, child);
+
+	KUNIT_EXPECT_PTR_EQ(test, fwnode->secondary, swnode);
+	KUNIT_EXPECT_PTR_EQ(test, software_node_fwnode(&platform_device_test_swnode),
+			    swnode);
+
+	kunit_platform_device_unregister(test, parent);
+
+	KUNIT_EXPECT_PTR_EQ(test, fwnode->secondary, NULL);
+	KUNIT_EXPECT_PTR_EQ(test, software_node_fwnode(&platform_device_test_swnode),
+			    NULL);
+
+	parent = kunit_platform_device_register_full(test, &parent_info);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, parent);
+	kunit_platform_device_unregister(test, parent);
+}
+
+/*
+ * Check that detaching a shared primary firmware node via set_primary_fwnode()
+ * before final release of a child device clears the child's fwnode without
+ * promoting or releasing the parent's secondary software node.
+ */
+static void platform_device_swnode_shared_primary_detached(struct kunit *test)
+{
+	struct platform_device_info parent_info, child_info;
+	struct platform_device *parent, *child;
+	struct fwnode_handle *fwnode, *swnode;
+
+	fwnode = kunit_kzalloc(test, sizeof(*fwnode), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, fwnode);
+	fwnode_init(fwnode, NULL);
+
+	parent_info = (struct platform_device_info){
+		.name = DEVICE_NAME,
+		.id = 0,
+		.fwnode = fwnode,
+		.swnode = &platform_device_test_swnode,
+	};
+
+	parent = kunit_platform_device_register_full(test, &parent_info);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, parent);
+
+	swnode = software_node_fwnode(&platform_device_test_swnode);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, swnode);
+
+	child_info = (struct platform_device_info){
+		.parent = &parent->dev,
+		.name = DEVICE_NAME,
+		.id = 1,
+		.fwnode = fwnode,
+	};
+
+	child = kunit_platform_device_register_full(test, &child_info);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, child);
+
+	/* Keep child alive past device_del() to simulate ACPI unbind before release. */
+	get_device(&child->dev);
+	kunit_platform_device_unregister(test, child);
+
+	set_primary_fwnode(&child->dev, NULL);
+	KUNIT_EXPECT_PTR_EQ(test, dev_fwnode(&child->dev), NULL);
+	KUNIT_EXPECT_PTR_EQ(test, fwnode->secondary, swnode);
+
+	put_device(&child->dev);
+
+	KUNIT_EXPECT_PTR_EQ(test, fwnode->secondary, swnode);
+	KUNIT_EXPECT_PTR_EQ(test, software_node_fwnode(&platform_device_test_swnode),
+			    swnode);
+
+	kunit_platform_device_unregister(test, parent);
+
+	KUNIT_EXPECT_PTR_EQ(test, fwnode->secondary, NULL);
+	KUNIT_EXPECT_PTR_EQ(test, software_node_fwnode(&platform_device_test_swnode),
+			    NULL);
+
+	parent = kunit_platform_device_register_full(test, &parent_info);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, parent);
+	kunit_platform_device_unregister(test, parent);
+}
+
+/*
+ * Check that unregistering a child platform device sharing a parent's primary
+ * firmware node with a managed secondary software node leaves the managed node
+ * attached and alive until the parent is unregistered.
+ */
+static void platform_device_managed_swnode_shared_primary(struct kunit *test)
+{
+	static const struct property_entry properties[] = {
+		PROPERTY_ENTRY_U32("foo", 42),
+		{ }
+	};
+	struct platform_device_info parent_info, child_info;
+	struct platform_device *parent, *child;
+	struct fwnode_handle *fwnode, *swnode;
+	u32 val = 0;
+	int ret;
+
+	fwnode = kunit_kzalloc(test, sizeof(*fwnode), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, fwnode);
+	fwnode_init(fwnode, NULL);
+
+	parent_info = (struct platform_device_info){
+		.name = DEVICE_NAME,
+		.id = 0,
+		.fwnode = fwnode,
+		.properties = properties,
+	};
+
+	parent = kunit_platform_device_register_full(test, &parent_info);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, parent);
+
+	swnode = fwnode->secondary;
+	KUNIT_ASSERT_TRUE(test, is_software_node(swnode));
+
+	child_info = (struct platform_device_info){
+		.parent = &parent->dev,
+		.name = DEVICE_NAME,
+		.id = 1,
+		.fwnode = fwnode,
+	};
+
+	child = kunit_platform_device_register_full(test, &child_info);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, child);
+
+	kunit_platform_device_unregister(test, child);
+
+	KUNIT_EXPECT_PTR_EQ(test, fwnode->secondary, swnode);
+	ret = fwnode_property_read_u32(swnode, "foo", &val);
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, val, 42);
+
+	child_info.id = 2;
+	child = kunit_platform_device_register_full(test, &child_info);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, child);
+
+	get_device(&child->dev);
+	kunit_platform_device_unregister(test, child);
+
+	set_primary_fwnode(&child->dev, NULL);
+	KUNIT_EXPECT_PTR_EQ(test, dev_fwnode(&child->dev), NULL);
+	KUNIT_EXPECT_PTR_EQ(test, fwnode->secondary, swnode);
+
+	put_device(&child->dev);
+
+	val = 0;
+	KUNIT_EXPECT_PTR_EQ(test, fwnode->secondary, swnode);
+	ret = fwnode_property_read_u32(swnode, "foo", &val);
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, val, 42);
+
+	kunit_platform_device_unregister(test, parent);
+
+	KUNIT_EXPECT_PTR_EQ(test, fwnode->secondary, NULL);
+}
+
+/*
+ * Check that a child platform device owning its own secondary software node on
+ * a shared parent primary firmware node detaches and releases that secondary
+ * software node when set_primary_fwnode(..., NULL) is called before release.
+ */
+static void platform_device_swnode_child_owned_on_shared_primary(struct kunit *test)
+{
+	struct platform_device_info parent_info, child_info;
+	struct platform_device *parent, *child;
+	struct fwnode_handle *fwnode, *swnode;
+
+	fwnode = kunit_kzalloc(test, sizeof(*fwnode), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, fwnode);
+	fwnode_init(fwnode, NULL);
+
+	parent_info = (struct platform_device_info){
+		.name = DEVICE_NAME,
+		.id = 0,
+		.fwnode = fwnode,
+	};
+
+	parent = kunit_platform_device_register_full(test, &parent_info);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, parent);
+
+	child_info = (struct platform_device_info){
+		.parent = &parent->dev,
+		.name = DEVICE_NAME,
+		.id = 1,
+		.fwnode = fwnode,
+		.swnode = &platform_device_test_swnode,
+	};
+
+	child = kunit_platform_device_register_full(test, &child_info);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, child);
+
+	swnode = software_node_fwnode(&platform_device_test_swnode);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, swnode);
+	KUNIT_EXPECT_PTR_EQ(test, fwnode->secondary, swnode);
+
+	get_device(&child->dev);
+	kunit_platform_device_unregister(test, child);
+
+	set_primary_fwnode(&child->dev, NULL);
+	KUNIT_EXPECT_PTR_EQ(test, fwnode->secondary, NULL);
+	KUNIT_EXPECT_PTR_EQ(test, dev_fwnode(&child->dev), swnode);
+
+	put_device(&child->dev);
+
+	KUNIT_EXPECT_PTR_EQ(test, software_node_fwnode(&platform_device_test_swnode),
+			    NULL);
+
+	child = kunit_platform_device_register_full(test, &child_info);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, child);
+
+	kunit_platform_device_unregister(test, child);
+	kunit_platform_device_unregister(test, parent);
+}
+
+/*
+ * Check that releasing an unregistered platform device with a managed
+ * secondary software node detaches and frees the managed node cleanly.
+ */
+static void platform_device_managed_swnode_unregistered_release(struct kunit *test)
+{
+	static const struct property_entry properties[] = {
+		PROPERTY_ENTRY_U32("foo", 42),
+		{ }
+	};
+	struct platform_device *pdev;
+	struct fwnode_handle *fwnode;
+	int ret;
+
+	fwnode = kunit_kzalloc(test, sizeof(*fwnode), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, fwnode);
+	fwnode_init(fwnode, NULL);
+
+	pdev = platform_device_alloc(DEVICE_NAME, PLATFORM_DEVID_NONE);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, pdev);
+
+	platform_device_set_fwnode(pdev, fwnode);
+	ret = device_create_managed_software_node(&pdev->dev, properties, NULL);
+	if (ret)
+		platform_device_put(pdev);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	KUNIT_EXPECT_TRUE(test, is_software_node(fwnode->secondary));
+
+	platform_device_put(pdev);
+
+	KUNIT_EXPECT_PTR_EQ(test, fwnode->secondary, NULL);
+}
+
+/*
+ * Check that calling device_remove_software_node() on a registered platform
+ * device with a managed secondary software node detaches the node cleanly and
+ * subsequent unregistration does not double-put it.
+ */
+static void platform_device_managed_swnode_registered_remove(struct kunit *test)
+{
+	static const struct property_entry properties[] = {
+		PROPERTY_ENTRY_U32("foo", 42),
+		{ }
+	};
+	struct platform_device_info pdevinfo;
+	struct platform_device *pdev;
+	struct fwnode_handle *fwnode;
+
+	fwnode = kunit_kzalloc(test, sizeof(*fwnode), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, fwnode);
+	fwnode_init(fwnode, NULL);
+
+	pdevinfo = (struct platform_device_info){
+		.name = DEVICE_NAME,
+		.id = PLATFORM_DEVID_NONE,
+		.fwnode = fwnode,
+		.properties = properties,
+	};
+
+	pdev = kunit_platform_device_register_full(test, &pdevinfo);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, pdev);
+	KUNIT_ASSERT_TRUE(test, is_software_node(fwnode->secondary));
+
+	device_remove_software_node(&pdev->dev);
+	KUNIT_EXPECT_PTR_EQ(test, fwnode->secondary, NULL);
+
+	kunit_platform_device_unregister(test, pdev);
+}
+
 static struct kunit_case platform_device_swnode_tests[] = {
 	KUNIT_CASE(platform_device_swnode_add_twice),
 	KUNIT_CASE(platform_device_swnode_as_primary),
 	KUNIT_CASE(platform_device_two_swnodes),
+	KUNIT_CASE(platform_device_swnode_shared_primary),
+	KUNIT_CASE(platform_device_swnode_shared_primary_detached),
+	KUNIT_CASE(platform_device_managed_swnode_shared_primary),
+	KUNIT_CASE(platform_device_swnode_child_owned_on_shared_primary),
+	KUNIT_CASE(platform_device_managed_swnode_unregistered_release),
+	KUNIT_CASE(platform_device_managed_swnode_registered_remove),
 	{}
 };
 

-- 
2.56.1.915.g69d5ec7298-goog

