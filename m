Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04F8F329E5A
	for <criu@lists.linux.dev>; Thu,  4 Jun 2026 22:32:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.210.52
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1780612345; cv=pass; b=IeZmFRSHupjCqkDT78KpwSVE62AOOROdu4FickoOggtmR1I76PVoWJiPy1DuxiW8JvGuQbtX2bAYOHFQtl+VRm1+BW3QYd7YpY/ZprhJWfMONqxc8+ATMEvjGDzex1h3wbipexRP3oGIRxGG10mn47LHEY1LWdEZEaJbWdenPtA=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1780612345; c=relaxed/simple;
	bh=c08LUFKyWLpZK21CWPOkdEG+jXunIOvejDmXWpYXb4c=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=FzjV1AuUr1Sqni2tMguLL5NvaO8MHL00Pv9IhcucJbfnjSfqHhygA2JOI7n4gPUZD8OaVGLeFSOCWhcCVb4ODcPusHDqpnzDsSHM5Xmw3UGwvqwRuQZ1bmn8nPI1+Laui4XdaNvDNYgQH8mdvGulo53ypbRiBgan1b/AXvP4ybU=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=P/1e713h; arc=pass smtp.client-ip=209.85.210.52
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="P/1e713h"
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-7e6fdfc8cc6so591622a34.2
        for <criu@lists.linux.dev>; Thu, 04 Jun 2026 15:32:22 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1780612342; cv=none;
        d=google.com; s=arc-20240605;
        b=ZGBsGoQ8fRCqmd/2YGzRdaLqXFILTfTOveGNdrH74D2034Gt+EO+/eXPWsfWOP3IDx
         sR9j71IAJLBP7JQA73gndBhXanh/nNF40zm5NXB2hYVaOSoKihLyML8T9NNtQiFHXF/j
         96YQGHUK70PlvhwBg47qFdDMAapPOYjuVlwJ80wrlEvw2jmDgoBazaVInN4W7w5lhtj/
         qjsjD6weXC308OnReKLMK7WNBvZhR4CHmtxdNPPV1PSrgMMrqGWGCphvS/6FkDjWCoVy
         mkxlQZUvBKRa97F2J/S2A4OpcWVlQsQr5fXBbplj6Q3vl+FwkqTeBDvOhIZm3dsaBT6l
         io1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20240605;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=m3y6n0JF0XN5fAdBVzI60evMR/+ylJh5uud78hPdXl8=;
        fh=Sn3cSFdU7AGw9xQ554BN83NOyhtnXH/GSeoX3Itw5SI=;
        b=NKjosD+A2xcajkPGKtft4e2TLAL9Xyi21gyh9DZZEBf3IEdkZLk1vpepHy1v0XYJrz
         zQ/IRR89BvwM9UbY+Im2BsQYBEUQdLg/guB7URwGKn9DzDALQeNhXaYOp/EVhzdHPWDf
         IdjVOgYmH8VC+dpGTObfzWXMFRSMSafZgFyXudjFu63q4cuufKQtZHHNYkah4tPs5unz
         lX9CdevV9qK50bRac8bn1CkEKwY3KPon4BWpuI9i8tINmJqyBOqrRAQVc7p3WBjmnMRN
         DcesQuojGA91A3JrktQ+5iHx9yLL1rARSHPZsY0K4l2Z89C/ZoMU72qLkx5FRQoODPmt
         NXZQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20251104; t=1780612342; x=1781217142; darn=lists.linux.dev;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to;
        bh=m3y6n0JF0XN5fAdBVzI60evMR/+ylJh5uud78hPdXl8=;
        b=P/1e713h3ri+PER6qSYxFWCiZG5mxCS3H3MWniTmOwjLZWtb04E4kcgWVLkrRI2m7J
         xC371amlKGUaFflSkBlg2CcSZhsUoj8wYRcoAxcNWO/bIDTdQuw6DjMuEZ01Sud/rdqY
         /29+zeDWVIl1uVK0zvkdd/V3xlumIjwWRd+++8yCBGfw5AzdbBsP+2kqlQ9YzxgLuhnv
         FXWLGufzNvd/Xxn7/oRdW/iG3IzSdRXRgF2C8SXUDpQKSPRfKA3HBWGhDBOj21lF76Ig
         4P0vaDMtp+Ox40QaMTX/DkH4bDSB1kiSE5EHVzF6BvHvPPNiEnvo/izsFtGeTXBqt5V4
         oN1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1780612342; x=1781217142;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=m3y6n0JF0XN5fAdBVzI60evMR/+ylJh5uud78hPdXl8=;
        b=mxxuuTC4LLg9g56vbj0+mngi6LL0yF2I0NwRtrpZ3HHJj0KOP0njy1rjd4SDFOmiUP
         /TbzjgibcsjSFICBxPcoRzmkfB65c71ycC4jbysVAaqzO5F2hguknuVSRkgffu39pKCo
         PDeKNRxxwA45imbl7+rGwkpJUVTHzYKgwv8mzuKRBbSOpnDuJAJVCvf7tAWdN3WABSqa
         5CAJX/z7eht+vDm+4le9/duR9R+ywZAeNH+QLmGVF7/E4jSsFmO0mkrENKCyeJCmyCOx
         1aIxiF3i5mi7npJhRD50CXfXZCQnjnGPDclhV6lTrNlvIuNeYWL7yfXX7S4RYUm1Yd7r
         ZiTw==
X-Forwarded-Encrypted: i=1; AFNElJ9BxHpx9mTGviLFbTWu0XgZrF3haOq1fLXadSQxvP76ETm3tiod+YDjMu5Py26BhOSlF6YQ@lists.linux.dev
X-Gm-Message-State: AOJu0YyxlRy0oo+tEzttNphhr0k5Wn6ERwW848RUrE9wswqmFO7wu+Zt
	c9B/QdiDaTDlGPDGqTyUv7Lw/sUNJ3LSP/AEcEyDw50s/7fPCfR1ccSw0C1xYfpipPV5qQK14V1
	K9eKXP9nFcwyXNylnXtP14J33elljlLRpdS0r
X-Gm-Gg: Acq92OHpydgO3RcQPivsc4lewZWeGg1+jGp7j9PMAAZw16EEtdbxmsxxQuj2Mniu71J
	XwK4fhT8iSccS8YY17AcWYl0egVdpLVdqOF+VkBxpONefYyK1kTjW/g467EM9Y1bPbivxp7wXKt
	tgKsAkWQL2UBO6lemJ3DCth0PUVsji2jeqjBfVBAgVaF1/mS+ZRIkDlvIx3f96acr+IiqWHdBGc
	Sbdvz823W8bpZXmXHwWMHLZmV7GFU6AAGojkHCxng5SyPrMzeWCnp2KrpfG4cLMDGHDKAqowy6c
	dPYEfu4xBv1+1n4y
X-Received: by 2002:a05:6830:4acb:b0:7e6:c9eb:535a with SMTP id
 46e09a7af769-7e70c64fc5cmr434495a34.6.1780612342008; Thu, 04 Jun 2026
 15:32:22 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260604165604.1195243-1-avagin@google.com> <20260604165604.1195243-2-avagin@google.com>
In-Reply-To: <20260604165604.1195243-2-avagin@google.com>
From: Andrei Vagin <avagin@gmail.com>
Date: Thu, 4 Jun 2026 15:32:10 -0700
X-Gm-Features: AVHnY4LEWL7Oje8IRa0jzO_58SrrNw1LDDHXxOhmENBSeIvKyL3_fe1ltCktQt4
Message-ID: <CANaxB-xZUtTURdaSv8=bv-m4FakmtXxhdDU_fOy0=DBGqBG3Rg@mail.gmail.com>
Subject: Re: [PATCH 1/4] x86/fpu: Document signal frame portability
To: Andrei Vagin <avagin@google.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	"Chang S. Bae" <chang.seok.bae@intel.com>, linux-kernel@vger.kernel.org, 
	criu@lists.linux.dev, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Jun 4, 2026 at 10:04=E2=80=AFAM Andrei Vagin <avagin@google.com> wr=
ote:
>
> The x86 signal frame is designed to be self-describing, with the
> 'xstate_size' field in the software-reserved bytes indicating the actual
> size of the context. This design is required for portability, allowing a
> signal frame created on a system with a specific set of xstate features
> to be restored on a machine with a different (larger) set of features.
>
> Document this contract in the uabi headers and Documentation/. This
> requirement is critical for checkpoint/restore tools like CRIU, which
> should be able to migrate processes across machines with heterogeneous
> FPU capabilities. Note that portability is generally limited to CPUs
> from the same vendor (e.g., Intel vs. AMD) due to potential differences
> in xstate layouts.
>
> Signed-off-by: Andrei Vagin <avagin@google.com>
> ---
>  Documentation/arch/x86/xstate.rst      | 14 ++++++++++++--
>  arch/x86/include/uapi/asm/sigcontext.h | 10 ++++++++++
>  2 files changed, 22 insertions(+), 2 deletions(-)
>
> diff --git a/Documentation/arch/x86/xstate.rst b/Documentation/arch/x86/x=
state.rst
> index cec05ac464c1..e27e779bae44 100644
> --- a/Documentation/arch/x86/xstate.rst
> +++ b/Documentation/arch/x86/xstate.rst
> @@ -170,5 +170,15 @@ are extended to control the guest permission:
>   is going to be rejected. So, the permission has to be requested before =
the
>   first VCPU creation.
>
> -Note that some VMMs may have already established a set of supported stat=
e
> -components. These options are not presumed to support any particular VMM=
.

My bad, I accidentally deleted those lines. Please ignore that and review
the other changes.

>
> +Signal Frame Portability
> +------------------------
> +
> +The signal frame is designed to be self-describing and portable. This is
> +especially important for checkpoint/restore tools like CRIU, which may r=
estore
> +a process on a different host than where it was checkpointed. A signal f=
rame
> +created on a machine with fewer CPU features can be successfully restore=
d on a
> +machine with more CPU features.
> +
> +Note that signal frame portability is generally guaranteed only between =
CPUs
> +from the same vendor. Different vendors may use different offsets for th=
e same
> +xstate features in the xsave area, making frames incompatible between th=
em.
> diff --git a/arch/x86/include/uapi/asm/sigcontext.h b/arch/x86/include/ua=
pi/asm/sigcontext.h
> index d0d9b331d3a1..3ea63c29c3d7 100644
> --- a/arch/x86/include/uapi/asm/sigcontext.h
> +++ b/arch/x86/include/uapi/asm/sigcontext.h
> @@ -34,6 +34,16 @@
>   * fpstate+extended_size-FP_XSTATE_MAGIC2_SIZE address) is set to
>   * FP_XSTATE_MAGIC2 so that you can sanity check your size calculations.=
)
>   *
> + * The xstate_size field indicates the actual size of the xstate context
> + * (including the fxregs_state and xstate_header). This size is used in
> + * conjunction with the fpstate pointer to locate FP_XSTATE_MAGIC2.  Thi=
s makes
> + * the signal frame self-describing and portable: a signal frame created=
 on a
> + * machine with a certain set of xstate features can be restored on a ma=
chine
> + * with a different (larger) set of features, as long as the latter supp=
orts
> + * all features present in the frame. Note that this portability is gene=
rally
> + * limited to CPUs of the same vendor, as different vendors may use diff=
erent
> + * xstate layouts.
> + *
>   * This extended area typically grows with newer CPUs that have larger a=
nd
>   * larger XSAVE areas.
>   */
> --
> 2.54.0.1032.g2f8565e1d1-goog
>
>
