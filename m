Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796540877;
	b=yRv0CoibL/5xq/P8APYP4SazHKaLRVp+TZ9Qd+M7c7BiaRn5lMDJ9Y7qZOvnJ46KFXrq
	 ITIfyNP5XjKIav8bEFrQb6gyprqT+KKE8tra7+1ItEp/kwfQJs8R7XbjiTEjXU2jETSan
	 7Mhhh4SnJ7hx1eFyJMvoTecX7ztDXxO+sv9uuCzatbhx35jq9AozceiHNP549dIaGRjqc
	 4sqIvn46jVGk8/x5u/gVTSENdBLIsAY8v+FYQFS+Uh+S0ptfVY+0BwOgrEOZy5dvdfNU4
	 CJUiCuF0+rhs4rKLm+klI09+TsTQ8F521p0AH6YmBpdGUJVo3MOvI2Jdl8oMn6NZzOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796540877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=G1lg4L8WuFri6efpvwoH6OtJVXEL5iHPHP50a4q4oOs=;
	b=R6kiv6o8H2qzqviOFhQP+gcxjHPiAuHjftxhgrALCv0UBLN5p/7BGdvS7dYXZy6PKMcD
	 YDjox0b22nzILxYxBHbcAxdf/kWdT6xL3LnWn2+zf2NXndsJi3j0qXTuxhGzL1A4Jntb3
	 +aKi0zLAwBJhhaq3gi6UeFBmqQOGB1fTYNfrcb/NT94BaY6tfe7/EklsH+nvlPyGPgo7F
	 0HjYFcQ0NcazmWC1PrS7ieEjZ+1JoHmJ+W2ygqFbjoj2hSk3+RdEDG01+v5yXmDT+TnHG
	 T0EfIYvjagFhm1xi/5LTGgv+GmMHt2QRWj4xlffumcqQUPfCDCt9kahfX9ViVvNbw8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="GCb6/JwO";
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C6DB606A322
	for <driver-core@lists.linux.dev>; Sun,  6 Dec 2026 07:07:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C6DB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GCb6/JwO
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so3924531c88.1
        for <driver-core@lists.linux.dev>; Sat, 05 Dec 2026 23:07:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796540876; x=1797145676; darn=lists.linux.dev;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=G1lg4L8WuFri6efpvwoH6OtJVXEL5iHPHP50a4q4oOs=;
        b=GCb6/JwOhNaZdlINLlrOcE+bW5g+fkbFBjuGRNL2uX0Wrw6XLyK2g7ajWoXcjDZNqV
         TVxJClgkPDyrUL1E5fsFaLLq3YDrwQzeDzjt8F6ZQxM0sBLd8biCNaJPYCHI2+gUm0MH
         7Dz+k2qP2/A0sr5ttn8QSwQb+fo5rQ4YbNrEIDPqctQozY/yx2I/26GaI2ZeiV3OIHbD
         IgMS0nk07yh3bfmeQtLd7uGYKA4ohrOVCPmICQduGbdCEUdMbB9DFGZNU3vyPGlwY58d
         KiKMvNtmz/gcypggYvds7aoEcPREsGx/uakJP0AjxxDetcz/HT3TxXIMG21Y1GfFWE6j
         eeCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796540876; x=1797145676;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=G1lg4L8WuFri6efpvwoH6OtJVXEL5iHPHP50a4q4oOs=;
        b=gTA0g1ETIgFMx2q3urkFmAgoGZNUPbRjCFe6rF5vxF3ZtRNGhOAFiSXy6Mi0Hykic0
         LxtkYId82ZNt7E/8BoyGGL+ioKPU2sCy7cQqEAene6O7n7hBmzb7qB7GFhCP9ZKShxpP
         rB2CEoAkSIg/jnWsoPCUD+B/FvsxsNs2fX+jBfC12NS8Z044OdWQMtT01yJLPGRhmdHC
         8htpqcQ9lve6Wt3sgcHRpoLJVxRBsF61uvemhbxeaEOREYE3w2hhQg5MQacMu8BWD4Ks
         ahygFDlP6Yf7JxOHq+ei+8zmQutHFXVwgVc8E3QTupiqU/6LmHmfZgGYEFUU3YFZxTYr
         O06A==
X-Forwarded-Encrypted: i=1; AL+hErGYUhMdz3CqGiL3XdjOyKiacN+0hWCvdZsv2d2uwYnihHDHS/rlU7+6/zppJ6Z97xtfOHw0wsGtgK5Gpg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFC6uIDQQ7XFBkTvXS5ukmREL1pDNkdaN0bNezqGE5pGXaomDJA
	0Se7r8PBesHDThtDxUxWziPDouEwXxCqZRFn0ITouHAwKx6rS9g1tDtR
X-Gm-Gg: AZFdTZdr4Y6dcrURKWVfrP3Za+4c/GO8a9B0PYquzxJceA5h+UWMl7ktALCvJPe9Hue
	cUZKYhaXegr1Xq8GXfsNtwL5bvyUl97PpdKQM1GGuFgIE/JYbc9Cxph1LO6r5ybBcUOxdEnFPcY
	c7TUqkWyTBqfr3TVJLTD+c8vzM2AhT0ndRtaZAXFYdo+JOrCVMLKKu6PtGB196zIe9CqqlJF/Wx
	6RNYNTKutrTOpZ7DOe5XWIleEgeVzOZ721oYHUJczFACduuLEivSvqiVNhniVTFASNYjqk+h6oR
	efsmtrcuGwgNSby9TrauvwQrhUATzWH/Co91Z0qWt74W1Tf8N2clNGlFPEEMmiu0nF4tY+2F0uN
	iFJ/VW+KS4BRLs4cVyHPr/lcukBFXBzeuRU+b8mT83oRCy0gUqdplRXl+PJfYJKTzk9/yastS7l
	7Ad/Z98qJoTpLdoFm6DhXas0BTuYKrelR5w7G0ljtkIAwyKXdwD4uZ1k6F+e1B5m8+Tu9tbsrk8
	iuvcCVcl1PRNNH/D8Mhl8Xhj6fEk+W+d6qhwLugsmmGCnt1PbSLn8X8ZyU6m+npXLsSsoh25E5F
	DuAnzbH/rEwGiqIY66jBNUlUjmrg+euvUW1UdvKm/1FdV46WcqEYjzmxaUqs4oK4JcIeJw==
X-Received: by 2002:a05:693c:62dc:b0:386:c960:278 with SMTP id 5a478bee46e88-38752154359mr7297186eec.17.1796540876258;
        Sat, 05 Dec 2026 23:07:56 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:9c1c:d617:9ac7:42d5])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c17a3sm30352912eec.11.2026.12.05.23.07.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 23:07:55 -0800 (PST)
Date: Sat, 05 Dec 2026 23:07:54 -0800
Message-ID: <052097db57228acd881b7684032e7eb0@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Danilo Krummrich <dakr@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Daniel Scally <djrscally@gmail.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	driver-core@lists.linux.dev,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 1/3] driver core: swnode: only release owned secondary software nodes
In-Reply-To: <DND6ANHABYLV.2KXFHPR0YSA58@kernel.org>
References: <20261202-swnode-shared-primary-fix-v1-0-7ff23caaa1ed@gmail.com> <20261202-swnode-shared-primary-fix-v1-1-7ff23caaa1ed@gmail.com> <DND6ANHABYLV.2KXFHPR0YSA58@kernel.org>
X-Mailing-List: driver-core@lists.linux.dev
List-Id: <driver-core.lists.linux.dev>
List-Post: <mailto:driver-core@lists.linux.dev>
List-Help: <mailto:driver-core+help@lists.linux.dev>
List-Subscribe: <mailto:driver-core+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:driver-core+unsubscribe@lists.linux.dev>
List-Owner: <mailto:driver-core+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Danilo,

On Sun, Dec 06, 2026 at 12:03:54AM +0100, Danilo Krummrich wrote:
> On Thu Dec 3, 2026 at 2:34 AM CET, Dmitry Torokhov wrote:
> > diff --git a/drivers/base/core.c b/drivers/base/core.c
> > index 44f79f427b6b..673dc5941019 100644
> > --- a/drivers/base/core.c
> > +++ b/drivers/base/core.c
> > @@ -5250,12 +5250,19 @@ void set_primary_fwnode(struct device *dev, struct fwnode_handle *fwnode)
> >  		dev->fwnode = fwnode;
> >  	} else {
> >  		if (fwnode_is_primary(fn)) {
> > -			dev->fwnode = fn->secondary;
> > -
> > -			/* Skip nullifying fn->secondary if the primary is shared */
> > -			if (parent && fn == parent->fwnode)
> > +			/*
> > +			 * If the primary fwnode is shared with the parent and
> > +			 * this device did not attach the secondary node, clear
> > +			 * dev->fwnode without leaving it pointing to the
> > +			 * parent's secondary node or modifying fn->secondary.
> > +			 */
> > +			if (parent && fn == parent->fwnode &&
> > +			    !dev_swnode_added(dev)) {
> > +				dev->fwnode = NULL;
> >  				return;
> > +			}
>
> I think the Sashiko report [1] is valid (though it was present before this patch
> as well).
>
> I think we need to preserve the borrowed secondary when detaching a non-shared
> primary, and ensure device release drops only references the device actually
> owns.
>
> [1] https://sashiko.dev/#/patchset/20261202-swnode-shared-primary-fix-v1-0-7ff23caaa1ed%40gmail.com

Right, I agree. set_primary_fwnode(dev, NULL) already preserves the
borrowed secondary when "fn != parent->fwnode", so the gap is in
platform_device_release() and i2c_unregister_device(), which call
fwnode_handle_put(dev_fwnode(dev)) assuming
device_remove_software_node() cleared any secondary node first.

Before I send v2, which direction do you prefer?

1. Track borrowed dev->fwnode pointers with DEV_FLAG_FWNODE_BORROWED and
   add device_put_fwnode() in a prep patch (diff below, against the
   series base). This also covers ipu-bridge.c and mipi-disco-img.c,
   which write primary->secondary directly without ERR_PTR(-ENODEV).

2. Move fwnode_is_primary() to include/linux/fwnode.h and guard the put:

	device_remove_software_node(dev);
	fwnode = dev_fwnode(dev);
	if (fwnode_is_primary(fwnode))
		fwnode_handle_put(fwnode);

   Smaller diff, though ipu-bridge.c and mipi-disco-img.c stay exposed
   until fixed separately. Those two can't set ERR_PTR(-ENODEV) ahead of
   DEV_FLAG_SWNODE_ADDED, since fwnode_is_primary() returning true is
   what keeps device_remove_software_node() from dropping their ref.

I lean toward option 1 since it makes ownership explicit instead of
relying on ERR_PTR(-ENODEV). Longer term it may be worth reworking how
primary and secondary fwnodes are stacked and refcounted, though that is
beyond a stable fix.

Thanks.

-- 
Dmitry

diff --git a/drivers/base/core.c b/drivers/base/core.c
index 44f79f427b6b..460dc2485160 100644
--- a/drivers/base/core.c
+++ b/drivers/base/core.c
@@ -5252,16 +5252,18 @@ void set_primary_fwnode(struct device *dev, struct fwnode_handle *fwnode)
 		if (fwnode_is_primary(fn)) {
 			dev->fwnode = fn->secondary;
 
-			/* Skip nullifying fn->secondary if the primary is shared */
-			if (parent && fn == parent->fwnode)
-				return;
-
-			/* Set fn->secondary = NULL, so fn remains the primary fwnode */
-			fn->secondary = NULL;
+			/*
+			 * Set fn->secondary = NULL so fn remains the primary
+			 * fwnode, unless the primary is shared with the parent.
+			 */
+			if (!(parent && fn == parent->fwnode))
+				fn->secondary = NULL;
 		} else {
 			dev->fwnode = NULL;
 		}
 	}
+
+	dev_assign_fwnode_borrowed(dev, dev->fwnode);
 }
 EXPORT_SYMBOL_GPL(set_primary_fwnode);
 
@@ -5279,10 +5281,12 @@ void set_secondary_fwnode(struct device *dev, struct fwnode_handle *fwnode)
 	if (fwnode)
 		fwnode->secondary = ERR_PTR(-ENODEV);
 
-	if (fwnode_is_primary(dev->fwnode))
+	if (fwnode_is_primary(dev->fwnode)) {
 		dev->fwnode->secondary = fwnode;
-	else
+	} else {
 		dev->fwnode = fwnode;
+		dev_assign_fwnode_borrowed(dev, fwnode);
+	}
 }
 EXPORT_SYMBOL_GPL(set_secondary_fwnode);
 
@@ -5367,9 +5371,29 @@ void device_set_node(struct device *dev, struct fwnode_handle *fwnode)
 {
 	dev->fwnode = fwnode;
 	dev->of_node = to_of_node(fwnode);
+	dev_clear_fwnode_borrowed(dev);
 }
 EXPORT_SYMBOL_GPL(device_set_node);
 
+/**
+ * device_put_fwnode - Drop the reference to a device's firmware node.
+ * @dev: Device whose firmware node reference is to be dropped.
+ *
+ * Release the firmware node reference held by @dev, matching the lookup
+ * precedence of dev_fwnode(): if an OF node is attached, drop its reference
+ * via of_node_put(); otherwise drop the reference to dev->fwnode unless it was
+ * assigned as a borrowed reference via set_primary_fwnode() or
+ * set_secondary_fwnode().
+ */
+void device_put_fwnode(struct device *dev)
+{
+	if (IS_ENABLED(CONFIG_OF) && dev->of_node)
+		of_node_put(dev->of_node);
+	else if (!dev_fwnode_borrowed(dev))
+		fwnode_handle_put(dev->fwnode);
+}
+EXPORT_SYMBOL_GPL(device_put_fwnode);
+
 /**
  * get_dev_from_fwnode - Obtain a reference count of the struct device the
  * struct fwnode_handle is associated with.
diff --git a/drivers/base/platform.c b/drivers/base/platform.c
index 9317bb2ece2a..b71c8149a553 100644
--- a/drivers/base/platform.c
+++ b/drivers/base/platform.c
@@ -604,7 +604,7 @@ static void platform_device_release(struct device *dev)
 	 * Must be done after device_remove_software_node() which may have
 	 * freed a secondary firmware node and cleared the fwnode pointer.
 	 */
-	fwnode_handle_put(dev_fwnode(dev));
+	device_put_fwnode(dev);
 
 	kfree(pa->pdev.dev.platform_data);
 	kfree(pa->pdev.mfd_cell);
diff --git a/drivers/i2c/i2c-core-base.c b/drivers/i2c/i2c-core-base.c
index 3f411a7ff592..55157e94e284 100644
--- a/drivers/i2c/i2c-core-base.c
+++ b/drivers/i2c/i2c-core-base.c
@@ -1071,7 +1071,7 @@ void i2c_unregister_device(struct i2c_client *client)
 	 * Must be done after device_remove_software_node() which may have
 	 * freed a secondary firmware node and cleared the fwnode pointer.
 	 */
-	fwnode_handle_put(dev_fwnode(&client->dev));
+	device_put_fwnode(&client->dev);
 	device_unregister(&client->dev);
 }
 EXPORT_SYMBOL_GPL(i2c_unregister_device);
diff --git a/include/linux/device.h b/include/linux/device.h
index 6b082c638d45..5edb70d638e6 100644
--- a/include/linux/device.h
+++ b/include/linux/device.h
@@ -608,6 +608,10 @@ struct device_physical_location {
  *		device and took a reference to the device's software node.
  *		Indicates to software_node_notify_remove() that it should drop
  *		the reference.
+ * @DEV_FLAG_FWNODE_BORROWED: Set if dev->fwnode was assigned without taking a
+ *		reference via set_primary_fwnode() or set_secondary_fwnode().
+ *		Indicates to device_put_fwnode() that it should not drop a
+ *		reference to dev->fwnode.
  * @DEV_FLAG_COUNT: Number of defined struct_device_flags.
  */
 enum struct_device_flags {
@@ -622,6 +626,7 @@ enum struct_device_flags {
 	DEV_FLAG_OFFLINE_DISABLED = 8,
 	DEV_FLAG_OFFLINE = 9,
 	DEV_FLAG_SWNODE_NOTIFIED = 10,
+	DEV_FLAG_FWNODE_BORROWED = 11,
 
 	DEV_FLAG_COUNT
 };
@@ -844,6 +849,7 @@ __create_dev_flag_accessors(of_node_reused, DEV_FLAG_OF_NODE_REUSED);
 __create_dev_flag_accessors(offline_disabled, DEV_FLAG_OFFLINE_DISABLED);
 __create_dev_flag_accessors(offline, DEV_FLAG_OFFLINE);
 __create_dev_flag_accessors(swnode_notified, DEV_FLAG_SWNODE_NOTIFIED);
+__create_dev_flag_accessors(fwnode_borrowed, DEV_FLAG_FWNODE_BORROWED);
 
 #undef __create_dev_flag_accessors
 
@@ -1283,6 +1289,7 @@ int device_online(struct device *dev);
 void set_primary_fwnode(struct device *dev, struct fwnode_handle *fwnode);
 void set_secondary_fwnode(struct device *dev, struct fwnode_handle *fwnode);
 void device_set_node(struct device *dev, struct fwnode_handle *fwnode);
+void device_put_fwnode(struct device *dev);
 int device_add_of_node(struct device *dev, struct device_node *of_node);
 void device_remove_of_node(struct device *dev);
 void device_set_of_node_from_dev(struct device *dev, const struct device *dev2);
