Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644609;
	b=w4dQpvmfHMmQqyuTRLcihwAZeqLgxY5ugNPH9V1KI0RZ1eXECEwbs2XfMuAN7s4xDcM5
	 vprqFgYleVsDakIlcir6UxEYr388hPvvGjmZUf0vxpx+j48ksMNMcZ5KiTpLjDYkQmWuI
	 zHi8Ez/3aIzetdI7OQNh6r2FZxNrgEOlhYd/hnIlFavpXiqiaThX5tSXrLMYxwam29LFB
	 aeuBnW8z4tshVdH93uuwiZBObH0pwMd5vzT/Xq0emJaUi0GCDyffsoA/GGCrvBvMhHTLK
	 N74vb1Q5VqjJuqJwa6ZwzjfAQDP3jioS/dis6c23avV7uISICsspeyao+UwCEXLcX6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644609;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=Y+fFhUDih6MLgo/UhTLbeqwXBqrf9o+ROu8PZzgGAP4=;
	b=mptbSEsKcMrPcTEy+bjoltPyXQG5MfXpKBtikj2k+fbGTuhlqRMMpVTbBsptZIkRyUQA
	 Cbon5Nl0+c3iAxO7sO8Ten7OirElQaoxgKiv4lulEzSUXU6oDAY34lzVAe2AVEn+viHar
	 qfcghAbJI7b3qCAte/y5izo0Xpa9u/kn7hr14TLl23kA/RZ2x7Uk7xNElp2HsWkexSyry
	 RR4CQGA4b4hx+q+apm+bTcoa8vGFUwljAXHxVDgrgWooI1U6N83E7RGwh1GWGfZRvxyE/
	 nkuBNbevBBzlwIv49XvE9rfmJ55Qi/nX/prn+BDnlFU6mZ4tR+LXsRseK6DIeAeMh4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="i//o3M1N";
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33FFF606A321;
	Mon,  7 Dec 2026 11:56:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33FFF606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i//o3M1N
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796644608; x=1828180608;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Y+fFhUDih6MLgo/UhTLbeqwXBqrf9o+ROu8PZzgGAP4=;
  b=i//o3M1NuTzz2jTRoidtaL5TuQjrxkJ3sQiL4/rI8Jy7m9jvXivzfVas
   hTGmu+oVRYDKNfh89lg7andMWgKJ6b2Y2jRLOQYaIcD7Nvlb9gV4VQR0f
   mfa1Peb3WQthbdZRYEmddgsL5FPGGY66NzGtXfv8gWeT5hy+/K/yESr84
   TJtWyyta4wuuwGEHNf/fHQy902RQhzZrzXjCCkFb6QPaJ2reShGAi0hwj
   W66ApMVZDpy7ToGHU0uz2o16Evb4UCvpnsR90f3lzgw8zZnTvPecp6Oev
   EImhTIyF0IDjUV7Dx9v2T1dvQxVHABE12k4SwIAgBNwLCLv4s3lYVCI9y
   w==;
X-CSE-ConnectionGUID: vX0xp4WnTQWqYupAzuqcQw==
X-CSE-MsgGUID: yuN62tWNRTiLkkf4lG2Gjg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5561215"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5561215"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 03:39:56 -0800
X-CSE-ConnectionGUID: mcop1nrzTH+dSpErEKllhA==
X-CSE-MsgGUID: xqwg731qT2CMskQ60HYdcg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14944472"
Received: from carterle-desk.ger.corp.intel.com (HELO localhost) ([10.245.245.251])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 03:39:53 -0800
Date: Mon, 7 Dec 2026 13:39:50 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Cesar Cibrian <cesarcibrian.ai@gmail.com>
Cc: Lee Jones <lee@kernel.org>, Danilo Krummrich <dakr@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Daniel Scally <djrscally@gmail.com>, mfd@lists.linux.dev,
	driver-core@lists.linux.dev, linux-i2c@vger.kernel.org,
	linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] mfd: core: Remove software node after unregistering
 platform device
Message-ID: <axabBlp2kJ_nSuip@ashevche-desk.local>
References: <20261206005755.27703-1-cesarcibrian.ai@gmail.com>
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
Content-Disposition: inline
In-Reply-To: <20261206005755.27703-1-cesarcibrian.ai@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sat, Dec 05, 2026 at 04:57:55PM -0800, Cesar Cibrian wrote:
> mfd_add_device() attaches cell->swnode before calling
> platform_device_add(), but mfd_remove_devices_fn() calls
> device_remove_software_node() before platform_device_unregister().
> 
> If the child driver propagates dev_fwnode() to a sub-device (for
> example, i2c-designware sharing its fwnode with the i2c_adapter
> device on Intel LPSS), removing the software node first clears
> fwnode->secondary while the sub-device is still registered. When
> platform_device_unregister() subsequently tears down the child,
> software_node_notify_remove() sees dev_to_swnode() == NULL on the
> sub-device and skips cleanup, leaking a swnode reference and
> leaving a stale sysfs symlink that triggers a warning on rebind:
> 
> sysfs: cannot create duplicate filename '/kernel/software_nodes/node0/i2c-0'
> 
> Move device_remove_software_node() after platform_device_unregister()
> so the secondary software node link stays intact until the child
> driver and any sub-devices have been torn down, while still detaching
> cell->swnode synchronously before mfd_remove_devices() returns rather
> than deferring to platform_device_release().
> 
> With DEV_FLAG_SWNODE_ADDED, set_primary_fwnode(dev, NULL) called from
> acpi_unbind_one() moves the secondary node attached by this device
> onto dev->fwnode and clears the shared fn->secondary, so the
> subsequent device_remove_software_node() drops the reference taken in
> mfd_add_device(). Without ACPI, dev->fwnode is not detached on unbind,
> so device_remove_software_node() clears the secondary node directly.

> This change strictly depends on "driver core: swnode: only release
> owned secondary software nodes"; without it, reordering leaves a
> shared ACPI primary node with a dangling fn->secondary
> (use-after-free on rebind).

This paragraph is not required inside the commit message and can be
moved to the comment block after '---' line below.

...

Thanks, LGTM now,
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

I also think the best is to route via driver core tree.

-- 
With Best Regards,
Andy Shevchenko


