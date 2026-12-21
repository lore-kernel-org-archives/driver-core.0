Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859864;
	b=2heeNeASpHrdnWMyk5Cz/4PAJBvh+JcUF2JXCY0qQiw/+1olc9es86cMoWaDO8fiP/vD
	 6ZyEKlxws2+Rwj+9waOLWw1eF8B8ZOpZCBB8dkABd2HzREg9J9H9eN5GVtgEaKV8M9zGx
	 7NzIiFhmsticQz0PSxyk8jj6j8AgjOZ+jeW2bh01o9yqcDD4FYa+BaJEV348eMrYHPPkO
	 gum5hpQ9ZoxmErguf6LMm4HI35rDRZVzOoqdgIoHQpbZc57gl9wrVA8xvTMRSpYTUT3F7
	 NRAali1MccbOKeJUIuusjPpN6VJbVPWcXIj2QGBERq/WkqM8cRTHC0HkGyPh3eKm6LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859864;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=H/dd8dYSv4uQdHZyJoRztEBGechFIbdD20cgRFo38nQ=;
	b=OZWwpQEbkUZs4/WYdixxEhheoEuPPqCu96WQuh8CJfE2AQnLmgXe2d/NLk3tNBaS/YPn
	 jneZYaFaHl5Oqx5AoGQRqCgKjJ+6mk9AbyW+DI5Fech//EsJxhW3odzwA1TlZGoX/D6+v
	 zOyqr9a7Dvn6Nl0jYHNJEdsFk74XyRE7MUvDGgZLYhEf0PBU1uvcVMDDEnR4txVMW09gf
	 pwUKgkqBOQM5vGVTKXFsflDz9UyCEwl3wE/tsoNuLfS4prQ+7wRnqBS2Uqs7PbVuOkBnm
	 cu++VhI4ZTZxAbBQQOpBxMZnsbRjzI4alNGW0VKoJTv8ObWaXbkYdIRPRNZMtNHmfIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=CbaORpDi;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8485D606A334;
	Mon, 21 Dec 2026 13:31:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8485D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=CbaORpDi
Received: from lgs.. (unknown [101.76.242.43])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71b410fbd;
	Mon, 21 Dec 2026 21:30:58 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: stable@vger.kernel.org,
	gregkh@linuxfoundation.org,
	sashal@kernel.org
Cc: abelvesa@kernel.org,
	peng.fan@nxp.com,
	Frank.Li@nxp.com,
	shengjiu.wang@nxp.com,
	sboyd@kernel.org,
	jbrunet@baylibre.com,
	dan.carpenter@linaro.org,
	johan@kernel.org,
	dakr@kernel.org,
	rafael@kernel.org,
	driver-core@lists.linux.dev,
	linux-clk@vger.kernel.org,
	imx@lists.linux.dev,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: [PATCH 6.12.y 1/4] driver core: auxiliary bus: add device creation helpers
Date: Mon, 21 Dec 2026 21:30:53 +0800
Message-ID: <20261221133056.1013075-2-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221133056.1013075-1-liguangshuo@mail.sdu.edu.cn>
References: <20261221133056.1013075-1-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa298cc595103a1kunm3f6adaf1fd25d
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaGEgfVklJSh1JQh1DSBhOSFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9JVU9IWVdZFhoPEhUdFFlBWU9LSFVKS0lCTU
	hKVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=CbaORpDi1X3fOx136O15AkhyQPkDB9hjgawkGIeDM8nBTGsIAScvy74qd3U4P/kVD+Sjqz5YkfwMzJ4RZcH0gyR4SQSkWXlBS4+YV0ZfP3v/WlH1kFm+nc8V23yfV+yys3l6XlZwj1JwpGNwQRJczPIa5fHhwETmlgJ6fS7+U2M=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=H/dd8dYSv4uQdHZyJoRztEBGechFIbdD20cgRFo38nQ=;
	h=date:mime-version:subject:message-id:from;

From: Jerome Brunet <jbrunet@baylibre.com>

commit eaa0d30216c1d54b157ea0ad7f35ba76f6e9a825 upstream.

Add helper functions to create a device on the auxiliary bus.

This is meant for fairly simple usage of the auxiliary bus, to avoid having
the same code repeated in the different drivers.

Suggested-by: Stephen Boyd <sboyd@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>
Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
Reviewed-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Reviewed-by: Ira Weiny <ira.weiny@intel.com>
Link: https://lore.kernel.org/r/20250218-aux-device-create-helper-v4-1-c3d7dfdea2e6@baylibre.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/base/auxiliary.c      | 108 ++++++++++++++++++++++++++++++++++
 include/linux/auxiliary_bus.h |  17 ++++++
 2 files changed, 125 insertions(+)

diff --git a/drivers/base/auxiliary.c b/drivers/base/auxiliary.c
index 7823888af4f6..70685369f34b 100644
--- a/drivers/base/auxiliary.c
+++ b/drivers/base/auxiliary.c
@@ -414,6 +414,114 @@ void auxiliary_driver_unregister(struct auxiliary_driver *auxdrv)
 }
 EXPORT_SYMBOL_GPL(auxiliary_driver_unregister);
 
+static void auxiliary_device_release(struct device *dev)
+{
+	struct auxiliary_device *auxdev = to_auxiliary_dev(dev);
+
+	kfree(auxdev);
+}
+
+/**
+ * auxiliary_device_create - create a device on the auxiliary bus
+ * @dev: parent device
+ * @modname: module name used to create the auxiliary driver name.
+ * @devname: auxiliary bus device name
+ * @platform_data: auxiliary bus device platform data
+ * @id: auxiliary bus device id
+ *
+ * Helper to create an auxiliary bus device.
+ * The device created matches driver 'modname.devname' on the auxiliary bus.
+ */
+struct auxiliary_device *auxiliary_device_create(struct device *dev,
+						 const char *modname,
+						 const char *devname,
+						 void *platform_data,
+						 int id)
+{
+	struct auxiliary_device *auxdev;
+	int ret;
+
+	auxdev = kzalloc(sizeof(*auxdev), GFP_KERNEL);
+	if (!auxdev)
+		return NULL;
+
+	auxdev->id = id;
+	auxdev->name = devname;
+	auxdev->dev.parent = dev;
+	auxdev->dev.platform_data = platform_data;
+	auxdev->dev.release = auxiliary_device_release;
+	device_set_of_node_from_dev(&auxdev->dev, dev);
+
+	ret = auxiliary_device_init(auxdev);
+	if (ret) {
+		kfree(auxdev);
+		return NULL;
+	}
+
+	ret = __auxiliary_device_add(auxdev, modname);
+	if (ret) {
+		/*
+		 * It may look odd but auxdev should not be freed here.
+		 * auxiliary_device_uninit() calls device_put() which call
+		 * the device release function, freeing auxdev.
+		 */
+		auxiliary_device_uninit(auxdev);
+		return NULL;
+	}
+
+	return auxdev;
+}
+EXPORT_SYMBOL_GPL(auxiliary_device_create);
+
+/**
+ * auxiliary_device_destroy - remove an auxiliary device
+ * @auxdev: pointer to the auxdev to be removed
+ *
+ * Helper to remove an auxiliary device created with
+ * auxiliary_device_create()
+ */
+void auxiliary_device_destroy(void *auxdev)
+{
+	struct auxiliary_device *_auxdev = auxdev;
+
+	auxiliary_device_delete(_auxdev);
+	auxiliary_device_uninit(_auxdev);
+}
+EXPORT_SYMBOL_GPL(auxiliary_device_destroy);
+
+/**
+ * __devm_auxiliary_device_create - create a managed device on the auxiliary bus
+ * @dev: parent device
+ * @modname: module name used to create the auxiliary driver name.
+ * @devname: auxiliary bus device name
+ * @platform_data: auxiliary bus device platform data
+ * @id: auxiliary bus device id
+ *
+ * Device managed helper to create an auxiliary bus device.
+ * The device created matches driver 'modname.devname' on the auxiliary bus.
+ */
+struct auxiliary_device *__devm_auxiliary_device_create(struct device *dev,
+							const char *modname,
+							const char *devname,
+							void *platform_data,
+							int id)
+{
+	struct auxiliary_device *auxdev;
+	int ret;
+
+	auxdev = auxiliary_device_create(dev, modname, devname, platform_data, id);
+	if (IS_ERR(auxdev))
+		return auxdev;
+
+	ret = devm_add_action_or_reset(dev, auxiliary_device_destroy,
+				       auxdev);
+	if (ret)
+		return ERR_PTR(ret);
+
+	return auxdev;
+}
+EXPORT_SYMBOL_GPL(__devm_auxiliary_device_create);
+
 void __init auxiliary_bus_init(void)
 {
 	WARN_ON(bus_register(&auxiliary_bus_type));
diff --git a/include/linux/auxiliary_bus.h b/include/linux/auxiliary_bus.h
index 31762324bcc9..360e155c3670 100644
--- a/include/linux/auxiliary_bus.h
+++ b/include/linux/auxiliary_bus.h
@@ -254,6 +254,23 @@ int __auxiliary_driver_register(struct auxiliary_driver *auxdrv, struct module *
 
 void auxiliary_driver_unregister(struct auxiliary_driver *auxdrv);
 
+struct auxiliary_device *auxiliary_device_create(struct device *dev,
+						 const char *modname,
+						 const char *devname,
+						 void *platform_data,
+						 int id);
+void auxiliary_device_destroy(void *auxdev);
+
+struct auxiliary_device *__devm_auxiliary_device_create(struct device *dev,
+							const char *modname,
+							const char *devname,
+							void *platform_data,
+							int id);
+
+#define devm_auxiliary_device_create(dev, devname, platform_data)     \
+	__devm_auxiliary_device_create(dev, KBUILD_MODNAME, devname,  \
+				       platform_data, 0)
+
 /**
  * module_auxiliary_driver() - Helper macro for registering an auxiliary driver
  * @__auxiliary_driver: auxiliary driver struct
-- 
2.43.0

