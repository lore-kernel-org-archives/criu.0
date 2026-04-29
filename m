Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com [209.85.160.48])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43B303B7753
	for <criu@lists.linux.dev>; Wed, 29 Apr 2026 16:44:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.160.48
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1777481059; cv=pass; b=kRmpei8KziE4cm16P+T1HzFyY6fK4FPEntlS+NfRA5LtE6o9k6chKY58AwfeVT6jRmRUTVERz9MTPwZyE+nGyRwB/L6xATI2KHjA4xeSkO9tHpwFwUcYRFZ1K2p/ZHAm91iGuPS1T7KAdgFRXdjcT77Fq1pPkPMg9lbayGxKU+k=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1777481059; c=relaxed/simple;
	bh=lzm3vRpDFy8AEcM2mHbRYMhUPOKAAdECIl6UOorrAdo=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=iEimWHGe8tC7/6ELZTfI8/7koDyQhI199F/+wzTnF9B4skuKLznFZblhqMmkxoNaRo7bJmWKyj09WfH7XzkZYkc0poMFzzh5bOeBWiB+pf4+hIAWLkVrCBvsKZEbJ0mYQfxhqL8ZYKRl6Gpv86rG1lx+1qdAWVWqaBoTK/uuA6w=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=W5/IOgQE; arc=pass smtp.client-ip=209.85.160.48
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="W5/IOgQE"
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-42c08cbae4cso13834fac.2
        for <criu@lists.linux.dev>; Wed, 29 Apr 2026 09:44:18 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1777481057; cv=none;
        d=google.com; s=arc-20240605;
        b=MdXxYAbO7/8GiPr4IXYdin0GURqSkL2z2CVTRRRuonZAxWJJ2D3u8iYBTnOh9p5XZA
         E92PJjJzxYZjZi7CkcVheZD34u5sXRF15sYrEgUX/E1Sal66aD6QixMC1ZbKB7LwarGm
         /Wo3r5GVNUkGnkJZhzOnkOu/D+4GLRnI0r0kdmLpFStB9zf4O1pcnY/vNpLK/deQdlX2
         GRWLFSLiHTCZoPBidPN6pSRpvoo9B2z7QEtbAhxUPJIjRXcUYmAjmGgtMxiFfzg6+as+
         yiWeU7AQNb1v07t62pNyo6rp8w2+YaR+s1ythO7MtXR3pfyug3TOYUI4cv0KFAf2ncjn
         Xm3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20240605;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Wk1Du/x2eww8W9cqGB9R2cmn0/7nSJynF16tBb+L3dE=;
        fh=/zu3ur9tbLwtu7+Zw+gk1k2/PVu8IDFAfWKwVManSTg=;
        b=YwZActd7xfdL47xZFfFLAo5He7+CZSZcjgqj006L/0q1wCrOvplOAaJpVYstvuEifT
         VcnxS+xLgydVcXrrUUJRNUT2nA5PV3pUVDIWtXU/uLCEJyJaAjadfm+bOunqfUdDeFnS
         WbxRX3D38qBQjQMRWwfwxXTowyaZBh/x92PcJ2fpJbeaDxmrWALWuwzBu/CJS/FfTxNo
         IsOkldjB0Mx4OuZkFOdFk5cu/7kI9e/LqT1oC5bKs5dk6LqtNgrEZST1Wv0QgE0yqVKr
         i0NGmKZOe5z5R1UxKKVOFDH3sVNwh1LaFBD4TMKgO7nujPl5tKeohAF8Yv5vc1LDo1PS
         ICzw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20251104; t=1777481057; x=1778085857; darn=lists.linux.dev;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to;
        bh=Wk1Du/x2eww8W9cqGB9R2cmn0/7nSJynF16tBb+L3dE=;
        b=W5/IOgQEssck4v+xi+7I0Q0VneWHfOTOb+71Q18JFD7Ig1C4TULAUxvtpTSDRLETKU
         xBdP3CSCQU1BKk50VsENXF/FlI9qG4b4JmmtDt4IqSxG83741p17KTBz4U0l77EfvIjD
         zcnYQzeWEZeNlVYq+cWW0pMBMAtCAMJMu2Vmvh7M7ynuXSvwcbf9uE/1jre3MNPaZUQr
         89R6xHW9idSvjYjsumDbP4LxaAVvC0fgbumgfYC4bv8t8v7EtM7CrgcVIzk+lMl43niF
         cMzxft7yw+eC4eOrNtzJCsTqBA2GUqWMX36A4xtV5CSRiauZhCh2IVDZ8OdertOr5v2P
         QS5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1777481057; x=1778085857;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=Wk1Du/x2eww8W9cqGB9R2cmn0/7nSJynF16tBb+L3dE=;
        b=cgMh7cHBCtsa3sggL7+T3ao3ebO2Op0Kq88OJY4/fliIPHqLKrMb7rgDMORqIJH+E+
         9zwW00wXT8JQPzdBYSq1xs5fM5lE1NfXBcweTY1sg56WBFAFPynxGqRDbJNBSemn+m3z
         OlEbePYGWFFoftwRIdOvYHn198XUNzPv642v+F5KFTAoQyMjs6mSysOdrrXo2faTNMKx
         kHY0q09LnUIallzNF/J/2vxRr1v4hDQcbzf951H4sUcjxXEjrGyjauzKTLwVl+entTMD
         onFOO5C29WWeI4iG+eR4nkY79oirWPl2i2uy9QSM8N8KwH8UMsM8f2t49XeadyK9Q1La
         CMTQ==
X-Forwarded-Encrypted: i=1; AFNElJ/HRyPMV82aBDxvcV+wgqFTAcnDbmb2ajfGWJGKaSSdIKAVUJhVVw+vT9CE7FWB5lc7j4fZ@lists.linux.dev
X-Gm-Message-State: AOJu0YziKLyBf2srLJkZEc4S/xoeaAEDiUPBZKFn3mgyTLKkg0VLdkp/
	S4E4NUJ7pw1SqENce9C2UhfLvr1QC8B/1V2c8Swnx9B/m91ilt3h9f0dEezKyFFyyJWh9ZtNBng
	cmHXEMm4iZauQRSZyFS7m1n4LB4ZIzko=
X-Gm-Gg: AeBDieuOAfd+1JPOgIiM80gJfGCSLpi2uNu/lZB5N6A8wQsuQsVTs6N814CFW7zwVSF
	VspO9pxzAR/LoNi85YIjWtYM/3jjFqJRT5ZW7ILlRKAPat7RB0jtZKqvsc6E6AJLKs/jpZFo04n
	3RRxYfEgJZejYvPh4ZdrU/p0O8tlpzvV/qu2WxKHJZiUDSKC3Dyxx3gZqU5L+M74otqvFkba0Zg
	LN/FB1XL4N0EWtzaOLqVwzwm4UlC76YBoPsC3iFCArt2rOisKlPAmFbUozAUlko3Tbgd3myuI6l
	49kE3PwQgQo5Z+JalRNrwUVVx86D84BTCfoItT7CW1eMh3TZ
X-Received: by 2002:a05:6871:582a:b0:42c:6ea:3227 with SMTP id
 586e51a60fabf-4340aae188cmr2594708fac.19.1777481057078; Wed, 29 Apr 2026
 09:44:17 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260429000623.3356606-1-avagin@google.com> <7c2681ee-a53c-402c-8947-e7a74f8720c8@intel.com>
In-Reply-To: <7c2681ee-a53c-402c-8947-e7a74f8720c8@intel.com>
From: Andrei Vagin <avagin@gmail.com>
Date: Wed, 29 Apr 2026 09:44:05 -0700
X-Gm-Features: AVHnY4LOIJsAAHwdw0aMFR3Yh66nYh4fPiFWcrTPgmM0OEH19ZvLOJE3i9upzgY
Message-ID: <CANaxB-xvGc1A3Ga_ASh-RZbh0+abxp4e4qbiPKcMJ5-5Wtzr6Q@mail.gmail.com>
Subject: Re: [PATCH] Revert "x86/fpu: Refine and simplify the magic number
 check during signal return"
To: "Chang S. Bae" <chang.seok.bae@intel.com>
Cc: Andrei Vagin <avagin@google.com>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, linux-kernel@vger.kernel.org, 
	criu@lists.linux.dev, x86@kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Apr 29, 2026 at 12:27=E2=80=AFAM Chang S. Bae <chang.seok.bae@intel=
.com> wrote:
>
> On 4/28/2026 5:06 PM, Andrei Vagin wrote:
> >
> > The reverted commit broke applications that construct signal frames in
> > userspace (such as CRIU and gVisor) if the frame's xstate size is
> > smaller than the kernel's fpstate->user_size.
>
> In the extended state area, the sigframe embeds the hardware-defined
> XSAVE format. If CPU A and CPU B support different XSTATE features, the
> layout (size and offsets) differ across systems. However, within a
> system, the layout is invariant. Userspace can query CPUID to obtain the
> exact offset and sizes, which effectively defines the ABI.
>
> On top of the XSAVE data, the kernel appends metadata (e.g. the xstate
> size and magic values). In particular fpstate->user_size is written by
> save_sw_bytes() at signal delivery. On sigreturn, the kernel validates
> this, which is a symmetric and straightforward check.

First of all, the reverted change broke backward compatibility for
user-space. There are at least two projects (gVisor and CRIU) that
worked correctly before this change. With the reverted commit, they
run into silent memory corruption. We usually try to avoid breaking
user-space like this without strong justification.

As for layout compatibility, in most cases CPU A (older) and CPU B
(newer) have compatible XSAVE layouts in terms of saving states on A
and restoring them on B. CPU B may feature new extended hardware
states, but the layout for previously supported components remains
the same. CRIU relies on this fact to allow users to migrate
processes from older to newer CPUs. CRIU can check whether
XSAVE states align across machines.

>
> Because the format is hardware-defined, arbitrary size mismatches should
> not be allowed. The sigframe should match the CPU-defined XSAVE layout.
> So the change in fact strengthens the sanity check.
>
> > Furthermore, this introduces a critical issue for checkpoint/restore
> > tools like CRIU. If a process is checkpointed while inside a signal
> > handler, its stack contains a signal frame formatted according to the
> > source host's xstate capabilities.  If that process is later restored o=
n
> > a destination host with larger xstate capabilities (e.g., a newer CPU
> > with more features enabled, resulting in a larger fpstate->user_size),
> > the kernel will look for FP_XSTATE_MAGIC2 at the destination host's
> > larger user_size offset instead of the offset encoded in the frame's
> > fx_sw->xstate_size.  This causes the magic2 check to fail, forcing
> > sigreturn to silently fall back to "FX-only" mode.
>
> It seems that userspace could translate the XSAVE buffer from CPU A's
> format to CPU B's format during restore. If so, the frame can be
> consistent with the destination system without modifying
> fx_sw->xstate_size, and the kernel-side validation would continue to
> work as intended.

When checkpointing a process, CRIU cannot determine whether it is
currently executing within a signal handler, and it cannot find
signal frames on a user stack. In fact, there could be multiple
nested signal frames stacked on top of each other if a process
triggered additional signals while executing in an earlier handler.

Even if CRIU were somehow able to locate these frames, extending
them would be impossible. The target application stack is not
under our control, and other user stack data or local variables
reside immediately after the frame.

Thanks,
Andrei
