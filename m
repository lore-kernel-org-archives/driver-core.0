Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798707266;
	b=41K+dnEYnyen/l98MJUrqHfxnnVqOlywHE22ogymCZEKQsK+/anaffv3rn1sHlZh22XW
	 VZ2Rw4GML8dIqKGyBB9w0LcrJ23YA3iw+a5GR57EDQyu+CrcOV3u/eY+QSMQH3nlftmtV
	 V2PvCMK3Ai2VY5fv2sj7LW8EMA60ynYRXl1JXXhPCJOYYXhsG9Scw0F8eYzdBELqPuCzG
	 LvMOzC34YCVRhUMe1DOo4AHjiFPRus7vfWy7lo7NHS92ctdH9r+KBie0VNgB9kYLw56Ia
	 O0WKsm//D66KLy7ETs5cbfHtWRBJJY53ze7DlrPaiipCHl2hFhO2G1jgSMbiEYku28g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798707266;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=u8gs5six7ZvJPWXo6mfFNvxVn5pnzXrs4/PdbRj8oO4=;
	b=wtaTKNcm2llohB35PXetBOu27ZYQohIt73iUavJkuqZsZlEX7GiY0zl2KMJ5fZ983tTK
	 r/yaEdyveMuvCFyU9z+jKnoOpjg3XSFqTuoDgLRiSwUSDm5w+wF6sGnA/6CUICtmn/676
	 wqTaIyjHd6IAvgoKsNhC3Ok5/0uBBtf25mQyThbW7nmnPtpXV1bg/+5BSmsdfwNiAUsFD
	 871YYwMiR8TrURa6afD4MrgAw1yqXdxeKGeSxFQfkbGS3bafp/SaoJ/WoeFMFVRB2BpwO
	 HyA3Tj7R8YZUGUqSovrVAG0jhXJtMk+f8RKD1kTEYqbfJLbP4H/ElOM65CW7bPZJXkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=L3PnO4Gy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8012A606A31F
	for <driver-core@lists.linux.dev>; Thu, 31 Dec 2026 08:54:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=L3PnO4Gy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 973C91F008B4;
	Thu, 31 Dec 2026 08:54:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798707266;
	bh=u8gs5six7ZvJPWXo6mfFNvxVn5pnzXrs4/PdbRj8oO4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=L3PnO4Gy1p03Kw1JcCihjwtCcRRO5ghyEIcG18BzPCVP1EFnQWrMtqlMz7CEp6us2
	 hdDDyKde3Jugq593gS/jsUpn7LUsvbJJuqXLd1ymxypdWgcFyckf1jiUnf46+E1wtE
	 s+zqI1JSv+X9tS23SzY9T/PqvVbcUW2qbgYgA3A0=
Date: Thu, 31 Dec 2026 09:54:03 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
Cc: Luis Chamberlain <mcgrof@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Johan Hovold <johan@kernel.org>, Ming Lei <ming.lei@canonical.com>,
	driver-core@lists.linux.dev,
	syzbot+e13826b05132a2315fc4@syzkaller.appspotmail.com
Subject: Re: [PATCH 2/2] firmware_loader: Fix recursive lock in
 dev_cache_fw_image()
Message-ID: <2026123150-dehydrate-litigator-ed08@gregkh>
References: <20261231084423.35096-1-ankitkhushwaha.linux@gmail.com>
 <20261231084423.35096-3-ankitkhushwaha.linux@gmail.com>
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
In-Reply-To: <20261231084423.35096-3-ankitkhushwaha.linux@gmail.com>

On Thu, Dec 31, 2026 at 02:14:23PM +0530, Ankit Khushwaha wrote:
> device_cache_fw_images() iterates over dpm_list by
> dpm_for_each_dev(), and its callback dev_cache_fw_image() schedules
> __async_dev_cache_fw_image() using async_schedule_domain() ->
> async_schedule_node_domain().
> 
> However async_schedule_node_domain() falls back to executing
> the callback synchronously when its GFP_ATOMIC async_entry
> allocation fails or pending entries exceed MAX_WORK (32768).
> 
> callback trace -
> 	device_cache_fw_images()
> 	dpm_for_each_dev() -> lock dpm_list_mtx
> 	dev_cache_fw_image()
> 	__async_dev_cache_fw_image()
> 	cache_firmware()
> 	request_firmware()
> 	_request_firmware()
> 	firmware_fallback_sysfs()
> 	fw_load_from_user_helper() -> acquires umhelper_sem
> 	fw_load_sysfs_fallback()
> 	device_add()
> 	device_pm_add() -> again tries to lock dpm_list_mtx
> 
> Since the current thread already holds dpm_list_mtx, this results
> in a recursive locking deadlock.
> 
> Fix this by collecting the fw_cache_entries for each device
> matching resource first then schedule firmware caching after
> dpm_list_mtx mutex is released.
> 
> Fixes: 37276a51f803 ("firmware: introduce device_cache/uncache_fw_images")
> Reported-by: syzbot+e13826b05132a2315fc4@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?id=c9af8e2acaca3ba57cd9dacb08ad55cc0a317f5e

Is that a real use case?  Or a pathalogical one caused only by
misbehaving root?

> Signed-off-by: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
> ---
>  drivers/base/firmware_loader/main.c | 52 +++++++++++++++++++++++++++--
>  1 file changed, 50 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/base/firmware_loader/main.c b/drivers/base/firmware_loader/main.c
> index 7b4fc4587492..f11a14e9f4ec 100644
> --- a/drivers/base/firmware_loader/main.c
> +++ b/drivers/base/firmware_loader/main.c
> @@ -43,6 +43,7 @@
>  #include "../base.h"
>  #include "firmware.h"
>  #include "fallback.h"
> +#include "../power/power.h"

This feels wrong, right?

>  MODULE_AUTHOR("Manuel Estrada Sainz");
>  MODULE_DESCRIPTION("Multi purpose firmware loading support");
> @@ -1502,7 +1503,7 @@ static int devm_name_match(struct device *dev, void *res,
>   *
>   * So use it without `dpm_list_mtx` mutex held.
>   */
> -static void dev_cache_fw_image(struct device *dev, void *data)
> +static void __maybe_unused dev_cache_fw_image(struct device *dev, void *data)

Why this change?

>  {
>  	LIST_HEAD(todo);
>  	struct fw_cache_entry *fce;
> @@ -1533,6 +1534,53 @@ static void dev_cache_fw_image(struct device *dev, void *data)
>  	}
>  }
> 
> +static void dev_collect_fw_cache_entries(struct fw_cache_entry *fce)
> +{
> +	struct device *dev;
> +
> +	device_pm_lock();
> +	list_for_each_entry(dev, &dpm_list, power.entry)
> +		devres_for_each_res(dev, fw_name_devm_release, devm_name_match,
> +				    &fw_cache, dev_create_fw_entry, &fce->list);
> +	device_pm_unlock();

This feels wrong, why must you do this during the list walk?

thanks,

greg k-h
