Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C8333C4B64
	for <criu@lists.linux.dev>; Thu, 30 Jul 2026 21:27:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.210.49
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1785446824; cv=pass; b=btqHwXWzDQRSTsIG0WxAaPhPu3qx+D9zVcJYhAwklgjjil+MHb6NAlwwSVmHfIskAxWG+FoToS+V2Thb7GPPiqx2RNekXcH2o3UU+exUzVVKq2GP3wrXF9x2Xz1wnKWg8kjyUwK6UnjnQjZ6l0loiXRRXWRZs3SEC5sJgQjmLhE=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1785446824; c=relaxed/simple;
	bh=2UNWyMEqFHXzwe27y8lS7Jv6evk30/J4xgO20bce7gs=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=MKJKIPOaX96VqOKbvvdrRi3DT1kNgp5qQNbBadiNRf5InxL8l6rzfDOAooaFmtDE4q0aSjxBa8jEravwHIRfer9Df/o1WZy/fNIVgkaoLh/5PCNKZFThVFx+lcN0bLAvZVw/FdtwXRQS0uscL20SGnBQZA0npE1Q2klYkZZC7VM=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=Yh0Y0wUz; arc=pass smtp.client-ip=209.85.210.49
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="Yh0Y0wUz"
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-7eb64371a2aso223221a34.0
        for <criu@lists.linux.dev>; Thu, 30 Jul 2026 14:27:03 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1785446822; cv=none;
        d=google.com; s=arc-20260327;
        b=J+qyhkhPw+pnZWH0rfgRhLrI3zDH5dgQsFlD1r5Ay1OvXjbRGqFZvjJnm36BtDtD+n
         mAXZwIVnKFUCKn1uTCSGKTFNvNEKe51/PsW18SMZueGxwllYrdwlVLoJv2PsEezaDqQ4
         V8q4WCo8Q5vvofvfbQV8kF8T/JiyxFKrpTjQrmYh7oasjZ1XpbeimxHpMAuyXM9Qrr7U
         w2KUrBCB2IxOpJcOGnnUtSp30esf7OBp377sP4wAYz11fDGd/q+b59qYRsqk3lSK+LSI
         IPRv+JUQm0Vu2dSB/e4F/ThnORSKM4rm9KwoOEPSOuYrEgBSPof4expMPfeE5c3MiI42
         4Cjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4pnEN4/cPzJnhkAVUugX1YfaVKGMPeblPasYpsM4lF8=;
        fh=gNEAPc0h7eI1k7NtD2SCvm8uDsyRyiYaA6pou6pTcCI=;
        b=hPMwAkTf7tvlbU9L2dfp/q26OzlXRRlmwFzSPFXH0/lcqKG4V8NQzcOwx4N98XGhCJ
         s+nOeJOJZN9BkMr+S4O33tJfxVC5LuWNWBqZFHTn5Fow4wiHPfRGOy6DDz1C1r5lIy33
         KPBSfDclzCvSLnzNbYPQ20pSlRJL75mNNhvhfQt52pr7mGegkcoeZLdlNZP0UKYPxgaq
         pPmha/sKKv3yFwvo9/ieh5feu3kzrPV3uyKzPmHfe8E3FAfMdemsEQWHN70DEOpoC+Z4
         q/5F/C/gzfbebLY7h4bwyrzB//N4y4P8fiTviSw0jI+a7Yn61h88rvnLQRM/kjlC3hpv
         2eTA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20251104; t=1785446822; x=1786051622; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4pnEN4/cPzJnhkAVUugX1YfaVKGMPeblPasYpsM4lF8=;
        b=Yh0Y0wUzHKPt8Qhjbsg+Fwc/3wp1zE8OKVFMP/Tn51047Qpap4KLDgznm6KFHYEQfd
         M0a5mePgM1w5Fks2nuqMJnzS9E1ZNX1HIH6tP7HMJ5kKETCvAY8sQOPGVvM8a/p+GOmC
         BzXFmokJIddz1LXq0ko72GS6HimCzHpPvNDsBNSmmzJA4dlHPEHzWrsoWrWMxOxI4CLG
         X1ub0/Lzog5zUgU03lFHkJmjaXMb0JTBpe/PK7BNlgUxaiTPdYZfa/WF8LN3ZRuInjSE
         JOH6r+kcXBdgFzalVtbWjMyLbrNB/+SlPZR1OKGI9IPM6g0oNtAv/vKL2to9erU5ShiQ
         dmPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1785446822; x=1786051622;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4pnEN4/cPzJnhkAVUugX1YfaVKGMPeblPasYpsM4lF8=;
        b=rxmAG6nq57jYop2ovWpImlNgw7uWdnwe/1kW0EXfSgQnrz4VNU6YXLh5FKY9uWvNNc
         7SkUR4yFH1vo+2gQuXt//4Rfn2ff8tXGtiGQK404TZragAwaf8ZV5HkVC3mK+XzXZJ+D
         9o292R39nOGj94d5nO1h50KOJTQbWY42xOyznujcfs7x7BQcW5CFDQz7arfYGUw9bq2V
         OUQW50hysS6h0CFbksc21XH9oPvvhuNB4lxsJwiwPWJt7y1fUS3hpvHXHpXVgDUCjKnY
         yXyEd//AkzhC8HjYACJNgwzPmwFE/ooiHLidCYVm2s1lcCO0RjYdgjY9HGU+afw/D+AY
         GfDA==
X-Forwarded-Encrypted: i=1; AHgh+RrETNEWPMJQcuaSP+qeVrY9BJ0wJqhBnaxOEmAmIN000h5gQrxGZAkH9l0R7dGobEm/gSto@lists.linux.dev
X-Gm-Message-State: AOJu0Yx/NzdCccsTRR4hF/nWPKkTl8i2SgRhZSJzcE+1sep9owUtPo/E
	sNNsmYwKyQNBLdSoyC8cOBi4sTovm1b8sYdK5DJ/l8t7qLQzxB0onRSDpLjQMAu3TLuCiEOE9dr
	hiJfgrKoZKHonmCW5YFo0sLJAXNxQ8f8=
X-Gm-Gg: AR+sD12GMMZjhEIkIK/EdHyNJG0aDfq5CHTlhg7U+W+1DtAUpn2U0R0WLzKmzUoMvtc
	BTXVLXzcxxIF6iEr6Zc3qBhxxUufovuyecivTTVq6pfdZoETiz0ZDdeuO9/tE7vQG1J8sHp7Fop
	u47JuL1mswpeleJ/8QAvWuuugi351S7/KFAw4DqWreXlsWctTgZ5/nTsEQgGmEPkvRc9V0R6VmU
	EFxwMTmS1kdXE0p1CA2yBR/UBCFwafPzHSl3WzZdri62MsOg1BpoqCS/Ex75TV4vexSLC918RQ3
	vwtlFt+bftKFRyOar7uqJhh1qEvYkHARKrUVpu4ohaKEV8VXMALr8/EWXa4UsRrrycYt/lfdzV4
	=
X-Received: by 2002:a05:6830:388a:b0:7e9:b4d1:78b1 with SMTP id
 46e09a7af769-7f02c190273mr3057463a34.31.1785446821984; Thu, 30 Jul 2026
 14:27:01 -0700 (PDT)
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20260615193716.1843340-1-avagin@google.com> <20260615193716.1843340-10-avagin@google.com>
 <a4cd65c6-da2f-4ea8-96d0-993abde004e5@intel.com> <CAEWA0a47n5VUKsMTOOuXMwOZgPDMAt+1kBzbHLELAaK7oc8OkQ@mail.gmail.com>
 <358834b6-86da-4f7f-b2b8-cda31663682d@intel.com> <CAEWA0a7_5++M+aqpnzxK0PkiiaS=hT1cCBrEKYhFMydzxFC3yw@mail.gmail.com>
 <b3ecd9ab-fc00-4e6e-94b3-9f7c351edc97@intel.com> <CANaxB-xp9wfpmueemd4vz13h0E7yWHNCzYtNG5=W00oycbuGVw@mail.gmail.com>
In-Reply-To: <CANaxB-xp9wfpmueemd4vz13h0E7yWHNCzYtNG5=W00oycbuGVw@mail.gmail.com>
From: Andrei Vagin <avagin@gmail.com>
Date: Thu, 30 Jul 2026 14:26:50 -0700
X-Gm-Features: AUfX_mwcq4FPO1o-2pptB0TXvL_D3mq9ayTKnHJpuj8OPVCjVAgEsyax45FKROI
Message-ID: <CANaxB-w3m4jps=SWH8Nw19nFRSnvAhuiN=FtpebYJcULB7NXUg@mail.gmail.com>
Subject: Re: [PATCH 09/10] x86/fpu: Allow restoring signal frames with larger xstate_size
To: "Chang S. Bae" <chang.seok.bae@intel.com>
Cc: Andrei Vagin <avagin@google.com>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, linux-kernel@vger.kernel.org, criu@lists.linux.dev, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Jul 21, 2026 at 5:35=E2=80=AFPM Andrei Vagin <avagin@gmail.com> wro=
te:
>
>  On Thu, Jul 9, 2026 at 2:15=E2=80=AFPM Chang S. Bae <chang.seok.bae@inte=
l.com> wrote:
> >
> > On 7/7/2026 1:27 PM, Andrei Vagin wrote:
> > >
> > > With this changes, the kernel will correctly reject signals frames wi=
th
> > > MPX states on APX machines and vise versa. If a signal frame contains=
 an
> > > MPX state, it will be rejected on an APX machine because XCR0 will la=
ck
> > > the MPX bits, causing XRSTOR to trigger a #GP. The exact same thing
> > > happens if a signal frame containing an APX state is brought to an ol=
der
> > > machine. XRSTOR explicitly triggers a #GP exception if a bit in XCR0 =
is
> > > 0 but the corresponding bit in the xstate_bv field of the XSAVE heade=
r
> > > is 1. This hardware enforcement occurs regardless of whether the targ=
et
> > > bit is present in the requested-feature bitmap.
> >
> > Okay, in this regard, the interaction with XRSTOR in ring0 is ultimatel=
y
> > what enforces the consistency check. Rather than trying to interpret th=
e
> > frame, let the kernel XRSTOR validate whether the image is migratable t=
o
> > the target or not. Perhaps, that's your perspective here all.
>
> Yes, exactly. Regardless of this change, the kernel already relies on
> XRSTOR to validate the actual state. check_xstate_in_sigframe() only
> verifies that the extended state is present in the signal frame and
> performs consistency checks on the fx_sw metadata, without validating
> the xstate buffer contents itself.
>
> >
> > > Dynamic XSTATE components (like Intel AMX) require a process to
> > > explicitly request permission via arch_prctl(ARCH_REQ_XCOMP_PERM, ...=
).
> > > During the checkpoint, CRIU detects which dynamic features have been
> > > enabled for each thread and saves this configuration as part of the
> > > process image. During the restore, CRIU invokes arch_prctl() on threa=
ds
> > > to request the identical dynamic XSTATE permissions. If the target
> > > machine doesn't support a specific dynamic state, the restore will fa=
il.
> >
> > The permission request itself does not expand a task's fpstate -- it
> > does not reallocate a larger XSAVE buffer or update its size/xfeatures
> > attributes.
> >
> > Assuming the target task has never touched the dynamic state, if
> > fx_sw->xstate_size > fpstate->user_size is permitted, while
> > fx_sw->xfeatures is still used directly as the XRSTOR RFBM, I think it
> > may be possible to trigger an ugly #NM in the kernel along the way when
> > CONFIG_X86_DEBUG_FPU=3Dn. If CONFIG_X86_DEBUG_FPU=3Dy, xfd_validate_sta=
te()
> > could guard this by clearing the bit as part of its consistency check.
>
> We never pass fx_sw->xfeatures directly to XRSTOR as the RFBM. In
> __restore_fpregs_from_user(), the restore mask is explicitly restricted:
>         xrestore_mask &=3D fpu->fpstate->user_xfeatures;
>
> >
> > If the restore path manages the destination fpstate before XRSTOR
> > somehow, then this dynamic satate example isn't the case of migrating
> > from larger to smaller frames. But I guess what you wanted here was
> > stretching the "try-and-see" migration model to cover learger-to-smalle=
r
> > xstate-size transitions as well.
> >
> > But again, from the kernel perspective, I feel this relaxation needs
> > very careful review and auditing.
>
> The kernel doesn't validate user xstate buffer contents. If there is a
> concern that an unprivileged user could trigger in-kernel exceptions or
> restore unexpected feature states, this change doesn't alter anything in
> that regard.

Friendly ping on this patch.

Thanks,
Andrei
