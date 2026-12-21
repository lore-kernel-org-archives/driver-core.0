Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873852;
	b=xVgltmKfTBSESfjMv/8gNDM6dGNMkZUmXcb35Bxbu20OP/LeMtL7wNeztJdVKG6jEOha
	 vjQXZUl/9AecnWE1u8gMlritHpKuQtw6EN6aiNzqiogcrfPY9N9oV1JyzNGdS3cbgEz70
	 +PtGgRS94t8OQXwsguiItGHH1h/Pni3o93hFxHJJwEfgDZP2G658Ybv4jrHPgq3fPkHiU
	 vdubtcP2mnrJx65U8UebusiAAZsPFyeY2yQo0xSore2YgGV+/CtnfcQZeEdZ20+98S8ug
	 ik1UWnN6aMsVeIKADxWdxKW4zjVp42Itiv1JZZ6dIljTkqPtHqj7X8j114M+DlCowHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RIABxFETyMpuEZgOSHiKqQ0sflnAQgTbwGOxkQe1TqI=;
	b=hHu3kB3+8FIC0fVsyJ+PpLG1QF+0PTv+d7PoImXSWf2uL8tEylIkDxTBs7SgykkO4kNo
	 crc6Lmpyj83qRyplKig6XYbPU9LtHu5Hjx84gh4i2WqmA6Cyc2rI4IUw6tSocMbw+V2TL
	 qeY8N+zOtPjmCPy4rY7wzRXKAjK9/PeSj58OIc7mFsSwiZlCmSnTJ3VCrx7s+Qn1gpDUm
	 UO+oz9yEqzEt64pMMeRDFut+kKXp+xDPc+9Anz1x12q83I8q9B3MlDta+2bXeJMKHFQyI
	 JtdgmcFQROZcQ2sNzKzIyTEP3rnhLl2rbQPelpeYlR2BVoTCiKFdgWYdbi4iwEBAZyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SuSioUiu;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A834C60C2185
	for <driver-core@lists.linux.dev>; Mon, 21 Dec 2026 17:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A834C60C2185
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SuSioUiu
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce146f2b8f9so2108355a12.2
        for <driver-core@lists.linux.dev>; Mon, 21 Dec 2026 09:24:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797873851; x=1798478651; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RIABxFETyMpuEZgOSHiKqQ0sflnAQgTbwGOxkQe1TqI=;
        b=SuSioUiumKOu2nHqXXKm3wk/i+FBfiYXVXXuVG0xu2uwyENldTHdNwy2jDMY6NqSXB
         DzioHFQNjY86FuA8vlWfFvNcuJlKm/yuSc52yyggPDCntPHqWpX24hvOvz0gn1e8dMbM
         235dCACYy7C35PhR12DR151ABECOWXNqzjzxRDf7cfklk8PSrOWYeREf3ed/7anib6w0
         +WyE1wMroB/LVWYGwmSE+XX+5PjU6e7F6ckn5vWefrBfAu376bo5aPPyqFj6b9tzP2MI
         omkh6pjQp7ifztH3H4YALFIzBVfVquIleoc9AhODUUHk8IkjWzJmPgJNFQEdNKhH0H7O
         Du4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797873851; x=1798478651;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RIABxFETyMpuEZgOSHiKqQ0sflnAQgTbwGOxkQe1TqI=;
        b=kNvF/5qmCJqWlML7JUeMou45ioe/FEsyrHQRuBj+tENHis8rs06zfpPt1ewwo53zZr
         B7O/MQZ6OZlFF9bJebkxIuF+G5c9RyJyeQS4lACxkSLD8BGmyE7mVGOqbaCtCgsSSsp1
         MzWXcBWqelOkDlbmiY+gr65JCA7enrRankA3tBJBuRHyHJIeXIFrPKzBtdwQBk2XdMCC
         LbIsNYRmShAi+zWfkbGUxXemo7h57zpXZEg+9+owamo7VFX2b0Png+nSG9H7E63iwz+F
         vAdOh1ENZ2KHuybXHHAh2p3klTNX7YsA0VOX2h61XGE5kk9vdXaKhQeahxV4TowzHpAr
         c+8w==
X-Forwarded-Encrypted: i=1; AL+hErEKHT2OGeIAzolz3PDvnc4M5GB1R7n/9/8iMejBTLacJxe36qNR1SfLJ4YLQuQOCMaHUDsuLrGx0ybw6A==@lists.linux.dev
X-Gm-Message-State: AB4q+uEAH6P3IiGwKnrxUQox2xLstKmSj4wOi/PNzGLV/QUnjHVKxFrf
	Soi6ReaPdvNID3GjYP/cIxx5J7ZhXLMU0NGmnapyERTWuzn8EOm87Iht
X-Gm-Gg: AZFdTZfoQAQErwfAOZ43X+5YnNDhb1xVsNJ0hzk2was7PS27IXsk0cnfkqRvelYFcBT
	fgN0Pw9xPOq0NCVSvA4OfRz6hxug9rmp1B9VWMVnYsOJMTkiqfjfukupMdqW2KfxA/MKftf/JJP
	0fNKEsZoy0JXzgOfv6cpv438/LJjzQD74A9TVxoJ/TUwPQpJkWCIwEGY4RbZpbymQYiKQfmJ1cF
	ubieF7vCpvo5qHMMHpK6IvfMksQ84y+GOKbsBwvuGjJ/NRrU6YRIPNKTWDNnXrzSuMY99GBQsPi
	dyKNTCThVXMw3yZvNUPAbWT/1fYbCOKLR9jDHCEec5Q5GNtBdu+baO1XMbuOD2ywg9vADzh+BZy
	Cfk+g0mcnvbI9a56rQtboe+cthFil+Gut1/0P88Z/xLut4ywxS9UsRcsj38xGeeVzHxeWTgA5Cu
	59z8PpOxvT6CPI4Gd2DqaX2BKH6qsWhhbD7vjBlLyIEA0cK7tb02765WeAH9xJclEhzaKtI2RZs
	Rri6j9PBC31OUOugaud7zcFF4oyNkcPdJLbP0f1Pm1MWPbDix3QIA4iFJKYdl19YFMK0L21yv7l
	NMKcDUvGRc7ieVFMiMNJsCwYZbtoqnYEXCGsh+Sg68EqpeyAY6t/HqIAFr79dopiCYy7cKUfKFq
	bztJ/q5ixdsimf3A=
X-Received: by 2002:a05:6a20:e212:b0:41c:945f:7083 with SMTP id adf61e73a8af0-42cb7c79ddfmr6673028637.60.1797873850847;
        Mon, 21 Dec 2026 09:24:10 -0800 (PST)
Received: from localhost.localdomain ([182.8.41.239])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce434e9e5ecsm2516541a12.26.2026.12.21.09.24.05
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 09:24:10 -0800 (PST)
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
	Randy Dunlap <rdunlap@infradead.org>,
	Markus Probst <markus.probst@posteo.de>,
	Bruce Robertson <brucer42@gmail.com>,
	Shuai Liu <847807867@qq.com>,
	linux-iio@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v9 1/4] rust: io: add FallibleIoCapable
Date: Tue, 22 Dec 2026 00:23:54 +0700
Message-ID: <20261221172358.4635-2-muchamadcoirulanwar@gmail.com>
X-Mailer: git-send-email 2.50.0
In-Reply-To: <20261221172358.4635-1-muchamadcoirulanwar@gmail.com>
References: <20261221172358.4635-1-muchamadcoirulanwar@gmail.com>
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

Suggested-by: Danilo Krummrich <dakr@kernel.org>
Tested-by: Markus Probst <markus.probst@posteo.de>
Tested-by: Bruce Robertson <brucer42@gmail.com>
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

base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.50.0

