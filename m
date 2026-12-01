Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144124;
	b=4Azn221hcz+3WF0f5larsCtUiWmyuxlh5y2egB8lJRIJbU8HNFW1GvpArSY+fxcLH79v
	 nPRHEXwPG3YUMGIiGGrowyS/YbqBfC/WofH25Crz3I2Tao08WbN9tK8RJ6v0o2jgjsY02
	 8cRNSlB1ivdOHBXKLSChVOgCPN3n7NOKkdaSK82I4i3N4DezfRQKIxXwqH0x5iW8q3HeA
	 YmXPjCkuKd6ew5qZU9OWZPeTYZe90Yj2OjwPliPPvuaFmmW6nIEfN6WBPxFNKyBDIikO8
	 7v34pNpL1KOQwhjKcJ25qedByWLGATVuSXuFfSbKsP5TIio/CBOnBTB45Q4pgQ+R5nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144124;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qhesYuumCFx5RFuR8BQnjgSNxR6kL+F4hwWpqiutO4g=;
	b=15JN/0MkQthh34elWoZnZjSjWtVFBvBJYHm/a9tfb8JephX4gHe3S3AJnfgfJcv0zUPc
	 t1sQgzICQqkFnSfHR0K5S7F9vScKpep7jxVlHljN0MFI+FDgTjlRHAoLzkbeAOZFuAooT
	 6oG0ag5uYWQT1pUprkCSrDD699wzOqUtwtvCpYHnC2l51/MzylOZXBWhyaqfunWVHCdzG
	 n2jkiFETJKm0PmCUhQckxzE4pvZjfmdN/k7GmaI/OMjTJgEZaIF4SB0IY0LD5Gv03gNAT
	 FJHn4+6lW5QPfrs/evjULmizqlBxkcYMnieI6sTs4XOIH8m+vEhXQfRAZhHoV5Z7Ekw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="YdZ/9bqb";
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 240AD60A260B
	for <driver-core@lists.linux.dev>; Tue,  1 Dec 2026 16:55:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 240AD60A260B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YdZ/9bqb
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b41e5a1719so5011484a91.3
        for <driver-core@lists.linux.dev>; Tue, 01 Dec 2026 08:55:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796144123; x=1796748923; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qhesYuumCFx5RFuR8BQnjgSNxR6kL+F4hwWpqiutO4g=;
        b=YdZ/9bqbidYfy2SnV11mIyEzg1S0ixtbbSp0+49gDWWG6ps3r9SCvCC1pnv/Tt0+28
         i5U/KTOqZdHVvH8OZ/rCCTg7Gk8z8cIKtoninQAoJuRSP0zFL10e6kIla3tJ6ZBln39F
         3mmhjBd/3CWff5ntD/9AmfDZxmRA8pOQ9mL0le0VxJ1vP2/6JKEzEAlcAlFnbN3nSs4u
         Hi5TKSk5I2qmaVQBKnhP/a/eEEMzTAct77RVbszJ01aTHSDX7a0O/1TQ2JNv51zLN2Vq
         jY5Kx5079UZ42i42pyvHcjfFoPX1cgbT8Od5Y7GQ4BrL6cFO5zXONkNeoxWEvved+UuV
         /BKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796144123; x=1796748923;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qhesYuumCFx5RFuR8BQnjgSNxR6kL+F4hwWpqiutO4g=;
        b=BpwoDI2X51AbrNnDnf8/nVhwcKPt5+QGEFtTm/LPQSGzLFRUNoo2GomPoa1wl58eVm
         Hd4Ntp3zxpX+29IqE6B1Z36BwP07ZmIAyCCBQD+L10jPqnX+zAbO2sVI+gUXS+1Fb7I2
         7gEGZU7/hNmurRv85VbVNN73HdPR6SKDi94FNBqPuNVE8/N+wpX1ssmFRt2VAjCi1kAK
         kCvoIip4PVuYiTnUZejmg+biRuhBGvNOlJT5YTNYlXbkHQGKF1e4gmCSGGL4jCWsjHG7
         PUVi4Q9MoffqQqZAKNhO4gO82pHf3IDpz4UTsQBjPT7nPwvcHDk/6hUKk/L7O9QCCQCM
         KDyw==
X-Forwarded-Encrypted: i=1; AL+hErG6KfVOnHVqPILsBQoXJ5bTP8hI7vpkqMSO8vePvcbDHGFjsczY2ATRKsTwThhDBldM5Hpgg15Aamvtgw==@lists.linux.dev
X-Gm-Message-State: APuU4Z+dKE1gUwpLYEHfFrzAbunQHxV6ljpN7BPcHnQzjgQI/CaNGOSd
	LCCAQ+IBedBGtQjSMAHjxyyYss/SzLEFs715YtYWzoNDismdTIrI/Ai+
X-Gm-Gg: AZFdTZfVuqLAtTKejjo9R7DrJCOV8bsqnyAFepXkdITEmhU5k+nEvaJ/PPYeObFIPy0
	4zEBoypzwuPxuX1LrOyMAuPasCWeAh26AXEcjHHm76q1+ldV59NZ82VkihirwlWMR3R5vQx6hHe
	rceSlPUqLEihFuKXPt4RC7Lo0Qj6Ou0FaYxsoph7coL9bTBGHrvRi12PpiEatdUREXP2uSLhG2Y
	YEWm+LdNS9lAthNy6fYqMuch3t7GviUVyxUwB8oKbuKOcXjcabxwbbFSNXNyE+jMEvijODRe/Nr
	Eix4Cyk1iFhm5FXxD1KRIeknKrDyzurITA4VPUvNLtaxBu1XRTRDfCln/R8oOYsCGR5z0vFFjZu
	WgYvdAHu+TGdEySqduYcoeNFdHbYkFir5ETp8d2tPCJxpIlaTdzxc4P0RTb8KmXH1SuXzEfHHUp
	OOauAkuH1h7ETD6hjUCZsDCcsRzCQWuUJi7eRfeKi/Ls/u66blItis/4ZIcDTW9+K6sdI2Kb4qx
	DycKUV6ytjvKbKKAEjvzkj6xenxiiScTjgC46oktXbSHSfF2bzfVFjD/liPlZnaThB4pFI0TCz5
	953WUb8F96xnXcmsnA+q1Dw5xGGZO1TYMzTzVOLcBlr1Tz4MhyGHZxYFMl6kzRNwZZ8G
X-Received: by 2002:a17:90b:57ef:b0:3b5:a3:4425 with SMTP id 98e67ed59e1d1-3b500a34698mr20650974a91.42.1796144123128;
        Tue, 01 Dec 2026 08:55:23 -0800 (PST)
Received: from localhost.localdomain ([36.68.98.203])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b73b2b3sm29159174a91.2.2026.12.01.08.55.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 08:55:22 -0800 (PST)
From: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Igor Korotin <igor.korotin@linux.dev>,
	Danilo Krummrich <dakr@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andi Shyti <andi.shyti@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Mark Brown <broonie@kernel.org>,
	Joshua Crofts <crofts@kernel.org>,
	Markus Probst <markus.probst@posteo.de>,
	Shuai Liu <847807867@qq.com>,
	linux-iio@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v8 1/4] rust: io: add FallibleIoCapable
Date: Tue,  1 Dec 2026 23:55:05 +0700
Message-ID: <20261201165508.39336-2-muchamadcoirulanwar@gmail.com>
X-Mailer: git-send-email 2.50.0
In-Reply-To: <20261201165508.39336-1-muchamadcoirulanwar@gmail.com>
References: <20261201165508.39336-1-muchamadcoirulanwar@gmail.com>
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

Add a fallible I/O capability for backends whose accesses may fail
independently of address validation.

Route try_read, try_write, try_write_reg, and try_update through the
fallible capability. Provide a blanket implementation for infallible
IoCapable backends so existing users retain their current behavior.

This allows transport-backed implementations such as I2C to expose only
fallible access while keeping infallible operations unavailable.

Link: https://lore.kernel.org/all/DJVQ852J7SOH.26YBIJTQ9B66G@kernel.org/
Suggested-by: Danilo Krummrich <dakr@kernel.org>
Signed-off-by: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
---
 rust/kernel/io.rs | 62 ++++++++++++++++++++++++++++++++++-------------
 1 file changed, 45 insertions(+), 17 deletions(-)

diff --git a/rust/kernel/io.rs b/rust/kernel/io.rs
index a877df11a03e..b93a540c28da 100644
--- a/rust/kernel/io.rs
+++ b/rust/kernel/io.rs
@@ -356,6 +356,31 @@ pub trait IoCapable<T>: IoBackend {
     fn io_write<'a>(view: Self::View<'a, T>, value: T);
 }
 
+/// I/O backend capability for operations that may fail independently of address validation.
+///
+/// Infallible backends implementing [`IoCapable`] also support fallible operations. Backends
+/// implementing only this trait cannot use the infallible [`Io`] accessors.
+pub trait FallibleIoCapable<T>: IoBackend {
+    /// Read from `view`, returning a transport error if the operation fails.
+    fn io_try_read<'a>(view: Self::View<'a, T>) -> Result<T>;
+
+    /// Write `value` to `view`, returning a transport error if the operation fails.
+    fn io_try_write<'a>(view: Self::View<'a, T>, value: T) -> Result;
+}
+
+impl<B: IoCapable<T>, T> FallibleIoCapable<T> for B {
+    #[inline(always)]
+    fn io_try_read<'a>(view: Self::View<'a, T>) -> Result<T> {
+        Ok(Self::io_read(view))
+    }
+
+    #[inline(always)]
+    fn io_try_write<'a>(view: Self::View<'a, T>, value: T) -> Result {
+        Self::io_write(view, value);
+        Ok(())
+    }
+}
+
 /// Trait indicating that an I/O backend supports memory copy operations.
 pub trait IoCopyable: IoBackend {
     /// Copy contents of `view` to `buffer`.
@@ -759,7 +784,7 @@ fn copy_to_slice(self, data: &mut [u8])
     fn try_read8(self, offset: usize) -> Result<u8>
     where
         usize: IoLoc<Self::Target, u8>,
-        Self::Backend: IoCapable<u8>,
+        Self::Backend: FallibleIoCapable<u8>,
     {
         self.try_read(offset)
     }
@@ -769,7 +794,7 @@ fn try_read8(self, offset: usize) -> Result<u8>
     fn try_read16(self, offset: usize) -> Result<u16>
     where
         usize: IoLoc<Self::Target, u16>,
-        Self::Backend: IoCapable<u16>,
+        Self::Backend: FallibleIoCapable<u16>,
     {
         self.try_read(offset)
     }
@@ -779,7 +804,7 @@ fn try_read16(self, offset: usize) -> Result<u16>
     fn try_read32(self, offset: usize) -> Result<u32>
     where
         usize: IoLoc<Self::Target, u32>,
-        Self::Backend: IoCapable<u32>,
+        Self::Backend: FallibleIoCapable<u32>,
     {
         self.try_read(offset)
     }
@@ -789,7 +814,7 @@ fn try_read32(self, offset: usize) -> Result<u32>
     fn try_read64(self, offset: usize) -> Result<u64>
     where
         usize: IoLoc<Self::Target, u64>,
-        Self::Backend: IoCapable<u64>,
+        Self::Backend: FallibleIoCapable<u64>,
     {
         self.try_read(offset)
     }
@@ -799,7 +824,7 @@ fn try_read64(self, offset: usize) -> Result<u64>
     fn try_write8(self, value: u8, offset: usize) -> Result
     where
         usize: IoLoc<Self::Target, u8>,
-        Self::Backend: IoCapable<u8>,
+        Self::Backend: FallibleIoCapable<u8>,
     {
         self.try_write(offset, value)
     }
@@ -809,7 +834,7 @@ fn try_write8(self, value: u8, offset: usize) -> Result
     fn try_write16(self, value: u16, offset: usize) -> Result
     where
         usize: IoLoc<Self::Target, u16>,
-        Self::Backend: IoCapable<u16>,
+        Self::Backend: FallibleIoCapable<u16>,
     {
         self.try_write(offset, value)
     }
@@ -819,7 +844,7 @@ fn try_write16(self, value: u16, offset: usize) -> Result
     fn try_write32(self, value: u32, offset: usize) -> Result
     where
         usize: IoLoc<Self::Target, u32>,
-        Self::Backend: IoCapable<u32>,
+        Self::Backend: FallibleIoCapable<u32>,
     {
         self.try_write(offset, value)
     }
@@ -829,7 +854,7 @@ fn try_write32(self, value: u32, offset: usize) -> Result
     fn try_write64(self, value: u64, offset: usize) -> Result
     where
         usize: IoLoc<Self::Target, u64>,
-        Self::Backend: IoCapable<u64>,
+        Self::Backend: FallibleIoCapable<u64>,
     {
         self.try_write(offset, value)
     }
@@ -958,9 +983,12 @@ fn try_read<T, L>(self, location: L) -> Result<T>
     where
         T: AsReprMut,
         L: IoLoc<Self::Target, T>,
-        Self::Backend: IoCapable<<T as AsRepr>::Repr>,
+        Self::Backend: FallibleIoCapable<<T as AsRepr>::Repr>,
     {
-        Ok(io_read!(self, try: location))
+        let view = io_project!(self, try: location);
+        Ok(T::from_repr(Self::Backend::io_try_read(io_view_as_repr(
+            view,
+        ))?))
     }
 
     /// Generic fallible write with runtime bounds check.
@@ -991,10 +1019,10 @@ fn try_write<T, L>(self, location: L, value: T) -> Result
     where
         T: AsRepr,
         L: IoLoc<Self::Target, T>,
-        Self::Backend: IoCapable<<T as AsRepr>::Repr>,
+        Self::Backend: FallibleIoCapable<<T as AsRepr>::Repr>,
     {
-        io_write!(self, try: location, value);
-        Ok(())
+        let view = io_project!(self, try: location);
+        Self::Backend::io_try_write(io_view_as_repr(view), T::into_repr(value))
     }
 
     /// Generic fallible write of a fully-located register value.
@@ -1037,7 +1065,7 @@ fn try_write_reg<T, L, V>(self, value: V) -> Result
         T: AsRepr,
         L: IoLoc<Self::Target, T>,
         V: LocatedRegister<Self::Target, Location = L, Value = T>,
-        Self::Backend: IoCapable<<T as AsRepr>::Repr>,
+        Self::Backend: FallibleIoCapable<<T as AsRepr>::Repr>,
     {
         let (location, value) = value.into_io_op();
 
@@ -1071,12 +1099,12 @@ fn try_update<T, L, F>(self, location: L, f: F) -> Result
     where
         T: AsReprMut,
         L: IoLoc<Self::Target, T>,
-        Self::Backend: IoCapable<<T as AsRepr>::Repr>,
+        Self::Backend: FallibleIoCapable<<T as AsRepr>::Repr>,
         F: FnOnce(T) -> T,
     {
         let view = io_project!(self, try: location);
-        view.write_val(f(view.read_val()));
-        Ok(())
+        let value = T::from_repr(Self::Backend::io_try_read(io_view_as_repr(view))?);
+        Self::Backend::io_try_write(io_view_as_repr(view), T::into_repr(f(value)))
     }
 
     /// Generic infallible read with compile-time bounds check.
-- 
2.50.0

