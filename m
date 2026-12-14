Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258244;
	b=au/S+gXzwlct+REuY5lbnkarRNTPPLSZuU555wJeq/JfO3iYqzxshfZ5IrO0VkRsKClL
	 zzBgDde72NUc+oKxesf9zT6RR4N219ILMK77XVVM8qZDE3Pn9LzQt2qPdCBqz66PPyD9y
	 IzkFqA6A1FqVDl6wqHRWIFXePWn+AFpYu5JkC5m8u0bsdONMKAQdrg+yp7dMn6OhqJ5Em
	 3j14HrFP9jx5EhFiAXD9d2wcGgig7E+fmzWeXoK+m5+Xq38G4/vKnHgSg2/hewweb6izw
	 IKTnyt0q+IHKjZx5mxN6KNWlbCUiShLPlAgqMAjC5Ll2om7Qkp5zhvuJVMwLupLVIoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258244;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=98tipYnpB9h9aaKsffUg/HWpayW1DS1eHXpEvlhppnY=;
	b=MHGLvozxOL6wUbmVc0H8DALfjW1TDSN5iLiRHaNL4SCBdjriogtvjimnoIgeEQg+Enqu
	 uzYIkXGdWyTA1hUkRYdNCfraUzZwVDIjdKUUyZbStPtXTjc2vaO3ggnRbTxrp0gEVDzp5
	 uW2qdWGzJvpC3vRHHqVDj3ccDP6rcIBuN2jW136ocH/4AduEbpmKazQLaWd5Mp7JQFe88
	 EOU5GPIt7zaiw4hlJw7VULBZJC24TtyY4qypeDJvDTf6ZLNTBqc1HUhuqsZEMqgFKEahg
	 ISTLjYGtkGBBVwdm6NSRAF4scCMGIB75U2UX5BzgVHo7C7jDHaFkssOqiG2d4MVPbXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xxC8R7Y5;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6095A606A338
	for <driver-core@lists.linux.dev>; Mon, 14 Dec 2026 14:24:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6095A606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xxC8R7Y5
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso2536434f8f.0
        for <driver-core@lists.linux.dev>; Mon, 14 Dec 2026 06:24:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797258241; x=1797863041; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=98tipYnpB9h9aaKsffUg/HWpayW1DS1eHXpEvlhppnY=;
        b=xxC8R7Y5OdG5O2OYHvCAZJeau0eaoYdoW90e0dpp2UfKQMIYZVXWg/yYqvYcgFyeHN
         MNROBoGwQipFeBe+umCANLeSVze54q311yN0aqnzoRepTqlueVx91SnTE0uG0iHEZTuV
         e5ysfSV6Q58hoyDSOSdCj6C2QUjZCxkMlHYL3HFRAcj7hF8Zo6CkWd9KbzgLqtlPJSkc
         JHSqGbwvCK6jqVkOo+w+FmTpSiT7A5mMSvaiu1RWETEABJTA49b0Q5m7djcJSBG1ADuE
         6QP5kDaNEawSJZqlgjl/+N/uJisidhs+GpmDWXOTUmcJTC7P5wvZ9TVD/Xe/nZy8vvTx
         R8XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797258241; x=1797863041;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=98tipYnpB9h9aaKsffUg/HWpayW1DS1eHXpEvlhppnY=;
        b=Cy0yKmJI5By6c1TjpP+L0HLjkonjX18O9BNEtOo8ClJQerzxHWzjcbkIPVXGpKZn61
         gb9vhsAGHag2TFRFNbra272ebbyBserElwj4lM8/gfHK95Fp7oam71jTSIVzFbNFelpl
         tDsxcBa7uHLHC9jqghVtwG//ITfReQwFLP7GB6ifLhsMrcRfC0b2rdjfpKfEcipuAMpw
         1X0chH2x/vzgl0jRLfzD11/SsLxky31HXF6NFC/k568/mMRALLnqGd6a0omGtVeD5lcL
         EGw+v3GesCWyXC1jvuHLJzQAqmGYaiALAtqVUYhDMqL0vbH5GeaWTyRL3giPO3XGpfS3
         l+5Q==
X-Forwarded-Encrypted: i=1; AL+hErFYWDRRGm6UZejEXRvLFPgsGwG7hrgkH8+ge0784gDCIkrzjKRMbKyR93iLA25nAQ8RRVhICktEq6Kqmw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEkO53UIAy5s3G6+jW7Pj5NFJC0yLxG71COp71/6PrULEQGwCA+
	UsFLC+OQc9NfB1de4ah2FvjU0y8tnYWPFBpcLHZpxQiHRcA1q2X/7VOV
X-Gm-Gg: AZFdTZcYHWwTG+cgJl7n72tyFiZpf8o/cc3JywSR5eqFL0Zb2SdxbwdPW0IEF0WOh93
	14/JyAbkZjnBadVPaw31iyXEp2hmgfHQHFnpMnS0vYhkDjDrO3G58lySb3/0FFW8XrMNciR1LeD
	gCmXCAYagdnuJPk0kzAquD9DWoZtHVukf6edhRAftQM2DKY49+nqqGezSGvOvw3rVUzIHY1YgNN
	KrivnUUs2A1ZRUN9Sto+PpD+ulnJ9zdgH7QPzC/8aeAvywujXiWIRlXIt/SrC6nQx+fYNacD6tQ
	du7NfXUzIk60aNXmuwhfIUwBCxoJOzqkAyMHkvAXdyJnoD2NzHmeJr762eKPCqw+NgxqsgaVQvR
	FsHvUiLJWIVB1E8yW4lJaRQS7XgTBwmlNJN2f8Xdsk2ch7KevGv6Yqrs3traVBWOgjUc2CWfxxg
	834lkIxGR4MOjUd8Vw++QoSCgBTTkX5tVwtl/HDiyomvlkAxj1vCbK+0oM9qDCiZ51UiwX9wa6a
	OygAaAvgvXhx6i3Mly6WP2SGSsOXRARFK5fg4eh+j3ConwpctyD9BkdFiPOu+cu8gRqcBcVbrF3
	0xZp73zzpNmAfWxMRTt6IUWvRJQ+KbflhRH63se6GweOFLdkuMEXYyrXk4AeVvimeRA=
X-Received: by 2002:a05:6000:2484:b0:4d0:6857:b96a with SMTP id ffacd0b85a97d-4e55824026dmr9559149f8f.16.1797258240680;
        Mon, 14 Dec 2026 06:24:00 -0800 (PST)
Received: from DESKTOP-7KDDCQ4 ([46.2.218.167])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a15289dsm11000448f8f.2.2026.12.14.06.23.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:24:00 -0800 (PST)
From: Kerem KIRMACI <kerem300yt@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>
Cc: Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	driver-core@lists.linux.dev,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] rust: device: property: mark trivial FwNode wrappers as inline
Date: Mon, 14 Dec 2026 17:23:57 +0300
Message-ID: <20261214142357.1678-1-kerem300yt@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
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

When building the kernel with CONFIG_RUST=y using the kernel.org
llvm-23.1.7-rust-1.100.1-x86_64 toolchain on x86_64, the following
trivial FwNode and FwNodeReferenceArgs wrapper symbols are emitted
in rust/kernel.o:

  - FwNode::is_of_node
  - FwNode::property_present
  - FwNode::get_child_by_name
  - FwNode::property_read_bool
  - FwNode::from_raw
  - FwNodeReferenceArgs::as_slice
  - <FwNodeReferenceArgs as Drop>::drop
  - <FwNode as AlwaysRefCounted>::inc_ref
  - <FwNode as AlwaysRefCounted>::dec_ref

These methods are thin wrappers around C fwnode_*() functions or
trivial field accessors (the six C wrappers compile to 9-byte
endbr64 + jmp trampolines). Mark them and the remaining trivial
accessors (FwNode::as_raw, FwNodeReferenceArgs::len, and
FwNodeReferenceArgs::is_empty) as #[inline] so callers invoke the
underlying C functions directly.

After applying this patch, none of the symbols listed above are
emitted in rust/kernel.o.

Suggested-by: Alice Ryhl <aliceryhl@google.com>
Link: https://github.com/Rust-for-Linux/linux/issues/1145
Signed-off-by: Kerem KIRMACI <kerem300yt@gmail.com>
---
Tested on rust-next (c8346416f) with LLVM 23.1.7, rustc 1.100.1,
bindgen 0.73.2, and CONFIG_RUST_DEBUG_ASSERTIONS=y: rustfmt --check,
LLVM=1 CLIPPY=1 build of rust/kernel.o and rust/doctests_kernel_generated.o
all pass with zero warnings, and all 9 trivial wrapper symbols listed
above are no longer emitted in rust/kernel.o.

 rust/kernel/device/property.rs | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/rust/kernel/device/property.rs b/rust/kernel/device/property.rs
index 5aead835f..f4690a78d 100644
--- a/rust/kernel/device/property.rs
+++ b/rust/kernel/device/property.rs
@@ -44,6 +44,7 @@ impl FwNode {
     /// - They relinquish that increment. That is, if there is only one
     ///   increment, callers must not use the underlying object anymore -- it is
     ///   only safe to do so via the newly created `ARef<FwNode>`.
+    #[inline]
     unsafe fn from_raw(raw: *mut bindings::fwnode_handle) -> ARef<Self> {
         // SAFETY: As per the safety requirements of this function:
         // - `NonNull::new_unchecked`:
@@ -59,11 +60,13 @@ unsafe fn from_raw(raw: *mut bindings::fwnode_handle) -> ARef<Self> {
     }
 
     /// Obtain the raw `struct fwnode_handle *`.
+    #[inline]
     pub(crate) fn as_raw(&self) -> *mut bindings::fwnode_handle {
         self.0.get()
     }
 
     /// Returns `true` if `&self` is an OF node, `false` otherwise.
+    #[inline]
     pub fn is_of_node(&self) -> bool {
         // SAFETY: The type invariant of `Self` guarantees that `self.as_raw() is a pointer to a
         // valid `struct fwnode_handle`.
@@ -97,12 +100,14 @@ fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
     }
 
     /// Checks if property is present or not.
+    #[inline]
     pub fn property_present(&self, name: &CStr) -> bool {
         // SAFETY: By the invariant of `CStr`, `name` is null-terminated.
         unsafe { bindings::fwnode_property_present(self.as_raw().cast_const(), name.as_char_ptr()) }
     }
 
     /// Returns firmware property `name` boolean value.
+    #[inline]
     pub fn property_read_bool(&self, name: &CStr) -> bool {
         // SAFETY:
         // - `name` is non-null and null-terminated.
@@ -201,6 +206,7 @@ pub fn property_read<'fwnode, 'name, T: Property>(
     }
 
     /// Returns first matching named child node handle.
+    #[inline]
     pub fn get_child_by_name(&self, name: &CStr) -> Option<ARef<Self>> {
         // SAFETY: `self` and `name` are valid by their type invariants.
         let child =
@@ -322,6 +328,7 @@ pub enum NArgs<'a> {
 pub struct FwNodeReferenceArgs(bindings::fwnode_reference_args);
 
 impl Drop for FwNodeReferenceArgs {
+    #[inline]
     fn drop(&mut self) {
         if !self.0.fwnode.is_null() {
             // SAFETY:
@@ -336,6 +343,7 @@ fn drop(&mut self) {
 
 impl FwNodeReferenceArgs {
     /// Returns the slice of reference arguments.
+    #[inline]
     pub fn as_slice(&self) -> &[u64] {
         // SAFETY: As per the safety invariant of `FwNodeReferenceArgs`, `nargs`
         // is the minimum number of elements in `args` that is valid.
@@ -343,11 +351,13 @@ pub fn as_slice(&self) -> &[u64] {
     }
 
     /// Returns the number of reference arguments.
+    #[inline]
     pub fn len(&self) -> usize {
         self.0.nargs as usize
     }
 
     /// Returns `true` if there are no reference arguments.
+    #[inline]
     pub fn is_empty(&self) -> bool {
         self.0.nargs == 0
     }
@@ -361,12 +371,14 @@ fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
 
 // SAFETY: Instances of `FwNode` are always reference-counted.
 unsafe impl crate::sync::aref::AlwaysRefCounted for FwNode {
+    #[inline]
     fn inc_ref(&self) {
         // SAFETY: The existence of a shared reference guarantees that the
         // refcount is non-zero.
         unsafe { bindings::fwnode_handle_get(self.as_raw()) };
     }
 
+    #[inline]
     unsafe fn dec_ref(obj: ptr::NonNull<Self>) {
         // SAFETY: The safety requirements guarantee that the refcount is
         // non-zero.
-- 
2.53.0.windows.1

